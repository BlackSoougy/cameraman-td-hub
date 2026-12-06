--[[
	CTD_Values — рыночные цены + бейджи + калькулятор трейда
	Источник: https://cameraman-td.vaultedvaluesx.com/value-list

	Данные лежат в RSC flight-payload страницы (self.__next_f), массив "items".
	Отдельного JSON API у сайта нет.

	Опознание юнита:
	  - своя сторона / инвентарь : uuid -> Replica.Data.Towers[uuid].Name
	  - любая сторона            : Config.Towers.*.Icon (rbxassetid) -> имя модуля

	Скрипт самостоятельный: ничего из хабовой автоматики не запускает.
	Это тестовая копия — в CTD_Hub.luau тот же код вшит в конце файла
	(блок "(function() ... end)()" под меткой "market values").
	Правки дублировать в оба файла.
]]

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local HS = game:GetService("HttpService")
local LP = Players.LocalPlayer

-- повторный запуск не должен плодить циклы: старый экземпляр убиваем
-- полностью (CFG.dead), иначе его цикл продолжает прятать чужие плашки
-- и карточки начинают мигать
do
	local old = getgenv().CTDValues
	if old and old.CFG then
		old.CFG.dead = true
		old.CFG.badges = false
		old.CFG.calc = false
		-- иначе старый экземпляр успевает нажать кнопку в трейде
		old.CFG.auto = false
		old.CFG.dryRun = true
		local pgui = LP:FindFirstChild("PlayerGui")
		local og = pgui and pgui:FindFirstChild("CTD_ValueCalc")
		if og then
			og:Destroy()
		end
	end
end

local URL = "https://cameraman-td.vaultedvaluesx.com/value-list"

local DB = {
	byName = {},
	byTok = {},
	byIcon = {},
	list = {},
	cache = {},
	count = 0,
	at = 0,
	status = "не загружено",
	rows = 0,
}

local CFG = {
	badges = true,
	calc = true,
	refreshMin = 15,
	-- ---- авто-трейдер
	auto = false,      -- по умолчанию выключен: жмёт кнопки в живом окне
	dryRun = true,     -- true = только решать и писать, не нажимать
	-- порог: mode = "pct" | "val" | "gem" | "both"
	mode = "pct",
	minPercent = 0,    -- минимальный плюс в процентах от отдаваемого Value
	minValue = 0,      -- минимальный плюс в Value
	minGems = 0,       -- минимальный плюс в гемах
	strictUnknown = false, -- true = не принимать, если есть юнит вне прайс-листа
	verifyStrict = true, -- сверять окно с состоянием с сервера перед каждым действием
	autoDecline = false, -- true = снимать готовность, если оферта просела
	-- охота идёт вместе с auto: отдельного выключателя нет
	huntGems = 0, -- сколько гемов класть в оффер
}

local function log(msg)
	warn("[CTD_Values] " .. tostring(msg))
end

local function P(inst, path)
	if not inst then
		return nil
	end
	local cur = inst
	for seg in tostring(path):gmatch("[^/]+") do
		if not cur then
			return nil
		end
		cur = cur:FindFirstChild(seg)
	end
	return cur
end

local function pg()
	return LP:FindFirstChild("PlayerGui")
end

-- ---------------------------------------------------------------- helpers

local function key(name)
	if type(name) ~= "string" then
		return nil
	end
	local s = name:lower():gsub("[^%w]", "")
	return s ~= "" and s or nil
end

