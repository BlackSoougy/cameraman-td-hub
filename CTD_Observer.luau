-- CTD Observer — пассивный логгер катки Camera TD.
-- ТОЛЬКО ЧТЕНИЕ: ничего не нажимает, не двигает, ремоуты не дёргает.
-- Пишет ctd_obs.txt в workspace экзекьютора, перезаписывает каждые 2 сек.
--
-- Что собирает:
--   * деньги на каждой волне (начало/конец/заработано)
--   * какой туалет на какой волне спавнится и с каким HP
--   * награда за килл по типу (покадровая атрибуция дельты денег)
--   * скорость (студы/сек, замер по смещению) и пройденный путь
--   * путь от спавна до базы по вейпоинтам
--   * модификаторы и состояние базы (1000 hp)

if getgenv().__CTDObsRunning then
	print("[obs] уже запущен")
	return
end
getgenv().__CTDObsRunning = true

-- Авто-перезапуск после телепорта: экзекьютор сбрасывает глобалы и убивает
-- поток, поэтому кладём в очередь Boot.lua, который поднимает и хаб, и нас.
local AUTO_REARM = true
do
	local q = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
	if AUTO_REARM and type(q) == "function" then
		local boot = table.concat({
			'local F = "CameraTD_Macros/"',
			'local function run(name)',
			'  local ok, src = pcall(readfile, F .. name)',
			'  if not ok then return end',
			'  local chunk, err = loadstring(src)',
			'  if chunk then pcall(chunk) else warn("[boot] " .. name .. ": " .. tostring(err)) end',
			'end',
			'run("Hub.lua")',
			'task.wait(0.5)',
			'run("Observer.lua")',
		}, "\n")
		pcall(writefile, "CameraTD_Macros/Boot.lua", boot)
		pcall(q, 'loadstring(readfile("CameraTD_Macros/Boot.lua"))()')
	end
end

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local MATCH_ID = 114068177100380
-- отдельный файл на каждую катку: job id уникален, перезаписи не будет
local OUT = "ctd_obs_" .. tostring(game.JobId):sub(1, 8) .. ".txt"
local FLUSH_EVERY = 2
local MAX_LINES = 6000