local function toks(name)
	local t = {}
	if type(name) ~= "string" then
		return t
	end
	for w in name:lower():gmatch("[%a%d]+") do
		t[#t + 1] = w
	end
	return t
end

-- ключ из слов без учёта порядка: "Titan Cinemaman" == "CinemaMan Titan"
local function tkey(t)
	local c = {}
	for i = 1, #t do
		c[i] = t[i]
	end
	table.sort(c)
	return table.concat(c, "|")
end

local function toNum(v)
	if v == nil then
		return nil
	end
	local s = tostring(v):gsub(",", ""):gsub("%s", "")
	local n = tonumber(s)
	if not n then
		n = tonumber((s:gsub("[^%d%.%-]", "")))
	end
	if not n then
		return nil
	end
	return math.floor(n + 0.5)
end

local function fmt(n)
	if not n then
		return "—"
	end
	if n >= 1000000 then
		return (string.format("%.2fM", n / 1000000):gsub("%.?0+M$", "M"))
	end
	if n >= 1000 then
		return (string.format("%.1fk", n / 1000):gsub("%.0k$", "k"))
	end
	return tostring(n)
end

local function sgn(n)
	local a = math.abs(n)
	if n > 0 then
		return "+" .. fmt(a)
	end
	if n < 0 then
		return "-" .. fmt(a)
	end
	return "0"
end

-- сайт и модули игры расходятся в написании ("Pumkin" / "Pumpkin",
-- "Prototype" / "Prototypes"), поэтому кроме точного ключа держим
-- нечёткий поиск со строгими ограничителями: одинаковое число слов,
-- совпадающее последнее слово (семейство: cameraman / speakerman / tv man),
-- первое слово отличается не больше чем на 2 правки.

local function lev(a, b)
	local la, lb = #a, #b
	if la == 0 then
		return lb
	end
	if lb == 0 then
		return la
	end
	local prev, cur = {}, {}
	for j = 0, lb do
		prev[j] = j
	end
	for i = 1, la do
		cur[0] = i
		local ca = a:sub(i, i)
		for j = 1, lb do
			local m = prev[j - 1] + ((ca == b:sub(j, j)) and 0 or 1)
			if prev[j] + 1 < m then
				m = prev[j] + 1
			end
			if cur[j - 1] + 1 < m then
				m = cur[j - 1] + 1
			end
			cur[j] = m
		end
		prev, cur = cur, prev
	end
	return prev[lb]
end

-- ---------------------------------------------------------------- http

local function httpGet(url)
	local ok, body = pcall(function()
		return game:HttpGet(url, true)
	end)
	if ok and type(body) == "string" and #body > 1000 then
		return body
	end
	local req = (syn and syn.request) or (http and http.request) or http_request or request
	if req then
		local ok2, res = pcall(req, { Url = url, Method = "GET" })
		if ok2 and type(res) == "table" and type(res.Body) == "string" then
			return res.Body
		end
	end
	return nil, tostring(body)
end

-- ---------------------------------------------------------------- parser

-- собираем RSC flight: склеиваем все self.__next_f.push([1,"..."])
local function flightOf(page)
	local START = 'self.__next_f.push([1,"'
	local buf = {}
	local pos = 1
	while true do
		local a = page:find(START, pos, true)
		if not a then
			break
		end
		local s = a + #START
		local i = s
		local closed = nil
		while i <= #page do
			local c = page:sub(i, i)
			if c == "\\" then
				i = i + 2
			elseif c == '"' then
				closed = i
				break
			else
				i = i + 1
			end
		end
		if not closed then
			break
		end
		local lit = '"' .. page:sub(s, closed - 1) .. '"'
		local ok, dec = pcall(function()
			return HS:JSONDecode(lit)
		end)
		if ok and type(dec) == "string" then
			buf[#buf + 1] = dec
		end
		pos = closed + 1
	end
	return #buf > 0 and table.concat(buf) or nil
end

-- вырезаем массив "items":[...] с учётом строк и вложенности
local function itemsArray(flight)
	local k = flight:find('"items":[', 1, true)
	if not k then
		return nil
	end
	local start = flight:find("[", k, true)
	if not start then
		return nil
	end
	local depth, inStr, esc = 0, false, false
	local i = start
	while i <= #flight do
		local c = flight:sub(i, i)
		if inStr then
			if esc then
				esc = false
			elseif c == "\\" then
				esc = true
			elseif c == '"' then
				inStr = false
			end
		else
			if c == '"' then
				inStr = true
			elseif c == "[" then
				depth = depth + 1
			elseif c == "]" then
				depth = depth - 1
				if depth == 0 then
					return flight:sub(start, i)
				end
			end
		end
		i = i + 1
	end
	return nil
end

local function buildFromPage(page)
	local flight = flightOf(page)
	if not flight then
		return nil, "flight не найден"
	end
	local arrText = itemsArray(flight)
	if not arrText then
		return nil, "массив items не найден"
	end
	local ok, arr = pcall(function()
		return HS:JSONDecode(arrText)
	end)
	if not ok or type(arr) ~= "table" then
		return nil, "items не распарсился"
	end

	-- id поля -> подпись (набор одинаковый для всего списка,
	-- но ownFieldVariants присутствует не у каждого элемента)
	local labels = {}
	for _, it in ipairs(arr) do
		if type(it) == "table" and type(it.ownFieldVariants) == "table" then
			for _, f in ipairs(it.ownFieldVariants.fields or {}) do
				if type(f) == "table" and f.id then
					labels[f.id] = f.label
				end
			end
		end
	end
	labels["field_kl3ryq"] = labels["field_kl3ryq"] or "Gem Value"
	labels["own_a5d5eb28-c4a2-49ff-9758-fa03f968895b"] = labels["own_a5d5eb28-c4a2-49ff-9758-fa03f968895b"]
		or "Demand"
	labels["own_c11a6884-7e5c-437e-a9d1-0151bd80f41d"] = labels["own_c11a6884-7e5c-437e-a9d1-0151bd80f41d"]
		or "Stability"

	local byName, byTok, list, count = {}, {}, {}, 0
	local rows = 0
	for _, it in ipairs(arr) do
		if type(it) == "table" and type(it.name) == "string" then
			rows = rows + 1
			local rv = type(it.rawValues) == "table" and it.rawValues or {}
			local rec = {
				name = it.name,
				cat = it.category,
				v = toNum(rv.value),
				g = nil,
				d = nil,
				s = nil,
			}
			for fid, val in pairs(rv) do
				local lab = tostring(labels[fid] or ""):lower()
				if lab == "gem value" then
					rec.g = toNum(val)
				elseif lab == "demand" then
					rec.d = tostring(val)
				elseif lab == "stability" then
					rec.s = tostring(val)
				end
			end
			-- -2 / 0 — служебные метки сайта ("цена по запросу"), не цена
			if rec.v and rec.v <= 0 then
				rec.v = nil
			end
			if rec.g and rec.g <= 0 then
				rec.g = nil
			end
			local k = key(rec.name)
			if k then
				-- на сайте есть дубли в разном регистре ("Chocolate Tv Man" /
				-- "Chocolate TV Man"), у одного из них пустые цены
				local old = byName[k]
				if not old then
					byName[k] = rec
					count = count + 1
				elseif (rec.v or rec.g) and not (old.v or old.g) then
					byName[k] = rec
				end
				local tt = toks(rec.name)
				local tk = tkey(tt)
				local cur = byTok[tk]
				if cur == nil then
					byTok[tk] = rec
				else
					byTok[tk] = false -- неоднозначно, в поиск не идёт
				end
				list[#list + 1] = { k = k, t = tt, rec = byName[k] }
			end
		end
	end
	-- rows — сколько строк на сайте, count — сколько уникальных имён.
	-- Расхождение не ошибка: на сайте лежит сам "Gems" без цены (это валюта,
	-- а не предмет) и дубль "Chocolate Tv Man" / "Chocolate TV Man".
	return byName, byTok, list, count, rows
end

-- ---------------------------------------------------------------- icon map

local function buildIconMap()
	local map = {}
	local towers = P(RS, "ModuleLoader/Configs/Config/Towers")
	if not towers then
		log("Config.Towers не найден")
		return map
	end
	local function walk(inst, depth)
		if depth > 3 then
			return
		end
		for _, c in ipairs(inst:GetChildren()) do
			if c:IsA("ModuleScript") then
				local ok, d = pcall(require, c)
				if ok and type(d) == "table" and type(d.Icon) == "string" then
					local id = d.Icon:match("(%d+)")
					if id then
						map[id] = c.Name
					end
				end
			elseif c:IsA("Folder") then
				walk(c, depth + 1)
			end
		end
	end
	walk(towers, 0)
	return map
end

-- ---------------------------------------------------------------- replica

local Data, DataAt = nil, 0
local DATA_TTL = 5

local function findRemoteEvents()
	local direct = RS:FindFirstChild("RemoteEvents")
	if direct then
		return direct
	end
	local ok, found = pcall(function()
		return RS:FindFirstChild("RemoteEvents", true)
	end)
	return ok and found or nil
end

local function replicaData(force)
	if Data and not force and (os.clock() - DataAt) < DATA_TTL then
		return Data
	end
	local me = LP.UserId
	local hit = nil
	local ok = pcall(function()
		for _, v in pairs(getgc(true)) do
			if type(v) == "table" then
				local tags, d = rawget(v, "Tags"), rawget(v, "Data")
				if type(tags) == "table" and type(d) == "table" then
					local uid = rawget(tags, "UserId") or rawget(tags, 1)
					if tonumber(uid) == me and type(rawget(d, "Towers")) == "table" then
						hit = d
						break
					end
				end
			end
		end
	end)
	if ok and hit then
		Data = hit
	end
	DataAt = os.clock()
	return Data
end

-- ---------------------------------------------------------------- resolve

local function iconName(card)
	local tf = card:FindFirstChild("TroopsFrame") or card
	for _, n in ipairs({ "TroopIcon", "Icon", "UnitIcon" }) do
		local ic = tf:FindFirstChild(n)
		-- в карточке трейда TroopIcon — это ImageButton, а не ImageLabel
		if ic and (ic:IsA("ImageLabel") or ic:IsA("ImageButton")) then
			local id = tostring(ic.Image or ""):match("(%d+)")
			if id and DB.byIcon[id] then
				return DB.byIcon[id]
			end
		end
	end
	return nil
end

local function cardName(card)
	local d = replicaData()
	local t = d and d.Towers and d.Towers[card.Name]
	if type(t) == "table" and type(t.Name) == "string" then
		return t.Name
	end
	return iconName(card)
end

-- Переименования, найденные сравнением иконок: арт совпадает на 100%
-- (l2 ~0.001 по 32x32 RGB), а имена на сайте и в игре разные.
-- Ключи — нормализованные имена модулей игры.
-- ВАЖНО: DevSigned-варианты используют ту же картинку, что и обычные юниты,
-- поэтому имя всегда приоритетнее иконки, а эта таблица — только для тех
-- случаев, где по имени не находится вообще ничего.
local NAME_ALIAS = {
	["speakerspider"] = "Speaker Strider",
	["glitchcameraman"] = "Glitch plungerman",
	["upgradedvideotapperprototype"] = "videotaper titan",
	["upgradedbruteprototype"] = "large prototype titan",
}

local function priceOf(name)
	local k = key(name)
	if not k then
		return nil
	end
	local hit = DB.cache[k]
	if hit ~= nil then
		return hit or nil
	end

	local rec = DB.byName[k]
	if not rec then
		local al = NAME_ALIAS[k]
		if al then
			rec = DB.byName[key(al)]
		end
	end
	if not rec then
		local tt = toks(name)
		rec = DB.byTok[tkey(tt)] or nil
		if not rec and #tt >= 2 and #k >= 6 then
			local last = tt[#tt]
			local best, bestD = nil, 99
			for _, e in ipairs(DB.list) do
				local st = e.t
				if #st == #tt and st[#st] == last and lev(st[1], tt[1]) <= 2 then
					local d = lev(k, e.k)
					if d < bestD then
						bestD, best = d, e.rec
					end
				end
			end
			if best and bestD <= 2 then
				rec = best
			end
		end
	end

	DB.cache[k] = rec or false
	return rec
end

-- цена для карточки: сначала по имени юнита, потом по имени самого фрейма
-- (крейты и пассы лежат в UI под своими именами)
local function resolveRecord(card)
	local name = cardName(card)
	local rec = name and priceOf(name)
	if rec then
		return rec, name
	end
	return priceOf(card.Name), card.Name
end

-- ---------------------------------------------------------------- badges

-- имя версионировано: старые запущенные экземпляры ищут предыдущее имя,
-- не находят его и перестают прятать плашки (иначе карточки мигают)
local BADGE_NAME = "__vValueBadge2"

local function badgeFor(tf)
	local b = tf:FindFirstChild(BADGE_NAME)
	if b then
		return b
	end
	b = Instance.new("TextLabel")
	b.Name = BADGE_NAME
	-- компактная плашка в левом верхнем углу карточки: лицо юнита не закрывает
	b.AnchorPoint = Vector2.new(0, 0)
	b.Position = UDim2.fromOffset(1, 1)
	b.AutomaticSize = Enum.AutomaticSize.XY
	b.Size = UDim2.fromOffset(0, 0)
	b.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
	b.BackgroundTransparency = 0.15
	b.BorderSizePixel = 0
	b.TextScaled = false
	b.TextSize = 10
	b.Font = Enum.Font.GothamBold
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.TextStrokeTransparency = 0.4
	b.ZIndex = 30
	b.RichText = true
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 3)
	pad.PaddingRight = UDim.new(0, 3)
	pad.PaddingTop = UDim.new(0, 1)
	pad.PaddingBottom = UDim.new(0, 1)
	pad.Parent = b
	local cor = Instance.new("UICorner")
	cor.CornerRadius = UDim.new(0, 3)
	cor.Parent = b
	local edge = Instance.new("UIStroke")
	edge.Color = Color3.fromRGB(0, 0, 0)
	edge.Thickness = 1
	edge.Transparency = 0.45
	edge.Parent = b
	b.Parent = tf
	return b
end

-- юнита нет в прайс-листе вовсе (не путать с "есть в списке, но без цены")
local MISSING_TEXT = '<font color="#ffb84d">?</font>'

local WORTHLESS_TEXT = '<font color="#9a9aa6">нихуя не стоят</font>'

-- полное число без сокращений: 184000, а не 184k
local function full(n)
	if not n then
		return "—"
	end
	return tostring(math.floor(n))
end

local function badgeText(rec)
	if not (rec.v or rec.g or rec.d) then
		return WORTHLESS_TEXT
	end
	return string.format(
		'<font color="#8ef58e">V %s</font>\n<font color="#8ec5ff">G %s</font>\n<font color="#ffd479">D %s</font>',
		full(rec.v),
		full(rec.g),
		rec.d or "—"
	)
end

local function applyBadge(card)
	local tf = card:FindFirstChild("TroopsFrame") or card
	local existing = tf:FindFirstChild(BADGE_NAME)
	if not CFG.badges then
		if existing then
			existing.Visible = false
		end
		return false
	end
	local rec = resolveRecord(card)
	if not rec then
		-- уже стоит настоящая цена — разовый промах опознания её не затираем
		local prev = tf:FindFirstChild(BADGE_NAME)
		if prev and prev.Visible and prev.Text:find("V", 1, true) then
			return false
		end
		-- юнита нет в прайс-листе: всё равно помечаем карточку, иначе
		-- выглядит как будто скрипт сломался именно на ней
		local b = badgeFor(tf)
		if b.Text ~= MISSING_TEXT then
			b.Text = MISSING_TEXT
		end
		-- тёмная плашка остаётся: серый "?" без фона на светлой карточке
		-- не виден вообще и читается как отсутствие метки
		b.BackgroundTransparency = 0.15
		local st = b:FindFirstChildOfClass("UIStroke")
		if st then
			st.Transparency = 0.45
		end
		b.Visible = true
		return false
	end
	local b = badgeFor(tf)
	local txt = badgeText(rec)
	if b.Text ~= txt then
		b.Text = txt
	end
	-- три состояния должны читаться на любом фоне:
	-- цена — плотная плашка, "в списке без цены" — мягкая, "нет в списке" — янтарь
	local hasPrice = (rec.v or rec.g or rec.d) and true or false
	b.BackgroundTransparency = hasPrice and 0.15 or 0.55
	local st = b:FindFirstChildOfClass("UIStroke")
	if st then
		st.Transparency = hasPrice and 0.45 or 0.75
	end
	b.Visible = true
	return true
end

local function scanContainer(container)
	if not container then
		return 0
	end
	local n = 0
	for _, card in ipairs(container:GetChildren()) do
		if card:IsA("Frame") and card.Name ~= BADGE_NAME and card:FindFirstChild("TroopsFrame") then
			if applyBadge(card) then
				n = n + 1
			end
		end
	end
	return n
end

-- обход всего PlayerGui: бейджи "везде" (инвентарь, трейд, превью)
-- ScreenGui не GuiObject, поэтому в него заходим отдельно — иначе обход
-- останавливается на первом же LayerCollector и не видит ни одного окна
local function walkGui(inst, depth)
	if depth > 12 then
		return 0
	end
	local n = 0
	for _, c in ipairs(inst:GetChildren()) do
		if c:IsA("LayerCollector") then
			n = n + walkGui(c, depth + 1)
		elseif c:IsA("GuiObject") then
			if
				c:IsA("Frame")
				and c.Name ~= BADGE_NAME
				and c.Name ~= "TroopFrame"
				and c:FindFirstChild("TroopsFrame")
			then
				if applyBadge(c) then
					n = n + 1
				end
			end
			n = n + walkGui(c, depth + 1)
		end
	end
	return n
end

local function scanAll()
	local g = pg()
	if not g then
		return 0
	end
	return walkGui(g, 0)
end

-- ---------------------------------------------------------------- trade calc

local Calc = { gui = nil, frame = nil, labels = {} }

-- состояние авто-трейдера объявлено здесь, а не рядом с логикой:
-- updateCalc читает его ниже, и локальная переменная должна быть уже в области
local Auto = {
	decision = "off",
	msg = "",
	diff = 0,
	diffV = 0,
	diffG = 0,
	pct = 0,
	yourV = 0,
	theirV = 0,
	accepted = false,
	lastPrint = nil,
	hasAccept = false,
	hasDecline = false,
	yunk = 0,
	tunk = 0,
	acts = 0,
}

local TRADE_ROOTS = {
	"Main/Main/Trade",
	"Main/Trade",
}

local function tradeRoot()
	local g = pg()
	for _, p in ipairs(TRADE_ROOTS) do
		local t = P(g, p)
		if t then
			return t
		end
	end
	return nil
end

local function tradeMenu()
	local root = tradeRoot()
	if not root then
		return nil
	end
	return root:FindFirstChild("TradeMenu", true)
end

-- видим ли объект на самом деле: проверяем всю цепочку предков,
-- потому что TradeMenu может существовать в дереве и быть скрытым
local function isShown(inst)
	local p = inst
	local top = pg()
	while p and p ~= top do
		if p:IsA("GuiObject") then
			if not p.Visible then
				return false
			end
		elseif p:IsA("LayerCollector") then
			if not p.Enabled then
				return false
			end
		end
		p = p.Parent
	end
	return true
end

local function offerItems(tm, side)
	if not tm then
		return nil
	end
	local offer = tm:FindFirstChild(side, true)
	if not offer then
		return nil
	end
	return offer:FindFirstChild("Items") or offer
end

local function gemBox(tm, side)
	if not tm then
		return nil
	end
	local box = tm:FindFirstChild(side, true)
	if not box then
		return nil
	end
	-- у своей стороны YourGems/EditableAmount/GemAmount (Frame),
	-- у второй PlayerGems/GemAmount/GemAmount (TextLabel)
	local edit = box:FindFirstChild("EditableAmount", true)
	local gl = (edit or box):FindFirstChild("GemAmount", true)
	if gl then
		return gl
	end
	return box
end

local function gemOf(frame)
	if not frame then
		return 0
	end
	if frame:IsA("TextLabel") then
		local n = tostring(frame.Text):match("^%s*([%d,]+)%s*$")
		return n and tonumber((n:gsub(",", ""))) or 0
	end
	local best = 0
	for _, d in ipairs(frame:GetDescendants()) do
		if d:IsA("TextLabel") then
			local n = tostring(d.Text):match("^%s*([%d,]+)%s*$")
			if n then
				best = math.max(best, tonumber((n:gsub(",", ""))) or 0)
			end
		end
	end
	return best
end

-- возвращает: value, gem, оценено, всего, неизвестных
-- "оценено" — только предметы, у которых на сайте реально есть цена
-- "неизвестных" — юниты, которых в прайс-листе нет вовсе (плашка "?");
-- их нельзя считать нулём, поэтому авто-трейдер их отдельно проверяет
local function sideSum(scrolling)
	local v, g, n, total, unk = 0, 0, 0, 0, 0
	if not scrolling then
		return v, g, n, total, unk
	end
	for _, card in ipairs(scrolling:GetChildren()) do
		if card:IsA("Frame") and card.Name ~= "TroopFrame" and card:FindFirstChild("TroopsFrame") then
			total = total + 1
			local rec = resolveRecord(card)
			if rec then
				v = v + (rec.v or 0)
				g = g + (rec.g or 0)
				if rec.v or rec.g then
					n = n + 1
				end
			else
				unk = unk + 1
			end
		end
	end
	return v, g, n, total, unk
end

local function rowLabel(parent, y, text, color)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Position = UDim2.fromOffset(10, y)
	l.Size = UDim2.new(1, -20, 0, 18)
	l.Font = Enum.Font.GothamBold
	l.TextSize = 13
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextColor3 = color or Color3.fromRGB(235, 235, 240)
	l.RichText = true
	l.Text = text
	l.Parent = parent
	return l
end

local function buildCalc()
	if Calc.gui then
		return
	end
	local gui = Instance.new("ScreenGui")
	gui.Name = "CTD_ValueCalc"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 60
	gui.IgnoreGuiInset = true
	gui.Parent = pg()

	local f = Instance.new("Frame")
	f.Name = "Panel"
	f.Size = UDim2.fromOffset(300, 162)
	f.Position = UDim2.new(1, -318, 0, 96)
	f.BackgroundColor3 = Color3.fromRGB(16, 17, 21)
	f.BackgroundTransparency = 0.06
	f.BorderSizePixel = 0
	f.Active = true
	f.Parent = gui

	local cor = Instance.new("UICorner")
	cor.CornerRadius = UDim.new(0, 8)
	cor.Parent = f
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(60, 62, 72)
	stroke.Thickness = 1
	stroke.Parent = f

	local title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.Position = UDim2.fromOffset(10, 6)
	title.Size = UDim2.new(1, -20, 0, 16)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 12
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextColor3 = Color3.fromRGB(150, 200, 255)
	title.Text = "TRADE VALUE"
	title.Parent = f

	Calc.labels.you = rowLabel(f, 28, "You: —", Color3.fromRGB(140, 245, 140))
	Calc.labels.them = rowLabel(f, 50, "Them: —", Color3.fromRGB(140, 197, 255))
	Calc.labels.diff = rowLabel(f, 72, "Diff: —", Color3.fromRGB(255, 212, 121))
	Calc.labels.state = rowLabel(f, 96, "", Color3.fromRGB(180, 180, 190))
	Calc.labels.state.TextSize = 11

	-- строка авто-трейдера: что он решил и на каком числе
	local sep = Instance.new("Frame")
	sep.BackgroundColor3 = Color3.fromRGB(60, 62, 72)
	sep.BackgroundTransparency = 0.4
	sep.BorderSizePixel = 0
	sep.Position = UDim2.fromOffset(10, 118)
	sep.Size = UDim2.new(1, -20, 0, 1)
	sep.Parent = f

	Calc.labels.auto = rowLabel(f, 124, "Auto: off", Color3.fromRGB(200, 160, 255))
	Calc.labels.auto.TextSize = 11

	Calc.gui, Calc.frame = gui, f

	-- AbsolutePosition у ScreenGui смещён на высоту топбара, поэтому один раз
	-- подгоняем Y по факту: иначе панель заезжает под верхнюю панель Roblox
	local wantY = 96
	local dy = f.Position.Y.Offset - f.AbsolutePosition.Y
	if math.abs(dy) > 0.5 then
		f.Position = UDim2.new(1, -318, 0, wantY + dy)
	end
end

local function updateCalc()
	local tm = tradeMenu()
	local visible = tm ~= nil and isShown(tm)
	-- панель нужна и тогда, когда включён только авто-трейдер:
	-- иначе он жмёт кнопки вообще без индикации
	if not (CFG.calc or CFG.auto) or not visible then
		if Calc.frame then
			Calc.frame.Visible = false
		end
		return
	end
	buildCalc()
	Calc.frame.Visible = true

	local yv, yg, yn, yt = sideSum(offerItems(tm, "YourItemsOffer"))
	local tv, tg, tn, tt = sideSum(offerItems(tm, "PlayerItemsOffer"))
	local ygems = gemOf(gemBox(tm, "YourGems"))
	local tgems = gemOf(gemBox(tm, "PlayerGems"))

	yg = yg + ygems
	tg = tg + tgems

	-- Diff = сколько получаешь минус сколько отдаёшь, то есть твой итог.
	-- Отдал 12, получил 0 -> -12, ты в минусе.
	local dv, dg = tv - yv, tg - yg

	Calc.labels.you.Text = string.format(
		'You: <font color="#8ef58e">V %s</font> <font color="#8ec5ff">G %s</font> <font color="#8a8a96">%d/%d</font>',
		fmt(yv),
		fmt(yg),
		yn,
		yt
	)
	Calc.labels.them.Text = string.format(
		'Them: <font color="#8ef58e">V %s</font> <font color="#8ec5ff">G %s</font> <font color="#8a8a96">%d/%d</font>',
		fmt(tv),
		fmt(tg),
		tn,
		tt
	)
	-- Diff = ты минус он. Плюс — отдаёшь больше, чем получаешь (плохо, красный),
	-- минус — забираешь больше (хорошо, зелёный). Раньше было наоборот.
	local diffColor = function(n)
		if n < 0 then
			return "#ff7b7b"
		elseif n > 0 then
			return "#8ef58e"
		end
		return "#c8c8d0"
	end
	Calc.labels.diff.Text = string.format(
		'Diff: <font color="%s">V %s</font> <font color="%s">G %s</font>',
		diffColor(dv),
		sgn(dv),
		diffColor(dg),
		sgn(dg)
	)
	if dv < 0 then
		Calc.labels.state.Text = "you are overpaying"
		Calc.labels.state.TextColor3 = Color3.fromRGB(255, 123, 123)
	elseif dv > 0 then
		Calc.labels.state.Text = "you are winning"
		Calc.labels.state.TextColor3 = Color3.fromRGB(140, 245, 140)
	else
		Calc.labels.state.Text = "even"
		Calc.labels.state.TextColor3 = Color3.fromRGB(180, 180, 190)
	end

	-- итог авто-трейдера: решение + число, по которому он его принял
	if Calc.labels.auto then
		if not CFG.auto then
			Calc.labels.auto.Text = '<font color="#8a8a96">Auto: off</font>'
		else
			local col = "#8a8a96"
			if Auto.decision == "accept" or Auto.decision == "confirm" then
				col = "#8ef58e"
			elseif Auto.decision == "decline" then
				col = "#ff7b7b"
			end
			-- проценты и оба плюса рядом: видно, по какому числу принято
			local pctTxt = (Auto.pct == math.huge) and "inf%" or string.format("%+.1f%%", Auto.pct or 0)
			Calc.labels.auto.Text = string.format(
				'Auto: <font color="%s">%s</font>  <font color="#c8c8d0">%s</font>  <font color="#8a8a96">V%s G%s</font>',
				col,
				tostring(Auto.decision),
				pctTxt,
				sgn(math.floor(Auto.diffV or 0)),
				sgn(math.floor(Auto.diffG or 0))
			)
		end
	end
end

-- ---------------------------------------------------------------- auto trader
-- Принимает трейд только если итог (получаю минус отдаю) не ниже порога.
--
-- Как реально устроен трейд (проверено на живом обмене между аккаунтами):
--   кнопка одна, но подпись меняется: Accept -> Confirm
--   1) жмёшь Accept   -> Accepted=true, кнопка становится Confirm
--   2) оба нажали     -> сервер переводит State в "CONFIRM"
--   3) жмёшь Confirm  -> Confirmed=true, Deadline=+5с, идёт отсчёт
--   4) отсчёт вышел   -> State="PROCESSING" ("Saving trade...")
-- Поэтому жать надо строго по состоянию: повторное нажатие в той же фазе
-- снимает готовность, и трейд отваливается.
--
-- Авторитетные данные — TradeState с сервера: State/Accepted/Confirmed/
-- CurrencyToGive (гемы)/Deadline/Locked/Cancelled. ГУИ нужен только чтобы
-- нажать кнопку, поэтому суммы берём из состояния, а не из карточек.