local log = {}
local function w(s)
	log[#log + 1] = s
	if #log > MAX_LINES then
		local keep = {}
		for i = #log - 3500, #log do
			keep[#keep + 1] = log[i]
		end
		log = keep
		log[#log + 1] = "# ... (старые строки обрезаны)"
	end
end

-- ── чтение состояния ────────────────────────────────────────────────────────
local waveLabel, moneyLabel
local function findLabel(pat)
	local pg = LP:FindFirstChild("PlayerGui")
	if not pg then
		return nil
	end
	for _, d in ipairs(pg:GetDescendants()) do
		if d:IsA("TextLabel") and d.Text and d.Text:match(pat) then
			return d
		end
	end
	return nil
end

local function readWave()
	local h = getgenv().CameraTDHub
	if h and h.Wave then
		local ok, v = pcall(h.Wave)
		if ok and type(v) == "number" and v > 0 then
			return v
		end
	end
	if not waveLabel or not waveLabel.Parent then
		waveLabel = findLabel("[Ww]ave%s*%d+")
	end
	if waveLabel then
		return tonumber(tostring(waveLabel.Text):match("[Ww]ave%s*(%d+)")) or 0
	end
	return 0
end

local function readCash()
	local ls = LP:FindFirstChild("leaderstats")
	local m = ls and ls:FindFirstChild("Money")
	if m and m:IsA("ValueBase") then
		return tonumber(m.Value) or 0
	end
	if not moneyLabel or not moneyLabel.Parent then
		moneyLabel = findLabel("^[%d,]+$")
	end
	if moneyLabel then
		return tonumber((tostring(moneyLabel.Text):gsub(",", ""))) or 0
	end
	return 0
end

local function readBase()
	local g = workspace:FindFirstChild("Game")
	local b = g and g:FindFirstChild("Base")
	if not b then
		return nil, nil
	end
	return tonumber(b:GetAttribute("Health")), tonumber(b:GetAttribute("MaxHealth"))
end

local function readEnemy(model)
	local name, hp, maxhp
	local g = model:FindFirstChild("HealthGui")
	if g then
		local en = g:FindFirstChild("EnemyName")
		if en and en:IsA("TextLabel") then
			name = en.Text
		end
		local ht = g:FindFirstChild("HealthTitle")
		if ht and ht:IsA("TextLabel") then
			local a, b = tostring(ht.Text):match("(%d+)%s*/%s*(%d+)")
			hp, maxhp = tonumber(a), tonumber(b)
		end
	end
	local root = model:FindFirstChild("RootPart") or model.PrimaryPart
	return name or model.Name, hp, maxhp, root and root.Position
end

local function enemiesFolder()
	local g = workspace:FindFirstChild("Game")
	return g and g:FindFirstChild("Enemies")
end

-- ── агрегаты ────────────────────────────────────────────────────────────────
local S, tracked = nil, {}
local lastCash, lastBaseHp = 0, nil

local function typeRow(name)
	S.types[name] = S.types[name] or {
		n = 0,
		hps = {},
		spdSum = 0,
		spdN = 0,
		distSum = 0,
		distN = 0,
		rewSum = 0,
		rewN = 0,
	}
	return S.types[name]
end

local function newSession()
	return {
		job = game.JobId,
		started = os.clock(),
		wave = 0,
		waveRow = nil,
		waveLog = {},
		types = {},
		kills = 0,
		leaks = 0,
	}
end

local function closeWave()
	if not S or not S.waveRow then
		return
	end
	local r = S.waveRow
	r.cashEnd = readCash()
	r.dur = os.clock() - r.t0
	S.lastEnd = os.clock()
	-- группируем спавны: Name×count(hp)
	local order, agg = {}, {}
	for _, sp in ipairs(r.spawns) do
		if not agg[sp] then
			agg[sp] = 0
			order[#order + 1] = sp
		end
		agg[sp] = agg[sp] + 1
	end
	local parts = {}
	for _, sp in ipairs(order) do
		parts[#parts + 1] = sp .. "x" .. agg[sp]
	end
	local nSpawn = #r.spawns
	local gap = 0
	if r.firstSpawn and r.lastSpawn and nSpawn > 1 then
		gap = (r.lastSpawn - r.firstSpawn) / (nSpawn - 1)
	end
	w(string.format(
		"WAVE %d END dur=%.1fs cash %d->%d income=%d spend=%d kills=%d leaks=%d | %s | peak=%d gap=%.3fs",
		r.wave,
		r.dur,
		r.cashStart or 0,
		r.cashEnd,
		r.income or 0,
		r.spend or 0,
		r.kills or 0,
		r.leaks or 0,
		table.concat(parts, " "),
		r.peak or 0,
		gap
	))
	S.waveRow = nil
	S.waveLog = S.waveLog or {}
	S.waveLog[#S.waveLog + 1] = r
end

local function openWave(wave)
	closeWave()
	S.wave = wave
	S.waveRow = {
		wave = wave,
		t0 = os.clock(),
		cashStart = readCash(),
		spawns = {},
		kills = 0,
		leaks = 0,
		income = 0,
		spend = 0,
		peak = 0,
	}
	local gapPrev = S.lastEnd and (os.clock() - S.lastEnd) or 0
	w(string.format("WAVE %d START cash=%d prevgap=%.2fs", wave, S.waveRow.cashStart, gapPrev))
end

local function finalize(rec, how, reward, baseDelta)
	local dist = rec.dist or 0
	local dur = os.clock() - rec.t0
	local spd = dur > 0.05 and dist / dur or nil
	if how == "killed" then
		S.kills = S.kills + 1
		if S.waveRow then
			S.waveRow.kills = S.waveRow.kills + 1
		end
	elseif how == "reached_base" then
		S.leaks = S.leaks + 1
		if S.waveRow then
			S.waveRow.leaks = S.waveRow.leaks + 1
		end
	end
	local tr = typeRow(rec.name)
	tr.n = tr.n + 1
	if rec.maxhp then
		tr.hps[#tr.hps + 1] = rec.maxhp
	end
	if spd then
		tr.spdSum = tr.spdSum + spd
		tr.spdN = tr.spdN + 1
	end
	if dist > 1 then
		tr.distSum = tr.distSum + dist
		tr.distN = tr.distN + 1
	end
	if reward and reward > 0 then
		tr.rewSum = tr.rewSum + reward
		tr.rewN = tr.rewN + 1
	end
	w(string.format(
		"  %-12s %-22s wave=%d hp=%s/%s walked=%.0f lived=%.2fs speed=%.1f reward=%s",
		how,
		rec.name,
		rec.wave or 0,
		tostring(rec.hp or "?"),
		tostring(rec.maxhp or "?"),
		dist,
		dur,
		spd or 0,
		reward and tostring(reward) or "-"
	))
end

-- ── шапка ───────────────────────────────────────────────────────────────────
local function writeHeader()
	local g = workspace:FindFirstChild("Game")
	local map = g and (g:GetAttribute("Map") or g:GetAttribute("MapName")) or "?"
	w("# SESSION job=" .. tostring(game.JobId) .. " map=" .. tostring(map) .. " place=" .. tostring(game.PlaceId))
	local mods = g and g:FindFirstChild("Modifiers")
	if mods then
		local names = {}
		for _, c in ipairs(mods:GetChildren()) do
			names[#names + 1] = c.Name
		end
		w("# MODIFIERS " .. table.concat(names, ", "))
	end
	local wp = g and g:FindFirstChild("Waypoints")
	if wp then
		local list = {}
		for _, c in ipairs(wp:GetChildren()) do
			if c:IsA("BasePart") then
				list[#list + 1] = { tonumber(c.Name) or 99, c.Position }
			end
		end
		table.sort(list, function(a, b)
			return a[1] < b[1]
		end)
		local total, parts = 0, {}
		for i, t in ipairs(list) do
			parts[#parts + 1] = string.format("%s:(%.1f,%.1f,%.1f)", tostring(t[1]), t[2].X, t[2].Y, t[2].Z)
			if i > 1 then
				total = total + (t[2] - list[i - 1][2]).Magnitude
			end
		end
		local b = g:FindFirstChild("Base")
		if b then
			total = total + (b.Position - list[#list][2]).Magnitude
		end
		w("# PATH " .. table.concat(parts, " ") .. string.format("  total=%.1f studs", total))
	end
	local b = g and g:FindFirstChild("Base")
	if b then
		w(string.format(
			"# BASE pos=%.1f,%.1f,%.1f hp=%s/%s",
			b.Position.X,
			b.Position.Y,
			b.Position.Z,
			tostring(b:GetAttribute("Health")),
			tostring(b:GetAttribute("MaxHealth"))
		))
	end
end

-- ── сводка ──────────────────────────────────────────────────────────────────
local function summary()
	local out = {}
	local function p(s)
		out[#out + 1] = s
	end
	if not S then
		return "# нет сессии"
	end
	p(string.format("# uptime=%.0fs wave=%d kills=%d leaks=%d", os.clock() - S.started, S.wave, S.kills, S.leaks))
	p("# WAVE  cash_in  income  spend  kills  leaks  время")
	for _, r in ipairs(S.waveLog or {}) do
		p(string.format(
			"# %4d  %7d  %6d  %5d  %5d  %5d  %.1fs",
			r.wave,
			r.cashStart or 0,
			r.income or 0,
			r.spend or 0,
			r.kills or 0,
			r.leaks or 0,
			r.dur or 0
		))
	end
	p("# TYPE                  n   hp min..max      speed  walked  reward")
	local names = {}
	for n in pairs(S.types) do
		names[#names + 1] = n
	end
	table.sort(names)
	for _, n in ipairs(names) do
		local t = S.types[n]
		local mn, mx
		for _, h in ipairs(t.hps) do
			mn = (not mn or h < mn) and h or mn
			mx = (not mx or h > mx) and h or mx
		end
		p(string.format(
			"# %-20s %4d   %s..%s   %5.1f  %6.0f   %s",
			n:sub(1, 20),
			t.n,
			mn and tostring(mn) or "?",
			mx and tostring(mx) or "?",
			t.spdN > 0 and (t.spdSum / t.spdN) or 0,
			t.distN > 0 and (t.distSum / t.distN) or 0,
			t.rewN > 0 and string.format("%.1f", t.rewSum / t.rewN) or "-"
		))
	end
	return table.concat(out, "\n")
end

local function flush()
	pcall(writefile, OUT, table.concat(log, "\n") .. "\n# --- SUMMARY ---\n" .. summary())
end

-- ── главный цикл (покадрово) ────────────────────────────────────────────────
local lastFlush, frame = 0, 0
task.spawn(function()
	while getgenv().__CTDObsRunning do
		local ok, err = pcall(function()
			if game.PlaceId ~= MATCH_ID then
				if S then
					closeWave()
					w("# вышли из катки place=" .. tostring(game.PlaceId))
					S, tracked = nil, {}
					flush()
				end
				return
			end
			if not S or S.job ~= game.JobId then
				S, tracked = newSession(), {}
				lastCash = readCash()
				lastBaseHp = select(1, readBase())
				writeHeader()
				local wv = readWave()
				if wv > 1 then
					w("# ВНИМАНИЕ: старт на волне " .. wv .. ", начало катки не записано")
				end
			end

			frame = frame + 1
			local wave, cash = readWave(), readCash()
			local hp = readBase()
			if wave > 0 and wave ~= S.wave then
				openWave(wave)
			end

			local folder = enemiesFolder()
			local cashDelta = cash - lastCash
			-- хаб тратит деньги на башни прямо в волне, поэтому доход считаем
			-- только по положительным дельтам, а траты отдельно
			local incomeDelta = cashDelta > 0 and cashDelta or 0
			if S.waveRow then
				if cashDelta > 0 then
					S.waveRow.income = (S.waveRow.income or 0) + cashDelta
				elseif cashDelta < 0 then
					S.waveRow.spend = (S.waveRow.spend or 0) - cashDelta
				end
			end
			local baseDelta = (lastBaseHp and hp) and (lastBaseHp - hp) or 0
			local dead = {}
			local seen = {}

			if folder then
				local readHp = (frame % 3 == 0)
				for _, m in ipairs(folder:GetChildren()) do
					if m:IsA("Model") or m:IsA("BasePart") then
						seen[m] = true
						local rec = tracked[m]
						if not rec then
							local name, ehp, emax, pos = readEnemy(m)
							rec = {
								name = name,
								hp = ehp,
								maxhp = emax,
								last = pos,
								dist = 0,
								t0 = os.clock(),
								wave = wave,
								spdSum = 0,
								spdN = 0,
								dead = false,
							}
							tracked[m] = rec
							if S.waveRow then
								S.waveRow.spawns[#S.waveRow.spawns + 1] = name .. "(" .. tostring(emax or "?") .. "hp)"
								S.waveRow.firstSpawn = S.waveRow.firstSpawn or rec.t0
								S.waveRow.lastSpawn = rec.t0
							end
						else
							local name, ehp, emax, pos = readEnemy(m)
							if pos and rec.last then
								local d = (pos - rec.last).Magnitude
								if d > 0.02 and d < 6 then
									rec.dist = rec.dist + d
									rec.spdSum = rec.spdSum + d
									rec.spdN = rec.spdN + 1
								end
							end
							rec.last = pos or rec.last
							if readHp then
								if ehp then
									rec.hp = ehp
								end
								if emax and (not rec.maxhp or emax > rec.maxhp) then
									rec.maxhp = emax
								end
							end
							if not rec.dead and rec.hp == 0 then
								rec.dead = true
								dead[#dead + 1] = rec
							end
						end
					end
				end
			end

			-- пик одновременно живых: если он упирается в интервал спавна,
			-- волна ждёт сервер, а не твой урон
			local aliveNow = 0
			for _ in pairs(seen) do
				aliveNow = aliveNow + 1
			end
			if S.waveRow and aliveNow > (S.waveRow.peak or 0) then
				S.waveRow.peak = aliveNow
			end

			-- умершие в этом кадре: делим дельту денег между ними
			local gone = {}
			for m, rec in pairs(tracked) do
				if not seen[m] then
					gone[#gone + 1] = { m = m, rec = rec }
				end
			end
			local batch = {}
			for _, r in ipairs(dead) do
				batch[#batch + 1] = r
			end
			for _, g in ipairs(gone) do
				if not g.rec.dead then
					batch[#batch + 1] = g.rec
				end
			end
			local share = #batch > 0 and incomeDelta / #batch or 0
			for _, rec in ipairs(batch) do
				local how
				if incomeDelta > 0 or rec.hp == 0 then
					how = "killed"
				elseif baseDelta > 0 then
					how = "reached_base"
				else
					how = "gone"
				end
				finalize(rec, how, share > 0 and share or nil, baseDelta)
			end
			for _, g in ipairs(gone) do
				tracked[g.m] = nil
			end

			lastCash, lastBaseHp = cash, hp

			local now = os.clock()
			if now - lastFlush >= FLUSH_EVERY then
				lastFlush = now
				flush()
			end
		end)
		if not ok then
			w("# ERR " .. tostring(err))
			pcall(flush)
		end
		task.wait()
	end
end)

print("[obs] наблюдатель запущен, пишу в " .. OUT)