local NET = RS:FindFirstChild("ModuleLoader")
	and RS.ModuleLoader:FindFirstChild("Shared")
	and RS.ModuleLoader.Shared:FindFirstChild("Network")

local function tradeRemote(name)
	local f = NET and NET:FindFirstChild("RemoteEvent")
	local e = f and f:FindFirstChild(name)
	if e and e:IsA("RemoteEvent") then
		return e
	end
	return nil
end

-- какой из Player1/Player2 — я
local function sideOf(p, name)
	if p.Player1 and p.Player1.Player == name then
		return p.Player1, p.Player2
	end
	return p.Player2, p.Player1
end

-- firesignal жмёт все соединения разом, и рабочий обработчик теряется
-- в дебаунсе (на кнопке их два, второй и переключает). Жмём по одному.
local function pressButton(btn)
	if not btn then
		return false
	end
	local fired = false
	if type(getconnections) == "function" then
		local okc, conns = pcall(getconnections, btn.Activated)
		if okc and type(conns) == "table" then
			for _, c in ipairs(conns) do
				pcall(function()
					c:Fire()
				end)
				fired = true
				task.wait(0.12)
			end
		end
	end
	if not fired then
		pcall(function()
			firesignal(btn.Activated)
		end)
		fired = true
	end
	return fired
end

-- TradeActions — сосед TradeMenu внутри TradeFrame, а не его потомок
local function tradeButtons(tm)
	local actions = tm and tm.Parent and tm.Parent:FindFirstChild("TradeActions")
	if not actions then
		return nil, nil
	end
	return actions:FindFirstChild("Accept"), actions:FindFirstChild("Decline")
end

local function btnLabel(btn)
	local l = btn and btn:FindFirstChildOfClass("TextLabel")
	return l and tostring(l.Text) or ""
end

-- поток состояний: единственный источник правды о фазе трейда
do
	-- перезагрузка скрипта не должна оставлять старые подключения:
	-- иначе каждый запуск добавляет ещё один слушатель
	local prev = getgenv().CTD_StateConn
	if prev then
		pcall(function()
			prev:Disconnect()
		end)
	end
	local e = tradeRemote("TradeState")
	if e then
		getgenv().CTD_StateConn = e.OnClientEvent:Connect(function(p)
			if type(p) == "table" then
				Auto.state = p
				Auto.stateAt = os.clock()
			end
		end)
	end
end

-- Чистое решение: только числа, без ГУИ и без состояния. Вынесено отдельно,
-- чтобы его можно было прогнать на тысячах комбинаций и убедиться, что рост
-- плюса НИКОГДА не отворачивает приём.
local function pctText(v)
	if v == math.huge then
		return "inf%"
	end
	return string.format("%.1f%%", v)
end

local function evaluate(yourV, theirV, yourG, theirG, cfg)
	cfg = cfg or CFG
	local diffV = theirV - yourV
	local diffG = theirG - yourG

	-- процент от отдаваемого. Отдаёшь ноль и получаешь юнит — это самый
	-- выгодный обмен, а не деление на ноль
	local pct
	if yourV > 0 then
		pct = diffV / yourV * 100
	elseif theirV > 0 then
		pct = math.huge
	else
		pct = 0
	end

	local mode = cfg.mode or "pct"
	local needPct = cfg.minPercent or 0
	local needVal = cfg.minValue or 0
	local needGem = cfg.minGems or 0
	local good, why

	-- везде сравнение "плюс не меньше порога": больше плюс — тем ближе приём
	if mode == "pct" then
		good = pct >= needPct
		why = pctText(pct) .. " vs " .. pctText(needPct)
	elseif mode == "val" then
		good = diffV >= needVal
		why = "V " .. sgn(math.floor(diffV)) .. " vs " .. sgn(math.floor(needVal))
	elseif mode == "gem" then
		good = diffG >= needGem
		why = "G " .. sgn(math.floor(diffG)) .. " vs " .. sgn(math.floor(needGem))
	else
		good = diffV >= needVal and diffG >= needGem
		why = "V " .. sgn(math.floor(diffV)) .. "/" .. sgn(math.floor(needVal))
			.. " G " .. sgn(math.floor(diffG)) .. "/" .. sgn(math.floor(needGem))
	end

	return good, diffV, diffG, pct, why
end

-- ---------------------------------------------------------------- trade hunter
-- Сам ищет трейды: шлёт запрос игроку, ждёт, пока сервер реально создаст
-- трейд, кладёт свою половину оффера и держит плюс по value+gem.
--
-- TradeSendRequest:FireServer(name) только открывает окно локально. Сервер
-- создаёт трейд лишь когда второй игрок согласится, и до этого TradeState
-- молчит, а TradeAddItem/TradeSetCurrency возвращают false. Поэтому "окно
-- открылось" != "трейд есть": ждём именно состояние с сервера.

-- Внутренние тайминги. Это не настройки: они нужны только чтобы не спамить
-- сервер запросами и не висеть вечно в мёртвом окне.
local HUNT_WAIT = 30 -- сколько жить запросу: человек должен успеть нажать Accept
local HUNT_EMPTY = 12 -- терпеть пустую вторую сторону
local HUNT_BAD = 10 -- терпеть невыгодную вторую сторону
local HUNT_GAP = 1.2 -- пауза между запросами
local HUNT_REPEAT = 20 -- одному и тому же не чаще, чем раз в 20 с

local Hunt = {
	state = "idle", -- idle | requesting | open | done
	target = nil,
	stateAt = 0,
	reqAt = 0,
	reqCount = 0,
	offered = false,
	emptySince = 0,
	badSince = 0,
	lastErr = "",
	waitLeft = 0,
	tried = {}, -- name -> os.time(), чтобы не долбить одного и того же
}

-- Игроки, с которыми игра РАЗРЕШАЕТ трейд прямо сейчас. Список строит сам
-- клиент: Main/Main/TradeRequests/RequestsFrame/List/ScrollingFrame/<Name>/
-- PlayerFrame/PossibleButtons/EnabledOptions/Trade. Стучаться к тем, кого тут
-- нет, бессмысленно — сервер такой запрос просто не создаёт (окно-заглушка
-- открывается локально, TradeState молчит, TradeSetCurrency возвращает false).
local function tradeRows()
	local out = {}
	local g = pg()
	if not g then
		return out
	end
	local main = g:FindFirstChild("Main")
	local inner = main and main:FindFirstChild("Main")
	local req = inner and inner:FindFirstChild("TradeRequests")
	local frame = req and req:FindFirstChild("RequestsFrame")
	local list = frame and frame:FindFirstChild("List")
	local sc = list and list:FindFirstChild("ScrollingFrame")
	if not sc then
		return out
	end
	for _, c in ipairs(sc:GetChildren()) do
		if c:IsA("Frame") and c.Name ~= "PlayerHolder" and c:FindFirstChild("PlayerFrame") then
			local pb = c.PlayerFrame:FindFirstChild("PossibleButtons")
			local en = pb and pb:FindFirstChild("EnabledOptions")
			if en and en:FindFirstChild("Trade") then
				out[#out + 1] = c.Name
			end
		end
	end
	return out
end

local function playerNames()
	local rows = tradeRows()
	if #rows > 0 then
		return rows
	end
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LP then
			list[#list + 1] = p.Name
		end
	end
	return list
end

-- следующий, кому можно стучаться. Запросы идут без остановки, но одного и
-- того же игрока не долбим чаще HUNT_REPEAT: иначе сервер режет по рейту, а
-- человек просто жмёт "отклонить". Возвращает имя и, если никого нет, сколько
-- секунд ждать до ближайшего.
local function nextTarget()
	local now = os.time()
	local best, bestAt = nil, math.huge
	for _, name in ipairs(playerNames()) do
		local at = Hunt.tried[name]
		if not at then
			return name, 0
		end
		if at < bestAt then
			best, bestAt = name, at
		end
	end
	if not best then
		return nil, 0 -- в сервере больше никого
	end
	local left = HUNT_REPEAT - (now - bestAt)
	if left > 0 then
		return nil, left
	end
	return best, 0
end

-- карточки моего инвентаря внутри окна трейда, от дешёвых к дорогим
local function giveCandidates(tm)
	local list = tm and tm.Parent and tm.Parent:FindFirstChild("InventoryFrame")
	local sc = list and P(list, "List/ScrollingFrame")
	local out = {}
	if not sc then
		return out
	end
	for _, c in ipairs(sc:GetChildren()) do
		if c:IsA("Frame") and c.Name ~= "TroopFrame" and c:FindFirstChild("TroopsFrame") then
			local rec = resolveRecord(c)
			out[#out + 1] = { card = c, v = (rec and rec.v) or 0, known = rec ~= nil }
		end
	end
	table.sort(out, function(a, b)
		return a.v < b.v
	end)
	return out
end

-- положить карточку в свою половину. Сначала кнопкой (ровно то, что делает
-- человек), потом ремоутом, если кнопки нет
local function addToOffer(card)
	local tf = card:FindFirstChild("TroopsFrame")
	local btn = tf and tf:FindFirstChild("InteractiveButton")
	if btn then
		local okc, conns = pcall(getconnections, btn.Activated)
		if okc and type(conns) == "table" and #conns > 0 then
			for _, c in ipairs(conns) do
				pcall(function()
					c:Fire()
				end)
				task.wait(0.12)
			end
			return true, "button"
		end
	end
	local RF = NET and NET:FindFirstChild("RemoteFunction")
	local f = RF and RF:FindFirstChild("TradeAddItem")
	if f then
		local okc, res = pcall(function()
			return f:InvokeServer(card.Name)
		end)
		if okc and res then
			return true, "remote"
		end
		return false, "remote false"
	end
	return false, "no path"
end

-- Items приходит и массивом, и словарём по uuid: #table на словаре даёт 0,
-- поэтому считаем через pairs
local function tableCount(t)
	if type(t) ~= "table" then
		return 0
	end
	local n = 0
	for _ in pairs(t) do
		n = n + 1
	end
	return n
end

local function countItems(sc)
	local n = 0
	if not sc then
		return 0
	end
	for _, c in ipairs(sc:GetChildren()) do
		if c:IsA("Frame") and c.Name ~= "TroopFrame" and c:FindFirstChild("TroopsFrame") then
			n = n + 1
		end
	end
	return n
end

-- закрыть окно и перейти к следующему
local function abandonTrade(tm, why)
	local acc, dec = tradeButtons(tm)
	Hunt.lastErr = why
	if dec then
		pressButton(dec)
	end
	Hunt.state = "done"
	Hunt.stateAt = os.clock()
	Hunt.offered = false
	Hunt.emptySince = 0
	Hunt.target = nil
end

local function huntTick()
	if not CFG.auto then
		Hunt.state = "idle"
		return
	end
	if DB.count == 0 or DB.at == 0 then
		Hunt.state = "no prices"
		return
	end

	local tm = tradeMenu()
	local open = tm ~= nil and isShown(tm)
	local st = Auto.state

	-- трейд реально есть на сервере?
	local live = open and st ~= nil and not st.Cancelled
		and (st.State == "OPEN" or st.State == "CONFIRM" or st.State == "PROCESSING")

	if live then
		if Hunt.state ~= "open" then
			Hunt.state = "open"
			Hunt.stateAt = os.clock()
			Hunt.offered = false
			Hunt.emptySince = 0
			Hunt.badSince = 0
		end
		return
	end

	-- окно открыто, но сервер молчит: запрос не приняли
	if open and not live then
		local since = os.clock() - Hunt.stateAt
		if Hunt.state == "requesting" and since > HUNT_WAIT then
			abandonTrade(tm, "no server trade")
			return
		end
		-- мёртвое окно (сервер уже отменил, а панель висит): добиваем ещё раз,
		-- иначе следующий запрос никогда не уйдёт
		if Hunt.state ~= "requesting" and since > HUNT_WAIT then
			abandonTrade(tm, "stale window")
		end
		return
	end

	-- окно закрыто (или вообще не открылось), но запрос уже улетел. Держим его
	-- HUNT_WAIT: иначе следующий уйдёт через секунду, а человек физически не
	-- успевает заметить приглашение и нажать Accept.
	if Hunt.state == "requesting" then
		if (os.clock() - Hunt.stateAt) < HUNT_WAIT then
			return
		end
		Hunt.state = "done"
		Hunt.target = nil
	end

	if (os.clock() - Hunt.reqAt) < HUNT_GAP then
		return
	end

	local name, wait = nextTarget()
	if not name then
		-- либо в сервере никого, либо все получили запрос только что
		if wait > 0 then
			Hunt.state = "waiting"
			Hunt.waitLeft = math.floor(wait)
		else
			Hunt.state = "alone"
			Hunt.waitLeft = 0
		end
		return
	end

	local re = tradeRemote("TradeSendRequest")
	if not re then
		Hunt.state = "no remote"
		return
	end
	Hunt.tried[name] = os.time()
	Hunt.target = name
	Hunt.state = "requesting"
	Hunt.stateAt = os.clock()
	Hunt.reqAt = os.clock()
	Hunt.reqCount = Hunt.reqCount + 1
	Hunt.waitLeft = 0
	pcall(function()
		re:FireServer(name)
	end)
end

-- положить свою половину: один раз на трейд
-- положить свою половину: по умолчанию ВСЁ, что есть с известной ценой.
-- Игра сама упрётся в лимит слотов оффера — добавляем, пока растёт счётчик,
-- и на первом же отказе останавливаемся.
local function offerOnce(tm, st)
	if Hunt.offered or not tm then
		return
	end

	local me = sideOf(st, LP.Name)
	local mine = me and me.Items or {}
	if #mine > 0 then
		return -- уже что-то стоит, не дублируем
	end

	local cands = giveCandidates(tm)
	local sc = offerItems(tm, "YourItemsOffer")
	local spent, put = 0, 0
	local slots = countItems(sc)

	-- кладём ВСЁ, что есть с известной ценой: лишнее потом срежет trimToTarget,
	-- когда вторая сторона что-то положит. Игра сама упрётся в лимит слотов.
	for _, e in ipairs(cands) do
		-- юнит вне прайс-листа не отдаём: его цена неизвестна, и мой итог
		-- посчитается меньше, чем я реально отдаю
		if e.known then
			local ok, how = addToOffer(e.card)
			task.wait(0.1)
			local now = countItems(sc)
			if now > slots then
				slots = now
				spent = spent + e.v
				put = put + 1
			else
				Hunt.lastErr = ok and "offer full" or ("add failed: " .. tostring(how))
				break
			end
		end
	end

	-- если положить ничего не вышло, offered остаётся false и следующий тик
	-- попробует снова: иначе трейд навсегда останется пустым с моей стороны
	if put == 0 and (CFG.huntGems or 0) <= 0 then
		Hunt.lastErr = #cands == 0 and "no units in inventory" or "no priced units to offer"
		return
	end
	Hunt.offered = true

	local gems = CFG.huntGems or 0
	if gems > 0 then
		local RF = NET and NET:FindFirstChild("RemoteFunction")
		local f = RF and RF:FindFirstChild("TradeSetCurrency")
		if f then
			pcall(function()
				f:InvokeServer(math.floor(gems))
			end)
		end
	end

	Hunt.putValue = spent
end

local function myOfferCards(tm)
	local sc = offerItems(tm, "YourItemsOffer")
	local out = {}
	if not sc then
		return out
	end
	for _, c in ipairs(sc:GetChildren()) do
		if c:IsA("Frame") and c.Name ~= "TroopFrame" and c:FindFirstChild("TroopsFrame") then
			local rec = resolveRecord(c)
			out[#out + 1] = { card = c, v = (rec and rec.v) or 0 }
		end
	end
	return out
end

-- убрать юнит из своей половины. Сначала ремоут, потом та же кнопка-переключатель;
-- результат проверяем по счётчику, а не по ответу вызова
local function removeFromOffer(tm, card)
	local sc = offerItems(tm, "YourItemsOffer")
	local before = countItems(sc)
	local RF = NET and NET:FindFirstChild("RemoteFunction")
	local f = RF and RF:FindFirstChild("TradeRemoveItem")
	if f then
		pcall(function()
			f:InvokeServer(card.Name)
		end)
		task.wait(0.2)
		if countItems(sc) < before then
			return true, "remote"
		end
	end
	local tf = card:FindFirstChild("TroopsFrame")
	local btn = tf and tf:FindFirstChild("InteractiveButton")
	if btn then
		local okc, conns = pcall(getconnections, btn.Activated)
		if okc and type(conns) == "table" then
			for _, c in ipairs(conns) do
				pcall(function()
					c:Fire()
				end)
				task.wait(0.12)
			end
			task.wait(0.2)
			if countItems(sc) < before then
				return true, "button"
			end
		end
	end
	return false, "failed"
end

-- сколько максимум я имею права отдать при текущем оффере партнёра.
-- Выводится из того же порога, по которому принимается решение.
local function valueCap(theirV, cfg)
	local mode = cfg.mode or "pct"
	-- Крошечный запас. Ровно на границе float может дать 4.9999999% вместо
	-- 5%, решение уйдёт в отказ, и бот срежет лишний юнит. Запас уводит нас
	-- на волосок внутрь выгодной зоны.
	local eps = math.abs(theirV) * 1e-9 + 1e-9
	if mode == "pct" then
		local mult = 1 + (cfg.minPercent or 0) / 100
		if mult <= 0.01 then
			return 0
		end
		return math.max(0, theirV / mult - eps)
	elseif mode == "val" or mode == "both" then
		return math.max(0, theirV - (cfg.minValue or 0) - eps)
	end
	return nil -- режим гемов: Value меня не ограничивает
end

-- Снимаем с себя, пока не выйдем в плюс. Берём самый дорогой юнит, снятие
-- которого не проваливает нас ниже цели (чтобы не отрезать лишнего), а если
-- такого нет — самый дешёвый.
local function trimToTarget(tm, cap)
	local sc = offerItems(tm, "YourItemsOffer")
	local changed = false
	for _ = 1, 30 do
		local yv = select(1, sideSum(sc))
		if yv <= cap then
			break
		end
		local cards = myOfferCards(tm)
		if #cards == 0 then
			break
		end
		local excess = yv - cap
		local pick
		for _, e in ipairs(cards) do
			if e.v <= excess and (not pick or e.v > pick.v) then
				pick = e
			end
		end
		if not pick then
			for _, e in ipairs(cards) do
				if not pick or e.v < pick.v then
					pick = e
				end
			end
		end
		if not pick then
			break
		end
		local ok, how = removeFromOffer(tm, pick.card)
		if not ok then
			Hunt.lastErr = "remove failed: " .. tostring(how)
			break
		end
		changed = true
	end
	Hunt.putValue = select(1, sideSum(sc))
	return changed
end

local function autoTick()
	if not CFG.auto and not CFG.auto then
		Auto.decision = "off"
		Auto.msg = ""
		Auto.accepted = false
		return
	end

	local tm = tradeMenu()
	if not tm or not isShown(tm) then
		Auto.decision = "no trade"
		Auto.msg = ""
		Auto.accepted = false
		Auto.state = nil
		return
	end

	local st = Auto.state
	if not st then
		Auto.decision = "waiting"
		Auto.msg = "no state"
		return
	end
	if st.Cancelled then
		Auto.decision = "cancelled"
		Auto.msg = ""
		return
	end

	local me, them = sideOf(st, LP.Name)
	if not me then
		Auto.decision = "?"
		Auto.msg = "side not found"
		return
	end

	-- Цены — основа решения. С пустым прайсом любая оферта выглядит выгодной,
	-- поэтому без загруженного списка не торгуем вообще.
	if DB.count == 0 or DB.at == 0 then
		Auto.decision = "no prices"
		Auto.msg = "price list not loaded"
		return
	end

	local yv, yg, yn, yt, yunk = sideSum(offerItems(tm, "YourItemsOffer"))
	local tv, tg, tn, tt, tunk = sideSum(offerItems(tm, "PlayerItemsOffer"))

	-- гемы берём из состояния: текстбокс можно не заметить, сервер знает точно
	local ygems = tonumber(me.CurrencyToGive) or gemOf(gemBox(tm, "YourGems"))
	local tgems = tonumber(them and them.CurrencyToGive) or gemOf(gemBox(tm, "PlayerGems"))

	-- Курса гема не существует (сайт держит "Gems" пустой записью), поэтому
	-- никаких пересчётов: Value считается только по юнитам, гемы — отдельным
	-- числом. Плюс всегда "получил минус отдал", и проверка всегда ">=", так
	-- что больший плюс физически не может быть отвергнут.
	local yourV, theirV = yv, tv
	local diffV = theirV - yourV
	local diffG = tgems - ygems

	local good, _dv, _dg, pct, why = evaluate(yourV, theirV, ygems, tgems)

	-- Сверка: сервер и окно обязаны говорить одно и то же. Если расходятся,
	-- значит окно показывает не то, что реально в трейде (так уже было:
	-- карточки есть, а на сервере Items пустой). Верить нельзя — ждём.
	local guiY = countItems(offerItems(tm, "YourItemsOffer"))
	local guiT = countItems(offerItems(tm, "PlayerItemsOffer"))
	local stY = tableCount(me.Items)
	local stT = tableCount(them and them.Items)
	Auto.guiY, Auto.guiT, Auto.stY, Auto.stT = guiY, guiT, stY, stT
	if CFG.verifyStrict and (guiY ~= stY or guiT ~= stT) then
		Auto.decision = "desync"
		Auto.msg = string.format("gui %d/%d vs state %d/%d", guiY, guiT, stY, stT)
		return
	end

	Auto.diffV, Auto.diffG, Auto.pct = diffV, diffG, pct
	Auto.diff = diffV
	Auto.yourV, Auto.theirV = yourV, theirV
	Auto.ygems, Auto.tgems = ygems, tgems
	Auto.yunk, Auto.tunk = yunk, tunk
	Auto.phase = st.State

	local acc, dec = tradeButtons(tm)
	Auto.hasAccept, Auto.hasDecline = acc ~= nil, dec ~= nil

	-- залочено или сохраняется — не трогаем вообще ничего
	if st.Locked or st.State == "PROCESSING" then
		Auto.decision = "locked"
		Auto.msg = tostring(st.State)
		return
	end

	-- охота: один раз кладём свою половину, дальше ждём вторую сторону
	if CFG.auto and st.State == "OPEN" then
		offerOnce(tm, st)
	end

	-- пустая оферта: жать нечего, сервер всё равно ответит EMPTY_TRADE
	if yt == 0 and tt == 0 and ygems == 0 and tgems == 0 then
		Auto.decision = "empty"
		Auto.msg = ""
		return
	end

	-- охота всегда блокирует юниты вне прайс-листа: их цена не проверена
	if good and (CFG.strictUnknown or CFG.auto) and (yunk > 0 or tunk > 0) then
		good = false
		why = why .. " (unknown units)"
	end

	-- Таймауты охоты: держать вечно открытый трейд нельзя, он блокирует
	-- следующие запросы. Пусто на той стороне -> отклоняем. Есть вещи, но
	-- плюса нет -> тоже отклоняем, но даём больше времени.
	if CFG.auto and st.State == "OPEN" then
		local theirsEmpty = (tt == 0 and tgems == 0)
		-- они что-то дали, но мне всё ещё невыгодно: отрезаем от себя, пока
		-- не выйдем в порог. Один шаг за тик, чтобы суммы не были устаревшими.
		if not theirsEmpty and not good then
			local cap = valueCap(tv, CFG)
			if cap and trimToTarget(tm, cap) then
				return
			end
		end
		if theirsEmpty then
			if Hunt.emptySince == 0 then
				Hunt.emptySince = os.clock()
			end
			if (os.clock() - Hunt.emptySince) > HUNT_EMPTY then
				Auto.decision = "decline"
				Auto.msg = "empty " .. tostring(math.floor(HUNT_EMPTY)) .. "s"
				abandonTrade(tm, "empty timeout")
				return
			end
		elseif not good then
			Hunt.emptySince = 0
			if Hunt.badSince == 0 then
				Hunt.badSince = os.clock()
			end
			if (os.clock() - Hunt.badSince) > HUNT_BAD then
				Auto.decision = "decline"
				Auto.msg = "no profit " .. tostring(math.floor(HUNT_BAD)) .. "s"
				abandonTrade(tm, "bad timeout")
				return
			end
		else
			Hunt.emptySince = 0
			Hunt.badSince = 0
		end
	end

	if st.State == "OPEN" then
		if not good then
			Auto.decision = "decline"
			Auto.msg = why
			-- оферта просела уже после нажатия: снимаем готовность
			if me.Accepted and CFG.autoDecline and dec and not CFG.dryRun then
				pressButton(dec)
				Auto.acts = Auto.acts + 1
			end
			Auto.accepted = false
			return
		end

		Auto.decision = "accept"
		Auto.msg = why

		if me.Accepted then
			Auto.accepted = true
			Auto.msg = Auto.msg .. " (ready)"
			return
		end
		if btnLabel(acc) ~= "Accept" then
			Auto.msg = Auto.msg .. " btn=" .. btnLabel(acc)
			return
		end
		if CFG.dryRun then
			Auto.msg = Auto.msg .. " (dry)"
			return
		end
		pressButton(acc)
		Auto.acts = Auto.acts + 1
		Auto.accepted = true
		return
	end

	if st.State == "CONFIRM" then
		-- Финальная сверка. Оферта залочена, но подтверждать вслепую нельзя:
		-- если плюс не сходится — отказываемся, а не жмём Confirm.
		if not good then
			Auto.decision = "decline"
			Auto.msg = "final check: " .. why
			if dec and not CFG.dryRun then
				pressButton(dec)
				Auto.acts = Auto.acts + 1
			end
			return
		end
		Auto.decision = "confirm"
		Auto.msg = "offer locked, " .. why
		if me.Confirmed then
			Auto.msg = "waiting for them"
			return
		end
		if btnLabel(acc) ~= "Confirm" then
			Auto.msg = Auto.msg .. " btn=" .. btnLabel(acc)
			return
		end
		if CFG.dryRun then
			Auto.msg = Auto.msg .. " (dry)"
			return
		end
		pressButton(acc)
		Auto.acts = Auto.acts + 1
		return
	end

	Auto.decision = "phase"
	Auto.msg = tostring(st.State)
end

-- ---------------------------------------------------------------- refresh

local Refreshing = false

local function refresh(force)
	if Refreshing then
		return
	end
	if not force and DB.at > 0 and (os.time() - DB.at) < CFG.refreshMin * 60 then
		return
	end
	Refreshing = true
	DB.status = "загрузка..."
	task.spawn(function()
		local body, err = httpGet(URL)
		if not body then
			DB.status = "ошибка сети: " .. tostring(err)
			Refreshing = false
			return
		end
		local byName, byTok, list, count, rows = buildFromPage(body)
		if not byName then
			DB.status = "ошибка парсинга: " .. tostring(byTok)
			Refreshing = false
			return
		end
		DB.byName = byName
		DB.byTok = byTok
		DB.list = list
		DB.cache = {}
		DB.count = count
		DB.rows = rows
		DB.at = os.time()

		DB.status = string.format("ok: %d из %d строк", count, rows)
		Refreshing = false
		log(DB.status)
	end)
end

-- быстрый проход по известным контейнерам; полный обход PlayerGui — реже
local function fastScan()
	local g = pg()
	if not g then
		return
	end
	scanContainer(P(g, "Main/Main/Inventory/InventoryFrame/List/ScrollingFrame"))
	local tm = tradeMenu()
	if tm then
		scanContainer(offerItems(tm, "YourItemsOffer"))
		scanContainer(offerItems(tm, "PlayerItemsOffer"))
	end
end

-- ---------------------------------------------------------------- init

DB.byIcon = buildIconMap()
do
	local n = 0
	for _ in pairs(DB.byIcon) do
		n = n + 1
	end
	log("иконок в базе: " .. tostring(n))
end

-- инвалидируем кеш реплики при её обновлении
do
	local RE = findRemoteEvents()
	if RE then
		for _, name in ipairs({ "ReplicaCreate", "ReplicaSet" }) do
			local e = RE:FindFirstChild(name)
			if e and e:IsA("RemoteEvent") then
				e.OnClientEvent:Connect(function()
					DataAt = 0
				end)
			end
		end
	end
end

replicaData(true)
-- снимаем плашки прошлой версии: badgeFor переиспользует готовый инстанс,
-- поэтому новая геометрия иначе не применится
do
	local g = pg()
	if g then
		pcall(function()
			for _, d in ipairs(g:GetDescendants()) do
				if d.Name == BADGE_NAME or d.Name == "__vValueBadge" then
					d:Destroy()
				end
			end
		end)
	end
end
refresh(true)

task.spawn(function()
	local tick = 0
	while not CFG.dead do
		task.wait(0.5)
		tick = tick + 1
		pcall(fastScan)
		if tick % 4 == 0 then
			pcall(scanAll)
		end
		pcall(updateCalc)
	end
end)

task.spawn(function()
	while not CFG.dead do
		task.wait(60)
		pcall(refresh, false)
	end
end)

-- авто-трейдер тикает чаще плашек: партнёр меняет оферту быстро
task.spawn(function()
	while not CFG.dead do
		task.wait(0.35)
		if not CFG.dead and CFG.auto then
			pcall(huntTick)
			pcall(autoTick)
		end
	end
end)

-- API для консоли
getgenv().CTDValues = {
	DB = DB,
	CFG = CFG,
	refresh = refresh,
	scan = scanAll,
	price = priceOf,
	cardName = cardName,
	scanContainer = scanContainer,
	sideSum = sideSum,
	tradeMenu = tradeMenu,
	gemOf = gemOf,
	buildCalc = buildCalc,
	updateCalc = updateCalc,
	isShown = isShown,
	autoTick = autoTick,
	evaluate = evaluate,
	hunt = Hunt,
	huntTick = huntTick,
	valueCap = valueCap,
	tableCount = tableCount,
	trimToTarget = trimToTarget,
	offerOnce = offerOnce,
	auto = Auto,
	offerItems = offerItems,
	gemBox = gemBox,
	pressButton = pressButton,
	tradeButtons = tradeButtons,
	sideOf = sideOf,
}
