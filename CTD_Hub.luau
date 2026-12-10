if not game:IsLoaded() then
	game.Loaded:Wait()
end
if game.GameId ~= 10762636904 then
	return
end
local Attribution = { Author = "krendel", OpenButton = "krendel | Camera TD Hub", ToggleHint = "krendel | RightShift to toggle" }
local function verifyAttribution(_drzafxvla, _0x6912, _gtmphsqc)
	local function l1ll1llll11(_1lI1llIIlI1)
		if type(_1lI1llIIlI1) ~= "string" then
			return nil
		end
		local l1II1IIll1I1I = 0
		for _izootzhhm = 1, #_1lI1llIIlI1 do
			l1II1IIll1I1I = (l1II1IIll1I1I * 131 + string.byte(_1lI1llIIlI1, _izootzhhm)) % 10000019
		end
		return l1II1IIll1I1I
	end
	return l1ll1llll11(_drzafxvla) == 5897883 and l1ll1llll11(_0x6912) == 2362342 and l1ll1llll11(_gtmphsqc) == 3974647
end
assert(
	verifyAttribution(Attribution.Author, Attribution.OpenButton, Attribution.ToggleHint),
	"Camera TD Hub attribution check failed"
)
local Environment = getgenv()
local _1llIII1lll = { CoreEntered = os.clock() }
Environment.__CameraTDStartupMarks = _1llIII1lll
if
	Environment.__CameraTDBoot
	and Environment.__CameraTDBoot.Loading
	and os.clock() - Environment.__CameraTDBoot.At < 30
then
	return
end
Environment.__CameraTDBoot = { Loading = true, At = os.clock() }
if Environment.CameraTDHub and Environment.CameraTDHub.Destroy then
	pcall(Environment.CameraTDHub.Destroy)
end
local Hub = {
	Running = true,
	Connections = {},
	Towers = {},
	Units = {},
	Pending = {},
	Removed = {},
	Serial = 0,
	Status = {},
	Widgets = {},
	Folder = "CameraTD_Macros",
	Next = {},
	Bound = {},
	FPSOriginal = {},
	LobbyId = 132929771812494,
	TradingId = 85725785704440,
	MatchId = 114068177100380,
	Version = 1,
}
Environment.CameraTDHub = Hub
function Hub.AssertBrand(_II1lIl111)
	local _0x286c87c = verifyAttribution(Attribution.Author, Attribution.OpenButton, Attribution.ToggleHint)
	if _II1lIl111 then
		_0x286c87c = _0x286c87c
			and type(_II1lIl111.OpenButton) == "table"
			and verifyAttribution(_II1lIl111.Author, _II1lIl111.OpenButton.Title, Attribution.ToggleHint)
	end
	if _0x286c87c then
		return true
	end
	if Hub.Destroy then
		pcall(Hub.Destroy)
	end
	Hub.Running, Hub.Playing = false, false
	Environment.__CameraTDBoot = nil
	error("Camera TD Hub attribution check failed", 0)
end
Hub.KnownCosts = {}
Hub.FPSOriginal = setmetatable({}, { __mode = "k" })
local Players = game:GetService("Players")
local TweenService = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Settings = {
	Map = "Toilet City",
	LastJoinedMap = "",
	LastJoinedMapAt = 0,
	Players = 1,
	AutoLobby = false,
	DeadMatchGuard = true,
	DeadMatchTimeout = 60,
	JoinMethod = "TP",
	StartNow = true,
	SummonAmount = 1,
	SummonCrate = "Basic Crate",
	SummonDelay = 1,
	AutoSummon = false,
	Difficulty = "Easy",
	AutoDifficulty = true,
	AutoSkip = false,
	StopAutoSkipAt = "",
	AutoSellFarm = false,
	SellFarmWave = 30,
	SellFarmDelay = 0.1,
	AutoSpeed = false,
	SpeedScale = 1,
	Modifiers = {},
	ModifierNames = {},
	EndAction = "None",
	AutoReturnEnabled = false,
	AutoReturnAfter = 5,
	ReturnDelay = 10,
	MatchesPlayed = 0,
	RewardCycle = 0,
	RewardHoldAt = 0,
	RewardHoldPending = false,
	Profile = "",
	NewProfileName = "",
	AutoPlayback = false,
	PlaybackMode = "Hybrid",
	MacroOwners = {},
	ActionTimeout = 120,
	AutoExecute = true,
	AutoPlace = false,
	AutoUpgrade = false,
	AutoDelay = 0.1,
	PlacementRange = 0,
	ShowRange = false,
	MoveAround = false,
	MovePattern = "Circle",
	AntiAFK = true,
	AutoClaimQuest = false,
	AutoClaimPassQuest = false,
	AutoClaimBattlepass = false,
	AutoClaimPremium = false,
	AutoBuyCrate = false,
	BuyCrateAmount = 1,
	AutoOpenCrate = false,
	OpenCrateName = "Exclusive Turkey Crate",
	OpenCrateAmount = 1,
	CrateDelay = 2,
	ClosePlacement = false,
	UnlockPlacement = false,
	IgnoreLimits = false,
	AllowOverlap = false,
	PlacementUnit = "",
	PackCount = 10,
	FPSBoost = false,
	BlackScreen = false,
	RemoveVisuals = false,
	VisualMethod = "Normal",
	HideGameNotifications = false,
	HideName = false,
	HideUser = false,
	WebhookURL = "",
	WebhookEnabled = false,
	WebhookMatchEnd = true,
	WebhookSummon = true,
	WebhookUserID = "",
	Lang = "", -- "" = язык ещё не выбран, при старте спросим
}
Hub.Settings = Settings
Hub.SettingsFolder = Hub.Folder .. "/Settings"
Hub.SettingsFile = Hub.SettingsFolder .. "/" .. LocalPlayer.Name .. ".json"
Hub.FS = type(readfile) == "function"
	and type(writefile) == "function"
	and type(isfile) == "function"
	and type(makefolder) == "function"
	and type(isfolder) == "function"
	and type(listfiles) == "function"
if Hub.FS then
	pcall(function()
		if not isfolder(Hub.Folder) then
			makefolder(Hub.Folder)
		end
		if not isfolder(Hub.SettingsFolder) then
			makefolder(Hub.SettingsFolder)
		end
	end)
end
function Hub.Connect(_11II1I1lIIl, _yorwemf)
	local __xwle_guygc = _11II1I1lIIl:Connect(function(...)
		if Hub.Running then
			_yorwemf(...)
		end
	end)
	table.insert(Hub.Connections, __xwle_guygc)
	return __xwle_guygc
end
function Hub.Path(_0x264808, _0xa8b564)
	local _zxpcgfrwx = _0x264808
	for _0x9d963423 in _0xa8b564:gmatch("[^/]+") do
		_zxpcgfrwx = _zxpcgfrwx and _zxpcgfrwx:FindFirstChild(_0x9d963423)
	end
	return _zxpcgfrwx
end
function Hub.Notify(___jbafre)
	warn("[Camera TD Hub] " .. tostring(___jbafre))
	if Hub.UI then
		pcall(function()
			Hub.UI:Notify({ Title = "Camera TD", Content = tostring(___jbafre), Duration = 5 })
		end)
	end
end
function Hub.SetStatus(_uhyhhcitw, _cnnyhio)
	if Hub.Status[_uhyhhcitw] == _cnnyhio then
		return
	end
	Hub.Status[_uhyhhcitw] = _cnnyhio
	local _0x80daa = Hub.Widgets[_uhyhhcitw]
	if _0x80daa then
		pcall(function()
			_0x80daa:SetDesc(_cnnyhio)
		end)
	end
end
function Hub.SafeName(_wdpzgsm)
	return tostring(_wdpzgsm or ""):gsub('[%c<>:"/\\|?*]', ""):sub(1, 64):match("^%s*(.-)%s*$"):gsub("[%. ]+$", "")
end
function Hub.File(_0xab372ae9)
	return Hub.Folder .. "/" .. Hub.SafeName(_0xab372ae9) .. ".json"
end
function Hub.Read(_0x609dfb0)
	if not Hub.FS or not isfile(_0x609dfb0) then
		return nil
	end
	local llIIIIll1, _yvwwleyakz = pcall(function()
		return HttpService:JSONDecode(readfile(_0x609dfb0))
	end)
	return llIIIIll1 and type(_yvwwleyakz) == "table" and _yvwwleyakz or nil
end
function Hub.Write(IIIlIIlIlIl, llllll111I)
	if not Hub.FS then
		return false, "Executor filesystem unavailable"
	end
	local _0xe74b0, _I11lIl11llll = pcall(function()
		local lIIIllIl1l1l = HttpService:JSONEncode(llllll111I)
		writefile(IIIlIIlIlIl .. ".pending", lIIIllIl1l1l)
		assert(readfile(IIIlIIlIlIl .. ".pending") == lIIIllIl1l1l, "Pending verification failed")
		assert(type(HttpService:JSONDecode(lIIIllIl1l1l)) == "table", "JSON verification failed")
		if isfile(IIIlIIlIlIl) then
			writefile(IIIlIIlIlIl .. ".bak", readfile(IIIlIIlIlIl))
		end
		writefile(IIIlIIlIlIl, lIIIllIl1l1l)
		assert(readfile(IIIlIIlIlIl) == lIIIllIl1l1l, "Final verification failed; backup preserved")
		if type(delfile) == "function" then
			delfile(IIIlIIlIlIl .. ".pending")
		end
	end)
	return _0xe74b0, _I11lIl11llll
end
function Hub.ProfileOwner(_qmybtw_, _tksbcpgz, _0x3fc18e6)
	Settings.MacroOwners = type(Settings.MacroOwners) == "table" and Settings.MacroOwners or {}
	local _pyfmdhne = Hub.SafeName(_qmybtw_)
	local _1IIlII111I1l1 = type(_tksbcpgz) == "table" and tonumber(_tksbcpgz.OwnerUserId) or nil
	local _0xb5ea = _1IIlII111I1l1 or tonumber(Settings.MacroOwners[_pyfmdhne])
	if _1IIlII111I1l1 then
		Settings.MacroOwners[_pyfmdhne] = _1IIlII111I1l1
		if _0x3fc18e6 and Hub.FS then
			_tksbcpgz.OwnerUserId = nil
			local _IIllI11 = Hub.Write(Hub.File(_pyfmdhne), _tksbcpgz)
			if not _IIllI11 then
				_tksbcpgz.OwnerUserId = _1IIlII111I1l1
			end
			if _IIllI11 then
				Hub.SaveSettings()
			end
		end
	end
	return _0xb5ea
end
function Hub.SetProfileOwner(_1I111lIIl, ll1lII11)
	Settings.MacroOwners = type(Settings.MacroOwners) == "table" and Settings.MacroOwners or {}
	Settings.MacroOwners[Hub.SafeName(_1I111lIIl)] = tonumber(ll1lII11) or LocalPlayer.UserId
	Hub.SaveSettings()
end
function Hub.LoadAccountSettings()
	local llII1Ill1l = Hub.Read(Hub.SettingsFile)
	if llII1Ill1l then
		return llII1Ill1l
	end
	local _0x754618 = Hub.Read(Hub.Folder .. "/Settings.json")
	if not _0x754618 then
		return nil
	end
	local _zooyahio = Hub.SettingsFolder .. "/.legacy-owner.json"
	local IlIl1lIIIl11I1 = Hub.Read(_zooyahio)
	if IlIl1lIIIl11I1 and tonumber(IlIl1lIIIl11I1.UserId) ~= LocalPlayer.UserId then
		return nil
	end
	if not IlIl1lIIIl11I1 then
		local _0xa3fb = Hub.Write(_zooyahio, { UserId = LocalPlayer.UserId, Username = LocalPlayer.Name })
		if not _0xa3fb then
			return nil
		end
	end
	local _pegvaxpvptli = Hub.Write(Hub.SettingsFile, _0x754618)
	return _pegvaxpvptli and _0x754618 or nil
end
do
	local _rbnr_plth = Hub.LoadAccountSettings()
	if _rbnr_plth then
		for _jyrk_g_ejqh, _morcoba_bujef in pairs(Settings) do
			if type(_rbnr_plth[_jyrk_g_ejqh]) == type(_morcoba_bujef) then
				Settings[_jyrk_g_ejqh] = _rbnr_plth[_jyrk_g_ejqh]
			end
		end
	end
	Settings.SummonAmount = Settings.SummonAmount == 10 and 10 or 1
	if not table.find({ "Basic Crate", "Mythic Crate" }, Settings.SummonCrate) then
		Settings.SummonCrate = "Basic Crate"
	end
	if not table.find({ 1, 3, 10 }, Settings.BuyCrateAmount) then
		Settings.BuyCrateAmount = 1
	end
	Settings.OpenCrateAmount = Settings.OpenCrateAmount == 10 and 10 or 1
	Settings.CrateDelay = math.clamp(tonumber(Settings.CrateDelay) or 2, 1, 10)
	Settings.SummonDelay = math.clamp(Settings.SummonDelay, 0.1, 10)
	Settings.AutoDelay = math.clamp(Settings.AutoDelay, 0.1, 10)
	Settings.SellFarmWave = math.max(1, math.floor(tonumber(Settings.SellFarmWave) or 30))
	Settings.SellFarmDelay = math.clamp(tonumber(Settings.SellFarmDelay) or 0.1, 0.1, 10)
	Settings.JoinMethod = Settings.JoinMethod == "Walk" and "Walk" or "TP"
	Settings.DeadMatchGuard = Settings.DeadMatchGuard ~= false
	Settings.DeadMatchTimeout = math.clamp(math.floor(tonumber(Settings.DeadMatchTimeout) or 60), 20, 300)
	Settings.Players = math.clamp(math.floor(Settings.Players), 1, 5)
	Settings.PlacementRange = math.clamp(Settings.PlacementRange, 0, 100)
	Settings.ActionTimeout = math.clamp(Settings.ActionTimeout, 10, 600)
	Settings.AutoReturnEnabled = Settings.AutoReturnEnabled == true
	Settings.AutoReturnAfter = math.clamp(math.floor(tonumber(Settings.AutoReturnAfter) or 5), 1, 50)
	Settings.ReturnDelay = math.clamp(tonumber(Settings.ReturnDelay) or 10, 0, 120)
	Settings.MatchesPlayed = math.max(0, math.floor(tonumber(Settings.MatchesPlayed) or 0))
	Settings.RewardCycle = math.max(0, math.floor(tonumber(Settings.RewardCycle) or 0))
	Settings.RewardHoldAt = tonumber(Settings.RewardHoldAt) or 0
	Settings.RewardHoldPending = Settings.RewardHoldPending == true
	if not table.find({ "None", "Replay", "Return" }, Settings.EndAction) then
		Settings.EndAction = "None"
	end
	if Settings.Difficulty == "HalloweenEasy" then
		Settings.Difficulty = "Halloween Easy"
	end
	if Settings.Difficulty == "HalloweenHard" then
		Settings.Difficulty = "Halloween Hard"
	end
	if
		not table.find(
			{ "Easy", "Normal", "Hard", "Insane", "Nightmare", "Halloween Easy", "Halloween Hard" },
			Settings.Difficulty
		)
	then
		Settings.Difficulty = "Easy"
	end
	if Settings.PlaybackMode == "Wave + Time" or Settings.PlaybackMode == "Wave" then
		Settings.PlaybackMode = "Hybrid"
	end
	if not table.find({ "Hybrid", "Time", "Money" }, Settings.PlaybackMode) then
		Settings.PlaybackMode = "Hybrid"
	end
	if not table.find({ 1, 1.5, 2 }, Settings.SpeedScale) then
		Settings.SpeedScale = 1
	end
	Settings.WebhookURL = Settings.WebhookURL:match("^%s*(.-)%s*$")
	Settings.Profile = Hub.SafeName(Settings.Profile)
	if Settings.Profile:lower() == "settings" then
		Settings.Profile = ""
	end
end
function Hub.SaveSettings()
	if Hub.SaveQueued then
		return
	end
	Hub.SaveQueued = true
	task.delay(0.3, function()
		Hub.SaveQueued = false
		if Hub.Running and Hub.FS then
			local _0x67742dd4, _0xa474 = Hub.Write(Hub.SettingsFile, Settings)
			if not _0x67742dd4 then
				Hub.SetStatus("Macro", "Settings save failed: " .. tostring(_0xa474))
			end
		end
	end)
end
-- ==== i18n: en / ru / uk ====
-- Перевод на лету: L("...") отдаёт строку на текущем языке, а если перевода
-- нет — английский оригинал. Ключ — сам английский текст, поэтому обёртки
-- вокруг виджетов ниже не требуют правок в местах вызова.
local I18N = {
	ru = {
		["After Match"] = "После матча",
		["Amount"] = "Количество",
		["Anti-AFK"] = "Анти-АФК",
		["Auto Buy Turkey Crate"] = "Авто-покупка турецкого ящика",
		["Auto Claim"] = "Авто-получение",
		["Auto Claim Daily Quests"] = "Авто-получение дейликов",
		["Claim Ready Quests Now"] = "Забрать готовые задания",
		["Claims finished Daily and Weekly quests and the bonus for completing a whole set."] = "Забирает выполненные дейлики и недельные, а также бонус за весь набор.",
		["Auto Claim Event Tiers"] = "Авто-получение наград ивента",
		["Auto Claim Turkey Missions"] = "Авто-получение турецких миссий",
		["Auto Execute"] = "Авто-запуск",
		["Auto Join & Start"] = "Авто-вход и старт",
		["Leave Dead Match"] = "Выход из мёртвой катки",
		["Leaves to the lobby when a match stays on wave 0 with no units and a full base."] = "Уходит в лобби, если катка висит на 0 волне без юнитов и с целой базой.",
		["Dead Match Timeout"] = "Таймаут мёртвой катки",
		["How long wave 0 has to last before the hub gives up on the match."] = "Сколько секунд держится 0 волна, прежде чем хаб бросит катку.",
		["Auto Open Crate"] = "Авто-открытие ящиков",
		["Auto Place"] = "Авто-расстановка",
		["Auto Play"] = "Авто-игра",
		["Auto Play Delay"] = "Задержка авто-игры",
		["Auto Play State"] = "Состояние авто-игры",
		["Auto Play is disabled."] = "Авто-игра выключена.",
		["Auto Playback Every Match"] = "Авто-воспроизведение каждый матч",
		["Auto Return For Rewards"] = "Авто-возврат за наградами",
		["Auto Sell"] = "Авто-продажа",
		["Auto Sell All Farm On Wave"] = "Продать весь фарм на волне",
		["Auto Sell Unit In Inventory"] = "Авто-продажа юнита в инвентаре",
		["Auto Skip Waves"] = "Авто-пропуск волн",
		["Auto Speed Scale"] = "Авто-скорость",
		["Auto Summon"] = "Авто-призыв",
		["Auto Trader"] = "Авто-трейдер",
		["Auto Upgrade"] = "Авто-улучшение",
		["Auto Vote Difficulty"] = "Авто-голос за сложность",
		["Auto return off | matches played: 0"] = "Авто-возврат выкл | матчей сыграно: 0",
		["Automatically place towers. Waits for macro completion when Auto Playback is enabled."] = "Автоматически ставит башни. Ждёт завершения макроса, если включено авто-воспроизведение.",
		["Automatically reload the hub after teleporting."] = "Автоматически перезапускает хаб после телепорта.",
		["Automatically upgrade towers. Waits for macro completion when Auto Playback is enabled."] = "Автоматически улучшает башни. Ждёт завершения макроса, если включено авто-воспроизведение.",
		["Automation"] = "Автоматизация",
		["Black Screen"] = "Чёрный экран",
		["Black overlay with a visible Disable button. Turns off 3D rendering when supported."] = "Чёрный оверлей с кнопкой отключения. Отключает 3D-рендер, если поддерживается.",
		["Block Unpriced Units"] = "Блок юнитов без цены",
		["Buy "] = "Купить ",
		["Buy Amount"] = "Сколько купить",
		["Camera TD Match Report"] = "Отчёт о матче Camera TD",
		["Choose your language"] = "Выбери язык",
		["Claim Event Pass tiers the moment the game unlocks them."] = "Забирает награды ивент-пасса сразу, как игра их открывает.",
		["Claim Ready Missions Now"] = "Забрать готовые миссии",
		["Claim Ready Tiers Now"] = "Забрать готовые награды",
		["Claim completed event missions the moment they finish."] = "Забирает выполненные миссии сразу по готовности.",
		["Crate"] = "Ящик",
		["Crate Delay"] = "Задержка ящика",
		["Create Macro"] = "Создать макрос",
		["Create New Macro"] = "Новый макрос",
		["Cross-check the trade window against the server state before every action. Refuses when they disagree."] = "Сверяет окно трейда с состоянием сервера перед каждым действием. Отказывается, если они расходятся.",
		["Decline When Worse"] = "Отклонять при ухудшении",
		["Delete Selected Macro"] = "Удалить выбранный макрос",
		["Difficulty"] = "Сложность",
		["Discord Webhook"] = "Discord вебхук",
		["Display"] = "Отображение",
		["Enable Webhook"] = "Включить вебхук",
		["Enable additional tower placement locations where supported by the game."] = "Включает дополнительные места для башен, если игра поддерживает.",
		["English"] = "English",
		["Enter Any Names You Want"] = "Введи любые имена",
		["Event"] = "Ивент",
		["Event Claims"] = "Награды ивента",
		["Event Crate"] = "Ящик ивента",
		["Event Crate & Missions"] = "Ивент: ящики и миссии",
		["Event Pass & Missions"] = "Ивент-пасс и миссии",
		["Event State"] = "Состояние ивента",
		["Event pass tiers and Turkey missions moved to the Event tab."] = "Награды ивент-пасса и турецкие миссии перенесены на вкладку Event.",
		["FPS Boost"] = "Буст FPS",
		["Flat Value you must be up by. 0 = only refuse trades that lose you Value."] = "Сколько Value должно быть в плюсе. 0 = отклонять только убыточные.",
		["Flat gem amount you must be up by. Only used by the Gems and Value + Gems modes."] = "Сколько гемов должно быть в плюсе. Только для режимов Gems и Value + Gems.",
		["Go back to the lobby every N matches so rewards can be collected."] = "Возвращаться в лобби каждые N матчей, чтобы забрать награды.",
		["Hide Name"] = "Скрыть имя",
		["Hide User"] = "Скрыть юзера",
		["Hide game notifications, including waves, speed, skip and farm donations."] = "Скрывает уведомления игры: волны, скорость, скип, донаты фарма.",
		["Hide your name in character tags, tower details, and the player list."] = "Скрывает твоё имя в тегах, деталях башен и списке игроков.",
		["Hunter"] = "Охотник",
		["If the offer drops below Min Profit after you already pressed Accept, un-ready it."] = "Если оффер просел ниже минимума после Accept, снимает готовность.",
		["Import Macro"] = "Импорт макроса",
		["Imported Macro"] = "Импортированный макрос",
		["Info"] = "Инфо",
		["Inventory Sell State"] = "Состояние продажи",
		["Language"] = "Язык",
		["Language saved. Restarting the hub..."] = "Язык сохранён. Перезапуск хаба...",
		["Language: English"] = "Язык: English",
		["Live (press buttons)"] = "Вживую (жать кнопки)",
		["Live match"] = "Идёт матч",
		["Lobby"] = "Лобби",
		["Lobby Join Cooldown"] = "Пауза перед входом в лобби",
		["Lookup"] = "Поиск",
		["Macro Link"] = "Ссылка на макрос",
		["Macro Name"] = "Имя макроса",
		["Macro State"] = "Состояние макроса",
		["Macro name"] = "Имя макроса",
		["Macros"] = "Макросы",
		["Map"] = "Карта",
		["Market Values"] = "Рыночные цены",
		["Match"] = "Матч",
		["Match End"] = "Конец матча",
		["Matches"] = "Матчи",
		["Matches Before Return"] = "Матчей до возврата",
		["Method"] = "Способ",
		["Min Profit %"] = "Мин. прибыль %",
		["Min Profit Gems"] = "Мин. прибыль гемов",
		["Min Profit Value"] = "Мин. прибыль Value",
		["Minimum number of players required to start the match."] = "Минимум игроков для старта матча.",
		["Misc"] = "Разное",
		["Modifier"] = "Модификатор",
		["Move Around"] = "Двигаться",
		["Moved to the Event tab: crate buy/open, event missions, event pass tiers."] = "Перенесено на вкладку Event: покупка и открытие ящиков, миссии, награды ивент-пасса.",
		["Movement used to reach the elevator."] = "Способ дойти до лифта.",
		["No macro actions loaded."] = "Действия макроса не загружены.",
		["None"] = "Нет",
		["Normal keeps units and HP. Full hides combat visuals."] = "Normal оставляет юнитов и HP. Full скрывает боевые эффекты.",
		["Notify On Match End"] = "Уведомлять о конце матча",
		["Notify On Summon"] = "Уведомлять о призыве",
		["Off = only decide and log. On = really press Accept and then Confirm."] = "Выкл = только решает и пишет в лог. Вкл = реально жмёт Accept и Confirm.",
		["On = sends trade requests to everyone in the server non-stop whenever it is not already in a trade, offers your units, and accepts only at or above Min Profit."] = "Вкл = без остановки шлёт запросы трейда всем в сервере, когда не в трейде, выставляет твоих юнитов и принимает только при прибыли не ниже минимума.",
		["Open Amount"] = "Сколько открыть",
		["Open Crate"] = "Открыть ящик",
		["Open a trade or your inventory to see prices."] = "Открой трейд или инвентарь, чтобы увидеть цены.",
		["Open owned crates. Needs inventory space."] = "Открывает свои ящики. Нужно место в инвентаре.",
		["Panel with the total Value and Gem of both trade sides."] = "Панель с суммой Value и Gem обеих сторон трейда.",
		["Paste a direct macro file link"] = "Вставь прямую ссылку на файл макроса",
		["Pause on listed waves until Intermission. Separate waves with commas."] = "Пауза на указанных волнах до перерыва. Волны через запятую.",
		["Percent of what you give. +20 means you must receive 20% more Value than you hand over."] = "Процент от того, что ты отдаёшь. +20 значит получить на 20% больше Value, чем отдаёшь.",
		["Performance"] = "Производительность",
		["Ping this user for Godly summons."] = "Пингует этого юзера при Godly-призыве.",
		["PlaceAnywhere (ONLY ON PATH NOT STACK)"] = "PlaceAnywhere (ТОЛЬКО НА ПУТИ, НЕ В СТОПКУ)",
		["Placement Range"] = "Радиус расстановки",
		["Free Placement"] = "Свободная расстановка",
		["Unlock Placement"] = "Снять запреты расстановки",
		["Removes the game's own spot checks: on the path, on the edge, or straight into another troop. The server still decides."] = "Убирает проверки игры: на путь, на край площадки, вплотную в другую башню. Последнее слово всё равно за сервером.",
		["Ignore Tower Limits"] = "Игнорировать лимиты башен",
		["Drops the 15 tower cap and every per-troop placement limit on the client."] = "Снимает общий лимит 15 башен и лимит на каждый юнит на клиенте.",
		["Allow Overlap"] = "Разрешить наложение",
		["Dense Pack also tries spots that overlap a standing troop. The server rejects most of them."] = "Плотная упаковка пробует и места внахлёст. Сервер большинство таких отклоняет.",
		["Placement Troop"] = "Юнит для расстановки",
		["Which equipped troop the two buttons below place."] = "Кого ставят две кнопки ниже.",
		["Pack Count"] = "Сколько ставить",
		["How many troops Dense Pack tries to fit around the cursor."] = "Сколько юнитов пытаться вписать вокруг курсора.",
		["Place Troop At Cursor"] = "Поставить юнита под курсор",
		["Dense Pack Around Cursor"] = "Плотно упаковать вокруг курсора",
		["Placement State"] = "Состояние расстановки",
		["Point at the map and use the buttons above."] = "Наведи курсор на карту и жми кнопки выше.",
		["No troop equipped"] = "Нет надетого юнита",
		["Play"] = "Игра",
		["Playback Mode"] = "Режим воспроизведения",
		["Players"] = "Игроки",
		["Position along the path: 0% at the entrance, 100% at the base."] = "Позиция по пути: 0% у входа, 100% у базы.",
		["Pre-match Vote"] = "Голосование до матча",
		["Price Badges"] = "Плашки цен",
		["Price List"] = "Прайс-лист",
		["Privacy"] = "Приватность",
		["Ready to record or play back a macro."] = "Готов записывать или воспроизводить макрос.",
		["Record"] = "Запись",
		["Recorded actions: 0"] = "Записано действий: 0",
		["Red body, face only. Local view."] = "Красное тело, только лицо. Локальный вид.",
		["Reduce visual effects to improve performance."] = "Уменьшает эффекты для производительности.",
		["Refresh Crate List"] = "Обновить список ящиков",
		["Refresh Event Snapshot"] = "Обновить данные ивента",
		["Refresh Price List"] = "Обновить прайс-лист",
		["Refuse trades that contain units missing from the price list entirely (badge shows ?)."] = "Отклонять трейды, где есть юниты, которых нет в прайсе (плашка ?).",
		["Remove Visual"] = "Убрать эффекты",
		["Remove Visual Method"] = "Способ удаления эффектов",
		["Requests go out non-stop while Auto Trader is on. Shows what it is doing right now."] = "Запросы идут без остановки, пока включён Авто-трейдер. Показывает, что он делает сейчас.",
		["Require"] = "Требовать",
		["Saves your choice. Re-execute the hub so every label is rebuilt in that language."] = "Сохраняет выбор. Перезапусти хаб, чтобы все подписи собрались на этом языке.",
		["Rescan Cards Now"] = "Пересканировать карточки",
		["RightShift toggles the menu"] = "RightShift открывает меню",
		["Russian"] = "Русский",
		["Select Inventory Unit"] = "Выбери юнита",
		["Select Macro"] = "Выбрать макрос",
		["Select a unit, then choose an action. Equipped/locked copies are skipped."] = "Выбери юнита и действие. Надетые и заблокированные пропускаются.",
		["Selected Unit"] = "Выбранный юнит",
		["Sell At Wave"] = "Продавать на волне",
		["Sell Delay"] = "Задержка продажи",
		["Send Test Webhook"] = "Тестовый вебхук",
		["Show Placement Range"] = "Показывать радиус",
		["Show Value / Gem / Demand on unit cards in inventories and trades."] = "Показывает Value / Gem / Demand на карточках в инвентаре и трейде.",
		["Speed Scale"] = "Скорость игры",
		["State: Idle"] = "Состояние: простой",
		["Stop Auto Skip At"] = "Пауза авто-пропуска на волнах",
		["Strict Verify"] = "Строгая сверка",
		["Summon Delay"] = "Задержка призыва",
		["Time: recorded timeline. Hybrid: wave + recorded timing. Money: current funds. All wait for server confirmation."] = "Time: записанный таймлайн. Hybrid: волна + записанное время. Money: текущие деньги. Всё ждёт подтверждения сервера.",
		["Tracked Missions"] = "Отслеживаемые миссии",
		["Trade Calculator"] = "Калькулятор трейда",
		["Turkey Event"] = "Турецкий ивент",
		["Turn Off Game Notification"] = "Отключить уведомления игры",
		["Ukrainian"] = "Українська",
		["Values"] = "Цены",
		["Waiting for event data"] = "Ждём данные ивента",
		["Waiting for match data."] = "Ждём данные матча.",
		["Waiting for the game to push mission data."] = "Ждём, пока игра пришлёт данные миссий.",
		["Waiting for the value list..."] = "Ждём прайс-лист...",
		["Wave"] = "Волна",
		["Webhook"] = "Вебхук",
		["Webhook URL"] = "URL вебхука",
		["Which number has to reach the minimum. Gems have no rate on the site, so they are never converted."] = "Какое число должно дойти до минимума. Курса гемов на сайте нет, поэтому они никогда не переводятся.",
		["Your Discord user ID"] = "Твой Discord User ID",
	},
	uk = {
		["After Match"] = "Після матчу",
		["Amount"] = "Кількість",
		["Anti-AFK"] = "Анти-АФК",
		["Auto Buy Turkey Crate"] = "Авто-купівля турецького ящика",
		["Auto Claim"] = "Авто-отримання",
		["Auto Claim Daily Quests"] = "Авто-отримання дейліків",
		["Claim Ready Quests Now"] = "Забрати готові завдання",
		["Claims finished Daily and Weekly quests and the bonus for completing a whole set."] = "Забирає виконані дейліки та тижневі, а також бонус за весь набір.",
		["Auto Claim Event Tiers"] = "Авто-отримання нагород івенту",
		["Auto Claim Turkey Missions"] = "Авто-отримання турецьких місій",
		["Auto Execute"] = "Авто-запуск",
		["Auto Join & Start"] = "Авто-вхід і старт",
		["Leave Dead Match"] = "Вихід із мертвої катки",
		["Leaves to the lobby when a match stays on wave 0 with no units and a full base."] = "Виходить у лобі, якщо катка висить на 0 хвилі без юнітів і з цілою базою.",
		["Dead Match Timeout"] = "Таймаут мертвої катки",
		["How long wave 0 has to last before the hub gives up on the match."] = "Скільки секунд тримається 0 хвиля, перш ніж хаб покине катку.",
		["Auto Open Crate"] = "Авто-відкриття ящиків",
		["Auto Place"] = "Авто-розстановка",
		["Auto Play"] = "Авто-гра",
		["Auto Play Delay"] = "Затримка авто-гри",
		["Auto Play State"] = "Стан авто-гри",
		["Auto Play is disabled."] = "Авто-гра вимкнена.",
		["Auto Playback Every Match"] = "Авто-відтворення кожен матч",
		["Auto Return For Rewards"] = "Авто-повернення за нагородами",
		["Auto Sell"] = "Авто-продаж",
		["Auto Sell All Farm On Wave"] = "Продати весь фарм на хвилі",
		["Auto Sell Unit In Inventory"] = "Авто-продаж юніта в інвентарі",
		["Auto Skip Waves"] = "Авто-пропуск хвиль",
		["Auto Speed Scale"] = "Авто-швидкість",
		["Auto Summon"] = "Авто-виклик",
		["Auto Trader"] = "Авто-трейдер",
		["Auto Upgrade"] = "Авто-покращення",
		["Auto Vote Difficulty"] = "Авто-голос за складність",
		["Auto return off | matches played: 0"] = "Авто-повернення вимк | матчів зіграно: 0",
		["Automatically place towers. Waits for macro completion when Auto Playback is enabled."] = "Автоматично ставить вежі. Чекає завершення макросу, якщо увімкнено авто-відтворення.",
		["Automatically reload the hub after teleporting."] = "Автоматично перезапускає хаб після телепорту.",
		["Automatically upgrade towers. Waits for macro completion when Auto Playback is enabled."] = "Автоматично покращує вежі. Чекає завершення макросу, якщо увімкнено авто-відтворення.",
		["Automation"] = "Автоматизація",
		["Black Screen"] = "Чорний екран",
		["Black overlay with a visible Disable button. Turns off 3D rendering when supported."] = "Чорний оверлей з кнопкою вимкнення. Вимикає 3D-рендер, якщо підтримується.",
		["Block Unpriced Units"] = "Блок юнітів без ціни",
		["Buy "] = "Купити ",
		["Buy Amount"] = "Скільки купити",
		["Camera TD Match Report"] = "Звіт про матч Camera TD",
		["Choose your language"] = "Обери мову",
		["Claim Event Pass tiers the moment the game unlocks them."] = "Забирає нагороди івент-пасу одразу, як гра їх відкриває.",
		["Claim Ready Missions Now"] = "Забрати готові місії",
		["Claim Ready Tiers Now"] = "Забрати готові нагороди",
		["Claim completed event missions the moment they finish."] = "Забирає виконані місії одразу по готовності.",
		["Crate"] = "Ящик",
		["Crate Delay"] = "Затримка ящика",
		["Create Macro"] = "Створити макрос",
		["Create New Macro"] = "Новий макрос",
		["Cross-check the trade window against the server state before every action. Refuses when they disagree."] = "Звіряє вікно трейду зі станом сервера перед кожною дією. Відмовляється, якщо вони розходяться.",
		["Decline When Worse"] = "Відхиляти при погіршенні",
		["Delete Selected Macro"] = "Видалити обраний макрос",
		["Difficulty"] = "Складність",
		["Discord Webhook"] = "Discord вебхук",
		["Display"] = "Відображення",
		["Enable Webhook"] = "Увімкнути вебхук",
		["Enable additional tower placement locations where supported by the game."] = "Вмикає додаткові місця для веж, якщо гра підтримує.",
		["English"] = "English",
		["Enter Any Names You Want"] = "Введи будь-які імена",
		["Event"] = "Івент",
		["Event Claims"] = "Нагороди івенту",
		["Event Crate"] = "Ящик івенту",
		["Event Crate & Missions"] = "Івент: ящики та місії",
		["Event Pass & Missions"] = "Івент-пас і місії",
		["Event State"] = "Стан івенту",
		["Event pass tiers and Turkey missions moved to the Event tab."] = "Нагороди івент-пасу та турецькі місії перенесено на вкладку Event.",
		["FPS Boost"] = "Буст FPS",
		["Flat Value you must be up by. 0 = only refuse trades that lose you Value."] = "Скільки Value має бути в плюсі. 0 = відхиляти лише збиткові.",
		["Flat gem amount you must be up by. Only used by the Gems and Value + Gems modes."] = "Скільки гемів має бути в плюсі. Лише для режимів Gems і Value + Gems.",
		["Go back to the lobby every N matches so rewards can be collected."] = "Повертатися в лобі кожні N матчів, щоб забрати нагороди.",
		["Hide Name"] = "Сховати ім'я",
		["Hide User"] = "Сховати юзера",
		["Hide game notifications, including waves, speed, skip and farm donations."] = "Ховає сповіщення гри: хвилі, швидкість, скіп, донати фарму.",
		["Hide your name in character tags, tower details, and the player list."] = "Ховає твоє ім'я в тегах, деталях веж і списку гравців.",
		["Hunter"] = "Мисливець",
		["If the offer drops below Min Profit after you already pressed Accept, un-ready it."] = "Якщо оффер просів нижче мінімуму після Accept, знімає готовність.",
		["Import Macro"] = "Імпорт макросу",
		["Imported Macro"] = "Імпортований макрос",
		["Info"] = "Інфо",
		["Inventory Sell State"] = "Стан продажу",
		["Language"] = "Мова",
		["Language saved. Restarting the hub..."] = "Мову збережено. Перезапуск хабу...",
		["Language: English"] = "Мова: English",
		["Live (press buttons)"] = "Наживо (тиснути кнопки)",
		["Live match"] = "Триває матч",
		["Lobby"] = "Лобі",
		["Lobby Join Cooldown"] = "Пауза перед входом у лобі",
		["Lookup"] = "Пошук",
		["Macro Link"] = "Посилання на макрос",
		["Macro Name"] = "Ім'я макросу",
		["Macro State"] = "Стан макросу",
		["Macro name"] = "Ім'я макросу",
		["Macros"] = "Макроси",
		["Map"] = "Мапа",
		["Market Values"] = "Ринкові ціни",
		["Match"] = "Матч",
		["Match End"] = "Кінець матчу",
		["Matches"] = "Матчі",
		["Matches Before Return"] = "Матчів до повернення",
		["Method"] = "Спосіб",
		["Min Profit %"] = "Мін. прибуток %",
		["Min Profit Gems"] = "Мін. прибуток гемів",
		["Min Profit Value"] = "Мін. прибуток Value",
		["Minimum number of players required to start the match."] = "Мінімум гравців для старту матчу.",
		["Misc"] = "Різне",
		["Modifier"] = "Модифікатор",
		["Move Around"] = "Рухатися",
		["Moved to the Event tab: crate buy/open, event missions, event pass tiers."] = "Перенесено на вкладку Event: купівля та відкриття ящиків, місії, нагороди івент-пасу.",
		["Movement used to reach the elevator."] = "Спосіб дійти до ліфта.",
		["No macro actions loaded."] = "Дії макросу не завантажено.",
		["None"] = "Немає",
		["Normal keeps units and HP. Full hides combat visuals."] = "Normal залишає юнітів і HP. Full ховає бойові ефекти.",
		["Notify On Match End"] = "Сповіщати про кінець матчу",
		["Notify On Summon"] = "Сповіщати про виклик",
		["Off = only decide and log. On = really press Accept and then Confirm."] = "Вимк = лише вирішує та пише в лог. Увімк = реально тисне Accept і Confirm.",
		["On = sends trade requests to everyone in the server non-stop whenever it is not already in a trade, offers your units, and accepts only at or above Min Profit."] = "Увімк = без зупинки надсилає запити трейду всім у сервері, коли не в трейді, виставляє твоїх юнітів і приймає лише за прибутку не нижче мінімуму.",
		["Open Amount"] = "Скільки відкрити",
		["Open Crate"] = "Відкрити ящик",
		["Open a trade or your inventory to see prices."] = "Відкрий трейд або інвентар, щоб побачити ціни.",
		["Open owned crates. Needs inventory space."] = "Відкриває власні ящики. Потрібне місце в інвентарі.",
		["Panel with the total Value and Gem of both trade sides."] = "Панель із сумою Value та Gem обох сторін трейду.",
		["Paste a direct macro file link"] = "Встав пряме посилання на файл макросу",
		["Pause on listed waves until Intermission. Separate waves with commas."] = "Пауза на вказаних хвилях до перерви. Хвилі через кому.",
		["Percent of what you give. +20 means you must receive 20% more Value than you hand over."] = "Відсоток від того, що ти віддаєш. +20 означає отримати на 20% більше Value, ніж віддаєш.",
		["Performance"] = "Продуктивність",
		["Ping this user for Godly summons."] = "Пінгує цього юзера при Godly-виклику.",
		["PlaceAnywhere (ONLY ON PATH NOT STACK)"] = "PlaceAnywhere (ТІЛЬКИ НА ШЛЯХУ, НЕ В СТОС)",
		["Placement Range"] = "Радіус розстановки",
		["Free Placement"] = "Вільна розстановка",
		["Unlock Placement"] = "Зняти заборони розстановки",
		["Removes the game's own spot checks: on the path, on the edge, or straight into another troop. The server still decides."] = "Прибирає перевірки гри: на шлях, на край майданчика, впритул у іншу вежу. Останнє слово все одно за сервером.",
		["Ignore Tower Limits"] = "Ігнорувати ліміти веж",
		["Drops the 15 tower cap and every per-troop placement limit on the client."] = "Знімає загальний ліміт 15 веж і ліміт на кожен юніт на клієнті.",
		["Allow Overlap"] = "Дозволити накладання",
		["Dense Pack also tries spots that overlap a standing troop. The server rejects most of them."] = "Щільна упаковка пробує й місця внакладку. Сервер більшість таких відхиляє.",
		["Placement Troop"] = "Юніт для розстановки",
		["Which equipped troop the two buttons below place."] = "Кого ставлять дві кнопки нижче.",
		["Pack Count"] = "Скільки ставити",
		["How many troops Dense Pack tries to fit around the cursor."] = "Скільки юнітів намагатися вписати навколо курсора.",
		["Place Troop At Cursor"] = "Поставити юніта під курсор",
		["Dense Pack Around Cursor"] = "Щільно упакувати навколо курсора",
		["Placement State"] = "Стан розстановки",
		["Point at the map and use the buttons above."] = "Наведи курсор на карту і тисни кнопки вище.",
		["No troop equipped"] = "Немає вдягненого юніта",
		["Play"] = "Гра",
		["Playback Mode"] = "Режим відтворення",
		["Players"] = "Гравці",
		["Position along the path: 0% at the entrance, 100% at the base."] = "Позиція по шляху: 0% біля входу, 100% біля бази.",
		["Pre-match Vote"] = "Голосування до матчу",
		["Price Badges"] = "Плашки цін",
		["Price List"] = "Прайс-лист",
		["Privacy"] = "Приватність",
		["Ready to record or play back a macro."] = "Готовий записувати або відтворювати макрос.",
		["Record"] = "Запис",
		["Recorded actions: 0"] = "Записано дій: 0",
		["Red body, face only. Local view."] = "Червоне тіло, лише обличчя. Локальний вид.",
		["Reduce visual effects to improve performance."] = "Зменшує ефекти для продуктивності.",
		["Refresh Crate List"] = "Оновити список ящиків",
		["Refresh Event Snapshot"] = "Оновити дані івенту",
		["Refresh Price List"] = "Оновити прайс-лист",
		["Refuse trades that contain units missing from the price list entirely (badge shows ?)."] = "Відхиляти трейди, де є юніти, яких немає в прайсі (плашка ?).",
		["Remove Visual"] = "Прибрати ефекти",
		["Remove Visual Method"] = "Спосіб видалення ефектів",
		["Requests go out non-stop while Auto Trader is on. Shows what it is doing right now."] = "Запити йдуть без зупинки, поки увімкнено Авто-трейдер. Показує, що він робить зараз.",
		["Require"] = "Вимагати",
		["Saves your choice. Re-execute the hub so every label is rebuilt in that language."] = "Зберігає вибір. Перезапусти хаб, щоб усі підписи зібралися цією мовою.",
		["Rescan Cards Now"] = "Пересканувати картки",
		["RightShift toggles the menu"] = "RightShift відкриває меню",
		["Russian"] = "Русский",
		["Select Inventory Unit"] = "Обери юніта",
		["Select Macro"] = "Обрати макрос",
		["Select a unit, then choose an action. Equipped/locked copies are skipped."] = "Обери юніта та дію. Одягнені й заблоковані пропускаються.",
		["Selected Unit"] = "Обраний юніт",
		["Sell At Wave"] = "Продавати на хвилі",
		["Sell Delay"] = "Затримка продажу",
		["Send Test Webhook"] = "Тестовий вебхук",
		["Show Placement Range"] = "Показувати радіус",
		["Show Value / Gem / Demand on unit cards in inventories and trades."] = "Показує Value / Gem / Demand на картках в інвентарі та трейді.",
		["Speed Scale"] = "Швидкість гри",
		["State: Idle"] = "Стан: простій",
		["Stop Auto Skip At"] = "Пауза авто-пропуску на хвилях",
		["Strict Verify"] = "Сувора звірка",
		["Summon Delay"] = "Затримка виклику",
		["Time: recorded timeline. Hybrid: wave + recorded timing. Money: current funds. All wait for server confirmation."] = "Time: записаний таймлайн. Hybrid: хвиля + записаний час. Money: поточні гроші. Усе чекає підтвердження сервера.",
		["Tracked Missions"] = "Відстежувані місії",
		["Trade Calculator"] = "Калькулятор трейду",
		["Turkey Event"] = "Турецький івент",
		["Turn Off Game Notification"] = "Вимкнути сповіщення гри",
		["Ukrainian"] = "Українська",
		["Values"] = "Ціни",
		["Waiting for event data"] = "Чекаємо дані івенту",
		["Waiting for match data."] = "Чекаємо дані матчу.",
		["Waiting for the game to push mission data."] = "Чекаємо, доки гра надішле дані місій.",
		["Waiting for the value list..."] = "Чекаємо прайс-лист...",
		["Wave"] = "Хвиля",
		["Webhook"] = "Вебхук",
		["Webhook URL"] = "URL вебхука",
		["Which number has to reach the minimum. Gems have no rate on the site, so they are never converted."] = "Яке число має дійти до мінімуму. Курсу гемів на сайті немає, тому вони ніколи не перераховуються.",
		["Your Discord user ID"] = "Твій Discord User ID",
	},
}
Hub.RawURL = "https://raw.githubusercontent.com/BlackSoougy/cameraman-td-hub/main/CTD_Hub.luau"
Hub.LangNames = { en = "English", ru = "Русский", uk = "Українська" }
Hub.LangOrder = { "en", "ru", "uk" }
do
	local saved = tostring(Settings.Lang or "")
	if saved ~= "en" and saved ~= "ru" and saved ~= "uk" then
		saved = "en"
	end
	Hub.Lang = saved
end
local function L(s)
	if type(s) ~= "string" then
		return s
	end
	local d = I18N[Hub.Lang]
	if not d then
		return s
	end
	return d[s] or s
end
Hub.L = L

-- Перезапуск хаба: единственный надёжный способ перерисовать все подписи,
-- потому что окно строится один раз и строки в него уже впечатаны.
-- Источник берём ТОЛЬКО с диска (тот же Hub.lua, что нужен Auto Execute):
-- HttpGet здесь блокирующий и один раз уже подвесил клиент, поэтому сеть
-- в этом пути не участвует.
function Hub.ReloadHub()
	local path = Hub.Folder .. "/Hub.lua"
	local src
	if type(isfile) == "function" then
		local has, exists = pcall(isfile, path)
		if has and exists then
			local ok, raw = pcall(readfile, path)
			if ok and type(raw) == "string" then
				src = raw
			end
		end
	end
	local chunk = src and #src > 2000 and loadstring(src) or nil
	if not chunk then
		Hub.SetStatus("Macro", "Language saved. Re-execute the hub to apply.")
		return false
	end
	task.delay(0.4, function()
		pcall(function()
			if Hub.Destroy then
				Hub.Destroy()
			end
		end)
		local env = type(getgenv) == "function" and getgenv() or _G
		env.__CameraTDBoot = nil
		env.CameraTDHub = nil
		task.wait(0.2)
		local ran, err = pcall(chunk)
		if not ran then
			warn("[Camera TD Hub] reload failed: " .. tostring(err))
		end
	end)
	return true
end

function Hub.SetLanguage(code)
	if code ~= "en" and code ~= "ru" and code ~= "uk" then
		return
	end
	if code == Hub.Lang and Settings.Lang == code then
		return
	end
	Settings.Lang = code
	Hub.Lang = code
	if Hub.FS then
		pcall(Hub.Write, Hub.SettingsFile, Settings)
	end
	Hub.ReloadHub()
end

-- выбор языка на старте. Блокирует сборку окна, пока язык не выбран:
-- иначе подписи успеют впечататься по-английски.
function Hub.ChooseLanguage()
	local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not pg then
		return "en"
	end
	local gui = Instance.new("ScreenGui")
	gui.Name = "CameraTDLanguage"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 2000
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = pg

	local dim = Instance.new("Frame")
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	dim.BackgroundTransparency = 0.35
	dim.BorderSizePixel = 0
	dim.Parent = gui

	local card = Instance.new("Frame")
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	card.Size = UDim2.fromOffset(392, 196)
	card.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
	card.BorderSizePixel = 0
	card.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = card
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(46, 50, 60)
	stroke.Thickness = 1
	stroke.Parent = card

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 26)
	title.Position = UDim2.fromOffset(0, 30)
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBold
	title.TextSize = 17
	title.TextColor3 = Color3.fromRGB(236, 238, 244)
	title.Text = "Choose your language"
	title.Parent = card

	local sub = Instance.new("TextLabel")
	sub.Size = UDim2.new(1, 0, 0, 18)
	sub.Position = UDim2.fromOffset(0, 58)
	sub.BackgroundTransparency = 1
	sub.Font = Enum.Font.Gotham
	sub.TextSize = 12
	sub.TextColor3 = Color3.fromRGB(140, 146, 160)
	sub.Text = "Выбери язык  ·  Обери мову"
	sub.Parent = card

	local picked
	local row = Instance.new("Frame")
	row.AnchorPoint = Vector2.new(0.5, 0)
	row.Position = UDim2.new(0.5, 0, 0, 100)
	row.Size = UDim2.fromOffset(336, 44)
	row.BackgroundTransparency = 1
	row.Parent = card
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 8)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = row

	local order = { "en", "ru", "uk" }
	for i, code in ipairs(order) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.fromOffset(106, 44)
		btn.LayoutOrder = i
		btn.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = true
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 14
		btn.TextColor3 = Color3.fromRGB(236, 238, 244)
		btn.Text = Hub.LangNames[code]
		btn.Parent = row
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 8)
		c.Parent = btn
		local s = Instance.new("UIStroke")
		s.Color = Color3.fromRGB(52, 56, 66)
		s.Thickness = 1
		s.Parent = btn
		btn.MouseEnter:Connect(function()
			btn.BackgroundColor3 = Color3.fromRGB(44, 48, 58)
		end)
		btn.MouseLeave:Connect(function()
			btn.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
		end)
		btn.MouseButton1Click:Connect(function()
			picked = code
		end)
	end

	local hint = Instance.new("TextLabel")
	hint.Position = UDim2.fromOffset(0, 156)
	hint.Size = UDim2.new(1, 0, 0, 16)
	hint.BackgroundTransparency = 1
	hint.Font = Enum.Font.Gotham
	hint.TextSize = 11
	hint.TextColor3 = Color3.fromRGB(104, 110, 124)
	hint.Text = "Camera TD Hub"
	hint.Parent = card

	local t0 = os.clock()
	while not picked and os.clock() - t0 < 20 and gui.Parent do
		task.wait(0.1)
	end
	gui:Destroy()
	return picked or "en"
end

do
	local saved = tostring(Settings.Lang or "")
	if saved ~= "en" and saved ~= "ru" and saved ~= "uk" then
		Settings.Lang = Hub.ChooseLanguage()
		Hub.Lang = Settings.Lang
		if Hub.FS then
			pcall(Hub.Write, Hub.SettingsFile, Settings)
		end
	end
end

Hub.BlackScreenPersistence = {
	Get = function()
		return Settings.BlackScreen == true
	end,
	Set = function(I11ll1IIl)
		Settings.BlackScreen = I11ll1IIl == true
		Hub.SaveSettings()
	end,
}
function Hub.Remote(_1I1lll1Il1, _qeepnnbhzb)
	return Hub.Path(
		TweenService,
		"ModuleLoader/Shared/Network/" .. (_qeepnnbhzb or "RemoteEvent") .. "/" .. _1I1lll1Il1
	)
end
function Hub.Fire(_0xee132151, _0xf5ec5ef)
	local _efkwnrk_uywnj = Hub.Remote(_0xee132151)
	if not _efkwnrk_uywnj or not _efkwnrk_uywnj:IsA("RemoteEvent") then
		return false, "Missing remote " .. _0xee132151
	end
	return pcall(function()
		if _0xf5ec5ef == nil then
			_efkwnrk_uywnj:FireServer()
		else
			_efkwnrk_uywnj:FireServer(_0xf5ec5ef)
		end
	end)
end
function Hub.Invoke(_vvdcajpulavh, ...)
	local _0x5a954 = Hub.Remote(_vvdcajpulavh, "RemoteFunction")
	if not _0x5a954 or not _0x5a954:IsA("RemoteFunction") then
		return false, "Missing remote " .. _vvdcajpulavh
	end
	-- pcall(obj.InvokeServer, obj, ...) в этом исполнителе падает с
	-- "C stack overflow": метод передаётся отдельно от self. Внутри замыкания
	-- с обычным двоеточием вызов проходит — так же зовёт и сама игра.
	local _0xargs = table.pack(...)
	return pcall(function()
		return _0x5a954:InvokeServer(table.unpack(_0xargs, 1, _0xargs.n))
	end)
end
Hub.Speed = { Value = 1, Clock = 0, At = os.clock(), Revision = 0 }
do
	local lIII11I11lI1 = Environment.__CameraTDConfirmedSpeed
	if lIII11I11lI1 and lIII11I11lI1.Server == tostring(game.PlaceId) .. "/" .. tostring(game.JobId) then
		Hub.Speed.Value = lIII11I11lI1.Value
	end
end
function Hub.GameClock()
	local _kjsvkshxtamiy = Hub.Speed
	local _0xa363bd = os.clock()
	_kjsvkshxtamiy.Clock = _kjsvkshxtamiy.Clock + math.max(0, _0xa363bd - _kjsvkshxtamiy.At) * _kjsvkshxtamiy.Value
	_kjsvkshxtamiy.At = _0xa363bd
	return _kjsvkshxtamiy.Clock
end
function Hub.ConfirmSpeed(_1IllI1l)
	_1IllI1l = tonumber(_1IllI1l)
	if not table.find({ 1, 1.5, 2 }, _1IllI1l) then
		return false
	end
	Hub.GameClock()
	Hub.Speed.Value = _1IllI1l
	Environment.__CameraTDConfirmedSpeed =
		{ Server = tostring(game.PlaceId) .. "/" .. tostring(game.JobId), Value = _1IllI1l }
	Hub.Speed.Revision = Hub.Speed.Revision + 1
	return true
end
function Hub.RecordTime(_0xbf5cc)
	if _0xbf5cc.Profile and _0xbf5cc.Profile.TimeOrigin == "Wave1" then
		local _0x6d37 = Hub.WaveStartTimes and Hub.WaveStartTimes[1]
		return _0x6d37 and math.max(0, Hub.GameClock() - _0x6d37) or 0
	end
	if _0xbf5cc.GameAt then
		return Hub.GameClock() - _0xbf5cc.GameAt
	end
	return os.clock() - _0xbf5cc.At
end
function Hub.SpeedNotice(_1Il1l1l1I11I)
	local _0xff50983a = Hub.PendingMacroPlacement
	if type(_1Il1l1l1I11I) == "string" and _0xff50983a and Hub.Playing then
		_0xff50983a.Notices = _0xff50983a.Notices or {}
		_0xff50983a.Notices[#_0xff50983a.Notices + 1] = _1Il1l1l1I11I
		if #_0xff50983a.Notices > 12 then
			table.remove(_0xff50983a.Notices, 1)
		end
		local Il1I1I11llI1II = _1Il1l1l1I11I:lower()
		for _liuuxri_gnhuf, _0x7d796e3 in ipairs({
			"cannot",
			"can't",
			"not enough",
			"too close",
			"limit",
			"invalid",
			"failed",
			"unable",
			"already",
			"maximum",
		}) do
			if Il1I1I11llI1II:find(_0x7d796e3, 1, true) then
				_0xff50983a.RejectionNotice = _1Il1l1l1I11I
				break
			end
		end
		for _0xe761db5a, _sczdklsmuz in ipairs({
			"too close",
			"overlap",
			"hitbox",
			"can't place",
			"cannot place",
			"can't be placed",
			"cannot be placed",
		}) do
			if Il1I1I11llI1II:find(_sczdklsmuz, 1, true) then
				_0xff50983a.PlacementRejected = true
				_0xff50983a.RejectionNotice = _1Il1l1l1I11I
				break
			end
		end
	end
	local _zgbluyzrs = type(_1Il1l1l1I11I) == "string"
		and _1Il1l1l1I11I:match("just changed the game speed to ([%d%.]+)")
	_zgbluyzrs = _zgbluyzrs and tonumber(_zgbluyzrs:match("%d+%.?%d*"))
	if _zgbluyzrs then
		Hub.ConfirmSpeed(_zgbluyzrs)
	end
end
function Hub.SetGameNotificationsHidden(I11I1II1)
	local _0x8f4cf32 = Hub.GameNotificationFilter
	if _0x8f4cf32 then
		_0x8f4cf32.Enabled = false
		for IlIl11llIIII, _1111I11lI1I in ipairs(_0x8f4cf32.Connections) do
			pcall(_1111I11lI1I.Disconnect, _1111I11lI1I)
		end
		for _0xac80c0b, _l1Il1l1ll in pairs(_0x8f4cf32.Roots) do
			for _IIlIII11l1, _llIIlIllI in ipairs(_l1Il1l1ll.Connections) do
				pcall(_llIIlIllI.Disconnect, _llIIlIllI)
			end
			pcall(function()
				_0xac80c0b.Visible = _l1Il1l1ll.Visible
			end)
		end
		Hub.GameNotificationFilter = nil
	end
	if I11I1II1 ~= true then
		return
	end
	local _psogrgrimzg = { Enabled = true, Connections = {}, Roots = {} }
	Hub.GameNotificationFilter = _psogrgrimzg
	local function II1l111l1l1I(_hwbfxtl)
		if not _hwbfxtl or not _hwbfxtl:IsA("GuiObject") or _psogrgrimzg.Roots[_hwbfxtl] then
			return
		end
		local _0x75fe0c7 = { Visible = _hwbfxtl.Visible, Connections = {} }
		_psogrgrimzg.Roots[_hwbfxtl] = _0x75fe0c7
		local _0x0a8c = false
		local function _0x7df60f()
			if not _psogrgrimzg.Enabled or not Hub.Running or _0x0a8c or not _hwbfxtl.Parent then
				return
			end
			if _hwbfxtl.Visible then
				_0x0a8c = true
				_hwbfxtl.Visible = false
				_0x0a8c = false
			end
		end
		_0x75fe0c7.Connections[#_0x75fe0c7.Connections + 1] =
			_hwbfxtl:GetPropertyChangedSignal("Visible"):Connect(_0x7df60f)
		if _hwbfxtl.Destroying then
			_0x75fe0c7.Connections[#_0x75fe0c7.Connections + 1] = _hwbfxtl.Destroying:Connect(function()
				for _0xe220b09, lllI1IIlIl in ipairs(_0x75fe0c7.Connections) do
					pcall(lllI1IIlIl.Disconnect, lllI1IIlIl)
				end
				_psogrgrimzg.Roots[_hwbfxtl] = nil
			end)
		end
		_0x7df60f()
	end
	local lIIII1IIIlll = {}
	local function _0x9bdb4(l11Il1lI11l1ll)
		if lIIII1IIIlll[l11Il1lI11l1ll] then
			return
		end
		lIIII1IIIlll[l11Il1lI11l1ll] = true
		local function II1II11I1lIlI()
			if not _psogrgrimzg.Enabled or not Hub.Running then
				return
			end
			II1l111l1l1I(Hub.Path(l11Il1lI11l1ll, "GameUI/Notifications"))
			II1l111l1l1I(Hub.Path(l11Il1lI11l1ll, "Main/NotificationFrame"))
		end
		_psogrgrimzg.Connections[#_psogrgrimzg.Connections + 1] = l11Il1lI11l1ll.DescendantAdded:Connect(
			function(l1lI1l1lI11lI)
				local l1I1I111 = l1lI1l1lI11lI.Name
				if
					l1I1I111 == "Notifications"
					or l1I1I111 == "NotificationFrame"
					or l1I1I111 == "GameUI"
					or l1I1I111 == "Main"
				then
					II1II11I1lIlI()
				end
			end
		)
		II1II11I1lIlI()
	end
	local _0x948a = LocalPlayer:FindFirstChild("PlayerGui")
	if _0x948a then
		_0x9bdb4(_0x948a)
	end
	_psogrgrimzg.Connections[#_psogrgrimzg.Connections + 1] = LocalPlayer.ChildAdded:Connect(function(_0x5edc48f)
		if _psogrgrimzg.Enabled and Hub.Running and _0x5edc48f:IsA("PlayerGui") then
			_0x9bdb4(_0x5edc48f)
		end
	end)
end
function Hub.SpeedStep()
	if not Settings.AutoSpeed or not Hub.Active() or Hub.Speed.Busy then
		return
	end
	local _wajvawij = Settings.SpeedScale
	if Hub.Speed.Applied == _wajvawij and Hub.Speed.Value == _wajvawij then
		return
	end
	if Hub.Speed.Rejected == _wajvawij or os.clock() < (Hub.Next.Speed or 0) then
		return
	end
	Hub.Speed.Busy = true
	Hub.Next.Speed = os.clock() + 5
	local _lhlkeczgmsvou = Hub.Speed.Revision
	local _hwauawgyuiakz, _hmhnntxy = Hub.Invoke("ChangeSpeed", _wajvawij)
	Hub.Speed.Busy = false
	if not Hub.Running then
		return
	end
	if _hwauawgyuiakz and _hmhnntxy == true then
		if _lhlkeczgmsvou == Hub.Speed.Revision then
			Hub.ConfirmSpeed(_wajvawij)
		end
		Hub.Speed.Applied = _wajvawij
		Hub.SetStatus("Speed", "Confirmed speed: " .. Hub.Speed.Value .. "x")
	elseif _hwauawgyuiakz and _hmhnntxy == false then
		Hub.Speed.Rejected = _wajvawij
		Hub.SetStatus("Speed", "Speed " .. _wajvawij .. "x rejected; current " .. Hub.Speed.Value .. "x")
		Hub.Notify("Speed " .. _wajvawij .. "x rejected by game (2x requires 200 wins or X2 Speed gamepass)")
	else
		Hub.SetStatus("Speed", "Speed request unconfirmed; keeping current timing")
	end
end
function Hub.AutoInterval()
	return Settings.AutoDelay / Hub.Speed.Value
end
function Hub.RoundStep(_0x2868)
	if _0x2868 then
		Hub.FinalSeen = true
		return false
	end
	if not Hub.FinalSeen then
		return false
	end
	local _0xefaa5e = Hub.GUI("Stats/Wave")
	local _0xd6bd7c7 = _0xefaa5e and _0xefaa5e.Text:lower() or ""
	if
		not (
			_0xd6bd7c7:match("^intermission")
			or _0xd6bd7c7:find("voting", 1, true)
			or _0xd6bd7c7:match("^wave%s+1%s*$")
		)
	then
		return false
	end
	if Hub.Playing then
		Hub.StopPlayback("New round")
	end
	if Hub.Recording then
		Hub.StopRecord()
	end
	Hub.FinalSeen = nil
	local _znbkuvii = tostring(game.PlaceId) .. "/" .. tostring(game.JobId)
	Environment.__CameraTDRoundCounters = Environment.__CameraTDRoundCounters or {}
	Environment.__CameraTDRoundCounters[_znbkuvii] = (Environment.__CameraTDRoundCounters[_znbkuvii] or 0) + 1
	Hub.RoundId = Environment.__CameraTDRoundCounters[_znbkuvii]
	Hub.ObservedWave, Hub.LastWave = 0, 0
	Hub.WaveStartedGame = nil
	Hub.WaveStartTimes = {}
	Hub.WaveSessionKey = _znbkuvii
	Hub.AutoPlayed, Hub.ReturnSent, Hub.EndSent = nil, nil, nil
	Hub.MatchCounted = nil
	if Hub.Replay then
		Hub.ReplayLog("new_round", {})
	end
	Hub.Replay = nil
	Hub.PlaybackCompleted = nil
	Hub.PlaybackFailure, Hub.PlaybackIndex, Hub.PlaybackTotal = nil, 0, 0
	Hub.SkipSubmittedWave = nil
	Hub.FarmSell = nil
	Hub.DeadMatch, Hub.Next.DeadMatch = nil, 0
	Hub.Skip.NextAt, Hub.Skip.LastWave, Hub.Skip.LastIntermission = 0, nil, nil
	Hub.Next.Vote, Hub.Next.AutoPlayback, Hub.Next.Speed = nil, nil, nil
	Hub.Speed.Applied, Hub.Speed.Rejected = nil, nil
	Hub.Towers, Hub.Pending, Hub.Removed = {}, {}, {}
	local _nkejfjww_ = Hub.Auto
	_nkejfjww_.PlacePending, _nkejfjww_.UpgradePending = {}, {}
	_nkejfjww_.SlotCooldowns, _nkejfjww_.TowerCooldowns, _nkejfjww_.Failures = {}, {}, {}
	_nkejfjww_.NextAt, _nkejfjww_.PlaceTurn, _nkejfjww_.GeometryDirty = 0, true, true
	_nkejfjww_.NodeLayout, _nkejfjww_.PathNodes = nil, nil
	_nkejfjww_.GridSerial = (_nkejfjww_.GridSerial or 0) + 1
	Hub.ClearAutoVisual()
	_nkejfjww_.HydrateAt, _nkejfjww_.HydrateAttempts = nil, nil
	Hub.ReportRuntime, Hub.ReportStartedAt, Hub.ReportEndedAt = {}, nil, nil
	if Hub.Close then
		Hub.Close.ClickSerial = Hub.Close.ClickSerial + 1
		Hub.Close.LastSend = nil
	end
	Hub.SetStatus("Macro", "New replay round: ready")
	return true
end
function Hub.ReplayLog(l1lll1lIlI1, _0x6644d811)
	local IllIIlI11ll = Hub.ReplayHistory or { Version = 1, Events = {} }
	Hub.ReplayHistory = IllIIlI11ll
	IllIIlI11ll.Events[#IllIIlI11ll.Events + 1] =
		{ At = os.clock(), Round = Hub.RoundId or 0, Event = l1lll1lIlI1, Data = _0x6644d811 }
	if #IllIIlI11ll.Events > 180 then
		table.remove(IllIIlI11ll.Events, 1)
	end
	if Hub.FS then
		Hub.Write(Hub.Folder .. "/CameraTD_Replay_Debug.json", IllIIlI11ll)
	end
end
function Hub.ReplayStep(_0x8a9e173)
	if Hub.Recovery and Hub.Recovery.Busy() then
		return
	end
	local _zwljyyzfudw = Hub.Replay
	if not _zwljyyzfudw then
		_zwljyyzfudw = { Attempts = 0, Deadline = _0x8a9e173 + 4, Phase = "Observe" }
		Hub.Replay = _zwljyyzfudw
		Hub.ReplayLog("watch", {})
	end
	if _0x8a9e173 < (_zwljyyzfudw.TeleportUntil or 0) then
		return
	end
	local __wr_euvwmn = Hub.GUI("FinalUI/Content/PlayAgain")
	local _11l1II111Il1 = Hub.Visible(__wr_euvwmn) and __wr_euvwmn:FindFirstChild("TextLabel")
	local _0x5dc259e1 = _11l1II111Il1 and _11l1II111Il1.Text or ""
	local _ll111IlIl1III = _0x5dc259e1 == "Cancel" or _0x5dc259e1 == "Hủy" or _0x5dc259e1 == "Huỳ"
	local _0xfcdbd = _0x5dc259e1 == "Play Again" or _0x5dc259e1 == "Chơi lại"
	local _ukijoug = Hub.GUI("FinalUI/Content/Vote/Time")
	local lIIIl1lll11 = Hub.Visible(_ukijoug) and tonumber(_ukijoug.Text) or nil
	local _nzvaiyjjio = _0x5dc259e1 .. "/" .. tostring(lIIIl1lll11)
	if _zwljyyzfudw.Signature ~= _nzvaiyjjio then
		_zwljyyzfudw.Signature = _nzvaiyjjio
		Hub.ReplayLog(
			"ui",
			{ Caption = _0x5dc259e1, Timer = lIIIl1lll11, Phase = _zwljyyzfudw.Phase, Attempt = _zwljyyzfudw.Attempts }
		)
	end
	local function _0xf6b191a()
		if _zwljyyzfudw.Phase == "Fallback" then
			return
		end
		_zwljyyzfudw.Phase = "Fallback"
		Hub.ReplayLog("lobby_recovery", { Attempts = _zwljyyzfudw.Attempts, Caption = _0x5dc259e1 })
		if Hub.Recovery then
			Hub.Recovery.Request("Replay stalled after 3 attempts", Hub.RoundId or 0)
		end
		Hub.SetStatus("Match", "Replay stalled; returning to lobby")
	end
	local function _huxtpxaf_o()
		if _zwljyyzfudw.Attempts >= 3 then
			_0xf6b191a()
			return
		end
		_zwljyyzfudw.Attempts = _zwljyyzfudw.Attempts + 1
		_zwljyyzfudw.Phase, _zwljyyzfudw.Countdown = "Start", nil
		_zwljyyzfudw.Deadline, _zwljyyzfudw.HardDeadline = _0x8a9e173 + 4, _0x8a9e173 + 12
		local _hyz_jad = Hub.Fire("PlayAgain")
		Hub.ReplayLog("start", { Attempt = _zwljyyzfudw.Attempts, Sent = _hyz_jad == true })
		if _hyz_jad and Hub.Recovery then
			Hub.Recovery.Watch()
		end
	end
	if _zwljyyzfudw.Phase == "Fallback" then
		return
	end
	if _zwljyyzfudw.Phase == "Observe" then
		if _0xfcdbd then
			_huxtpxaf_o()
			return
		end
		if _ll111IlIl1III then
			_zwljyyzfudw.Attempts, _zwljyyzfudw.Phase, _zwljyyzfudw.HardDeadline = 1, "Start", _0x8a9e173 + 12
			_zwljyyzfudw.Deadline = _0x8a9e173 + 8
			if Hub.Recovery then
				Hub.Recovery.Watch()
			end
		elseif _0x8a9e173 >= _zwljyyzfudw.Deadline then
			_zwljyyzfudw.Attempts = _zwljyyzfudw.Attempts + 1
			_zwljyyzfudw.Deadline = _0x8a9e173 + 4
			if _zwljyyzfudw.Attempts >= 3 then
				_0xf6b191a()
			end
		end
		return
	end
	if _zwljyyzfudw.Phase == "Cancel" then
		if _0xfcdbd then
			_huxtpxaf_o()
			return
		end
		if _0x8a9e173 >= _zwljyyzfudw.Deadline then
			_zwljyyzfudw.CancelTries = (_zwljyyzfudw.CancelTries or 1) + 1
			if _zwljyyzfudw.CancelTries > 3 then
				_0xf6b191a()
				return
			end
			if _ll111IlIl1III then
				Hub.ReplayLog("cancel", { Sent = Hub.Fire("PlayAgain") == true })
			end
			_zwljyyzfudw.Deadline = _0x8a9e173 + 4
		end
		return
	end
	if
		_ll111IlIl1III
		and lIIIl1lll11
		and lIIIl1lll11 >= 0
		and lIIIl1lll11 <= 5
		and (not _zwljyyzfudw.Countdown or lIIIl1lll11 < _zwljyyzfudw.Countdown)
	then
		_zwljyyzfudw.Countdown = lIIIl1lll11
		_zwljyyzfudw.Deadline = math.min(_zwljyyzfudw.HardDeadline, _0x8a9e173 + lIIIl1lll11 + 3)
	end
	if _0x8a9e173 < _zwljyyzfudw.Deadline and _0x8a9e173 < _zwljyyzfudw.HardDeadline then
		return
	end
	if _zwljyyzfudw.Attempts >= 3 then
		_0xf6b191a()
		return
	end
	if _ll111IlIl1III then
		_zwljyyzfudw.Phase, _zwljyyzfudw.CancelTries, _zwljyyzfudw.Deadline = "Cancel", 1, _0x8a9e173 + 4
		Hub.ReplayLog("cancel", { Attempt = _zwljyyzfudw.Attempts, Sent = Hub.Fire("PlayAgain") == true })
	elseif _0xfcdbd then
		_huxtpxaf_o()
	else
		_zwljyyzfudw.Attempts = _zwljyyzfudw.Attempts + 1
		_zwljyyzfudw.Deadline, _zwljyyzfudw.HardDeadline = _0x8a9e173 + 4, _0x8a9e173 + 4
		if _zwljyyzfudw.Attempts >= 3 then
			_0xf6b191a()
		end
	end
	Hub.SetStatus("Match", "Waiting for replay (" .. _zwljyyzfudw.Attempts .. "/3)")
end
function Hub.MatchLimit()
	if Settings.AutoReturnEnabled ~= true then
		return 0
	end
	return math.clamp(math.floor(tonumber(Settings.AutoReturnAfter) or 5), 1, 50)
end
function Hub.RewardsEnabled()
	return Hub.MatchLimit() >= 1
end
-- Паузы перед входом в лобби больше нет: dj попросил убрать совсем, потому что
-- она только тормозила следующий заход. Значение оставлено в настройках, но
-- ни на что не влияет.
function Hub.ReturnDelay()
	return 0
end
function Hub.RewardHoldRemaining()
	if not Hub.RewardsEnabled() then
		return 0
	end
	local at = tonumber(Settings.RewardHoldAt) or 0
	if at <= 0 then
		return 0
	end
	return math.max(0, math.floor(at + Hub.ReturnDelay() - os.time()))
end
function Hub.RewardHoldStep()
	if game.PlaceId ~= Hub.LobbyId then
		return
	end
	if Hub.ReturnDelay() <= 0 then
		-- паузы нет: сразу идём в следующую катку
		Settings.RewardHoldPending = false
		return
	end
	if Settings.RewardHoldPending == true then
		Settings.RewardHoldPending = false
		Settings.RewardHoldAt = os.time()
		Hub.SaveSettings()
		Hub.SetStatus("Lobby", "Reward hold armed: auto join paused for " .. Hub.ReturnDelay() .. "s")
	end
end
function Hub.UpdateMatchCounter()
	local total = math.max(0, math.floor(tonumber(Settings.MatchesPlayed) or 0))
	local cycle = math.max(0, math.floor(tonumber(Settings.RewardCycle) or 0))
	local limit = Hub.MatchLimit()
	local desc
	if limit < 1 then
		desc = "Auto return off | matches played: " .. total
	else
		desc = string.format("%d / %d to reward trip | matches played: %d", cycle, limit, total)
	end
	local hold = Hub.RewardHoldRemaining()
	if hold > 0 then
		desc = desc .. " | hold " .. hold .. "s"
	end
	local widget = Hub.Widgets and Hub.Widgets.MatchCounter
	if widget then
		pcall(function()
			widget:SetDesc(desc)
		end)
	end
	return desc
end
function Hub.CountMatch()
	Settings.MatchesPlayed = math.max(0, math.floor(tonumber(Settings.MatchesPlayed) or 0)) + 1
	Settings.RewardCycle = math.max(0, math.floor(tonumber(Settings.RewardCycle) or 0)) + 1
	Hub.MatchesThisSession = (Hub.MatchesThisSession or 0) + 1
	Hub.SaveSettings()
	Hub.UpdateMatchCounter()
	return Settings.MatchesPlayed
end
function Hub.ShouldReturnForRewards()
	local limit = Hub.MatchLimit()
	return limit >= 1 and math.max(0, math.floor(tonumber(Settings.RewardCycle) or 0)) >= limit
end
function Hub.ReturnForRewards()
	Hub.EndSent, Hub.ReturnSent = true, true
	local limit = Hub.MatchLimit()
	Settings.RewardCycle = 0
	Settings.RewardHoldPending = true
	Settings.RewardHoldAt = 0
	if Hub.FS then
		Hub.Write(Hub.SettingsFile, Settings)
	else
		Hub.SaveSettings()
	end
	Hub.UpdateMatchCounter()
	Hub.SetStatus("Match", "Reward trip after " .. limit .. " matches; returning to lobby")
	Hub.QueueTeleport()
	Hub.Fire("OnLeave")
end
function Hub.EndMatchStep(_0x8056a1)
	if not _0x8056a1 or Hub.SoloReturning then
		return
	end
	if not Hub.MatchCounted then
		Hub.MatchCounted = true
		Hub.CountMatch()
	end
	if Hub.ShouldReturnForRewards() then
		Hub.ReturnForRewards()
		return
	end
	if Hub.EndSent or Settings.EndAction == "None" then
		return
	end
	if Settings.EndAction == "Replay" then
		Hub.ReplayStep(os.clock())
	elseif Settings.EndAction == "Return" then
		Hub.EndSent, Hub.ReturnSent = true, true
		Hub.QueueTeleport()
		Hub.Fire("OnLeave")
	end
end
Hub.QuestClaims = {}
Hub.RewardClaims = {}
function Hub.RewardLobby()
	return Hub.Running and game.PlaceId == Hub.LobbyId and not Hub.Teleporting
end
function Hub.QuestCompleted(_0x7c8b1)
	if type(_0x7c8b1) ~= "table" or _0x7c8b1.RewardClaimed == true then
		return false
	end
	local l1Ill1Il, _iot_yv_telnmj = tonumber(_0x7c8b1.CurrentProgress), tonumber(_0x7c8b1.Progress)
	return _0x7c8b1.Completed == true
		or _0x7c8b1.State == "Completed"
		or l1Ill1Il ~= nil and _iot_yv_telnmj ~= nil and _iot_yv_telnmj > 0 and l1Ill1Il >= _iot_yv_telnmj
end
function Hub.SendRewardClaim(_0x330a, _Ill11l1lII1l, ...)
	if not Hub.RewardLobby() or Hub.RewardClaims[_0x330a] or os.clock() < (Hub.Next.RewardAction or 0) then
		return false
	end
	Hub.RewardClaims[_0x330a] = "Pending"
	Hub.Next.RewardAction = os.clock() + 2
	local _uphrcmk, _0x4bba = Hub.Invoke(_Ill11l1lII1l, ...)
	Hub.RewardClaims[_0x330a] = _uphrcmk and _0x4bba == true and "Accepted" or "Unconfirmed"
	Hub.Next.RewardAction = os.clock() + 2
	Hub.SetStatus("Rewards", Hub.RewardClaims[_0x330a] .. ": " .. _0x330a)
	return true
end
function Hub.ClaimableQuests()
	local _0xout = {}
	local _0xaq = Hub.InventoryData and Hub.InventoryData.ActiveQuests
	if type(_0xaq) == "table" then
		-- Категорий несколько: Daily и Weekly (в окне это две страницы).
		-- Раньше читалась только Daily, из-за чего готовые недельные квесты
		-- висели не забранными.
		for _0xcat, _0xdata in pairs(_0xaq) do
			if type(_0xdata) == "table" and type(_0xdata.Quests) == "table" then
				-- cycle — это LastUpdate категории. Игра передаёт его третьим
				-- аргументом: CollectQuest(Id, Category, Cycle). Без него сервер
				-- не понимает, за какой цикл забирают награду.
				local _0xcycle = tonumber(_0xdata.LastUpdate)
				for _, _0xq in pairs(_0xdata.Quests) do
					if type(_0xq) == "table" and type(_0xq.Id) == "string" then
						if Hub.QuestCompleted(_0xq) then
							_0xout[#_0xout + 1] = {
								Id = _0xq.Id,
								Type = tostring(_0xcat),
								Cycle = _0xcycle,
								Key = tostring(_0xcycle or 0) .. "/" .. tostring(_0xcat) .. "/" .. _0xq.Id,
							}
						end
					end
				end
			end
		end
	else
		local _0x879e = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), "Main/Main/Quests/QuestsFrame/AllQuests/List")
		if _0x879e then
			for I111Il1I, _0x29bba in ipairs(_0x879e:GetChildren()) do
				if _0x29bba.Name ~= "Template" then
					local l1lI11I1111 = Hub.Path(_0x29bba, "Progress/AmountDone")
					local _0x7f41f21 = Hub.Path(_0x29bba, "Progress/ClaimButton")
					local _0x17129 = Hub.Path(_0x29bba, "Progress/ClaimedText")
					local l1llIIlI1I1lII, _IlllllIl1
					if l1lI11I1111 then
						l1llIIlI1I1lII, _IlllllIl1 = l1lI11I1111.Text:match("(%d+)%s*/%s*(%d+)")
					end
					if
						l1llIIlI1I1lII
						and tonumber(_IlllllIl1) > 0
						and tonumber(l1llIIlI1I1lII) >= tonumber(_IlllllIl1)
						and _0x7f41f21
						and _0x7f41f21.Visible
						and not (_0x17129 and _0x17129.Visible)
					then
						_0xout[#_0xout + 1] = {
							Id = _0x29bba.Name,
							Type = "Daily",
							Key = "GUI/Daily/" .. _0x29bba.Name,
						}
					end
				end
			end
		end
	end
	table.sort(_0xout, function(_0xa, _0xb)
		return tostring(_0xa.Key) < tostring(_0xb.Key)
	end)
	return _0xout
end
Hub.QuestSetTried = {}
-- Квест считается закрытым и тогда, когда награда уже забрана: для бонуса
-- важен факт выполнения, а не то, получены ли гемы за каждый пункт.
local function HubQuestDone(_0xq)
	if type(_0xq) ~= "table" then
		return false
	end
	if _0xq.Completed == true or _0xq.RewardClaimed == true or _0xq.State == "Completed" then
		return true
	end
	local _0xcur, _0xtot = tonumber(_0xq.CurrentProgress), tonumber(_0xq.Progress)
	return _0xtot ~= nil and _0xtot > 0 and _0xcur ~= nil and _0xcur >= _0xtot
end
function Hub.QuestSetBonus()
	local _0xout = {}
	local _0xaq = Hub.InventoryData and Hub.InventoryData.ActiveQuests
	if type(_0xaq) ~= "table" then
		return _0xout
	end
	for _0xcat, _0xdata in pairs(_0xaq) do
		if type(_0xdata) == "table" and type(_0xdata.Quests) == "table" and _0xdata.BonusClaimed ~= true then
			local _0xn, _0xdone = 0, 0
			for _, _0xq in pairs(_0xdata.Quests) do
				_0xn = _0xn + 1
				if HubQuestDone(_0xq) then
					_0xdone = _0xdone + 1
				end
			end
			if _0xn > 0 and _0xdone == _0xn then
				_0xout[#_0xout + 1] = { Type = tostring(_0xcat), Cycle = tonumber(_0xdata.LastUpdate) }
			end
		end
	end
	table.sort(_0xout, function(_0xa, _0xb)
		return tostring(_0xa.Type) < tostring(_0xb.Type)
	end)
	return _0xout
end
function Hub.QuestStep(_force)
	if (not _force and not Settings.AutoClaimQuest) or not Hub.RewardLobby() then
		return
	end
	if os.clock() < (Hub.Next.Quest or 0) then
		return
	end
	Hub.Next.Quest = os.clock() + 2
	local _eh_eppypp = Hub.ClaimableQuests()
	for lll1Il1l1, _0x1eb3f1f in ipairs(_eh_eppypp) do
		if Hub.SendRewardClaim(_0x1eb3f1f.Key, "CollectQuest", _0x1eb3f1f.Id, _0x1eb3f1f.Type, _0x1eb3f1f.Cycle) then
			return
		end
	end

	-- Бонус за весь набор ("Complete all weekly quests!"). Отдельный ремоут
	-- CollectQuestSet(Category, CycleStart), отдельный флаг BonusClaimed.
	-- Имеет смысл только когда поштучно уже нечего брать.
	for _, _0xset in ipairs(Hub.QuestSetBonus()) do
		local _0xkey = _0xset.Type .. "/" .. tostring(_0xset.Cycle or 0)
		if not Hub.QuestSetTried[_0xkey] then
			Hub.QuestSetTried[_0xkey] = os.clock()
			Hub.Next.Quest = os.clock() + 2
			local _0xok, _0xret = Hub.Invoke("CollectQuestSet", _0xset.Type, _0xset.Cycle)
			Hub.SetStatus(
				"Quest",
				(_0xok and _0xret == true and "Claimed set bonus: " or "Set bonus pending: ") .. _0xset.Type
			)
			return
		end
	end

	Hub.SetStatus("Quest", #_eh_eppypp == 0 and "Waiting for completed quests" or "Waiting for quest update")
end
-- =====================================================================
-- Event layer (Turkey / Update8). Everything event-specific funnels
-- through Hub.Event so the Event tab has a single source of truth.
--   currency  : HUD.Currencies.Legs  (save field: Data.Legs)
--   crate     : "Exclusive Turkey Crate"  1k / 3k / 10k legs
--   missions  : pushed by RemoteEvent "SendPassQuestData" every ~1.2s
--   pass tiers: save field Data.Battlepass2, RemoteFunction "ClaimTier"(tier)
-- =====================================================================
Hub.Event = {
	Name = "Turkey",
	CrateName = "Exclusive Turkey Crate",
	CurrencyName = "Legs",
	CurrencyPath = "HUD/Currencies/Legs/CurrencyFrame/AmountLabel",
	ShopPath = "Main/Main/Battlepass/BattlepassFrame/Shop/List/ScrollingFrame/Exclusive Turkey Crate/CrateInfo/BuyCrates/",
	TierPath = "Main/Main/Battlepass/BattlepassFrame/EventPass/List/ScrollingFrame/Tier_",
	Prices = { [1] = 1000, [3] = 3000, [10] = 10000 },
	Quests = {},
	QuestCount = 0,
	StageByType = {},
	UpdatedAt = 0,
	Version = 0,
	LastStatus = "Waiting for event data",
	LastClaim = "",
}
Hub.EventClaimTried = {}
Hub.EventTierTried = {}
function Hub.SetEventQuests(_0x1c4b72)
	if type(_0x1c4b72) ~= "table" or type(_0x1c4b72.Quests) ~= "table" then
		return false
	end
	local _0x3d7f = 0
	for _0x2a19 in pairs(_0x1c4b72.Quests) do
		_0x3d7f = _0x3d7f + 1
	end
	Hub.Event.Quests = _0x1c4b72.Quests
	Hub.Event.QuestCount = _0x3d7f
	Hub.Event.StageByType = type(_0x1c4b72.StageByType) == "table" and _0x1c4b72.StageByType or {}
	Hub.Event.UpdatedAt = os.time()
	Hub.Event.Version = Hub.Event.Version + 1
	return true
end
function Hub.EventCurrency()
	local _0x5f1c = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), Hub.Event.CurrencyPath)
	if _0x5f1c then
		local _0x2e40 = tonumber((tostring(_0x5f1c.Text):gsub("[^%d]", "")))
		if _0x2e40 then
			return _0x2e40
		end
	end
	local _0x7a06 = Hub.InventoryData
	return _0x7a06 and tonumber(_0x7a06.Legs) or nil
end
function Hub.EventPassData()
	local _0x1b93 = Hub.InventoryData
	if type(_0x1b93) ~= "table" then
		return nil
	end
	local _0x6d58 = _0x1b93.Battlepass2
	if type(_0x6d58) == "table" and tonumber(_0x6d58.CurrentTier) then
		return _0x6d58
	end
	return nil
end
function Hub.EventTierClaimed(_0x3c81, _0x9e27)
	local _0x4b6e = _0x3c81 and _0x3c81.ClaimedTiers
	if type(_0x4b6e) ~= "table" then
		return nil
	end
	local _0x2f90 = _0x4b6e.Default or _0x4b6e[1]
	if type(_0x2f90) ~= "table" then
		return nil
	end
	if _0x2f90[_0x9e27] == true or _0x2f90[tostring(_0x9e27)] == true then
		return true
	end
	for _0x5c73, _0x1e8b in pairs(_0x2f90) do
		if type(_0x1e8b) ~= "boolean" and tonumber(_0x1e8b) == _0x9e27 then
			return true
		end
	end
	return false
end
function Hub.EventTierButton(_0x7d34)
	local _0x2c5f = Hub.Path(
		LocalPlayer:FindFirstChild("PlayerGui"),
		Hub.Event.TierPath .. _0x7d34 .. "/Holder"
	)
	if not _0x2c5f then
		return nil
	end
	local _0x9a1c = _0x2c5f:FindFirstChild("ClaimButton")
	local _0x3e07 = _0x2c5f:FindFirstChild("ClaimedText")
	local _0x6b2d = _0x2c5f:FindFirstChild("Price")
	return {
		CanClaim = _0x9a1c and _0x9a1c.Visible == true or false,
		Claimed = _0x3e07 and _0x3e07.Visible == true or false,
		Locked = _0x6b2d and _0x6b2d.Visible == true or false,
	}
end
function Hub.EventClaimable()
	local _0x1d47 = {}
	local _0x6a25 = Hub.Event.Quests
	if type(_0x6a25) ~= "table" then
		return _0x1d47
	end
	for _0x4c8e, _0x5a17 in pairs(_0x6a25) do
		if type(_0x5a17) == "table" and type(_0x5a17.Id) == "string" and Hub.QuestCompleted(_0x5a17) then
			_0x1d47[#_0x1d47 + 1] = _0x5a17.Id
		end
	end
	table.sort(_0x1d47)
	return _0x1d47
end
-- Жмём игровую кнопку так же, как рука: firesignal бьёт по всем связям разом
-- и рабочий обработчик теряется в дебаунсе, поэтому по одной.
function Hub.PressGuiButton(_0xbtn)
	if not _0xbtn then
		return false
	end
	local _0xfired = false
	if type(getconnections) == "function" then
		local _0xokc, _0xconns = pcall(getconnections, _0xbtn.Activated)
		if _0xokc and type(_0xconns) == "table" then
			for _, _0xc in ipairs(_0xconns) do
				pcall(function()
					_0xc:Fire()
				end)
				_0xfired = true
				task.wait(0.12)
			end
		end
	end
	if not _0xfired then
		local _0xok = pcall(function()
			firesignal(_0xbtn.Activated)
		end)
		_0xfired = _0xok
	end
	return _0xfired
end

-- Список миссий ивента — статическая раскладка MissionsRow1/2, а не
-- ScrollingFrame: строки существуют всегда, даже когда окно закрыто.
function Hub.EventMissionRows()
	local _0xroot = Hub.Path(
		LocalPlayer:FindFirstChild("PlayerGui"),
		"Main/Main/Battlepass/BattlepassFrame/Missions"
	)
	if not _0xroot then
		return {}
	end
	local _0xrows = {}
	for _, _0xrow in ipairs(_0xroot:GetChildren()) do
		if _0xrow:IsA("Frame") and tostring(_0xrow.Name):sub(1, 11) == "MissionsRow" then
			for _, _0xq in ipairs(_0xrow:GetChildren()) do
				if _0xq:IsA("Frame") and _0xq:FindFirstChild("MissionName") then
					_0xrows[#_0xrows + 1] = _0xq
				end
			end
		end
	end
	return _0xrows
end

-- Кнопка Claim конкретной миссии. Видимость этой кнопки игра ставит сама:
-- RenderPassQuests -> Visible = (State == "Completed") and not RewardClaimed.
-- Значит она и есть единственный честный признак "можно забрать", без нашей
-- арифметики по прогрессу и без угадывания стадии ивента.
function Hub.EventClaimButton(_0xquest, _0xanyState)
	if type(_0xquest) ~= "table" then
		return nil
	end
	local _0xwant = tostring(_0xquest.Name or "")
	if _0xwant == "" then
		return nil
	end
	for _, _0xq in ipairs(Hub.EventMissionRows()) do
		local _0xlabel = Hub.Path(_0xq, "MissionName/Mission")
		if _0xlabel and tostring(_0xlabel.Text) == _0xwant then
			local _0xbtn = Hub.Path(_0xq, "Claim/ClaimButton")
			if _0xbtn and (_0xanyState or _0xbtn.Visible == true) then
				return _0xbtn
			end
			return nil
		end
	end
	return nil
end

-- Миссии, у которых игра уже показала кнопку Claim. Это точнее, чем
-- QuestCompleted: сервер сам решает, какая стадия ивента активна.
function Hub.EventGuiClaimable()
	local _0xout = {}
	local _0xq = Hub.Event.Quests
	if type(_0xq) ~= "table" then
		return _0xout
	end
	for _, _0xv in pairs(_0xq) do
		if type(_0xv) == "table" and type(_0xv.Id) == "string" then
			if Hub.EventClaimButton(_0xv) then
				_0xout[#_0xout + 1] = _0xv
			end
		end
	end
	table.sort(_0xout, function(_0xa, _0xb)
		return tostring(_0xa.Id) < tostring(_0xb.Id)
	end)
	return _0xout
end

function Hub.EventClaimableQuests()
	local _0xout = {}
	local _0xq = Hub.Event.Quests
	if type(_0xq) ~= "table" then
		return _0xout
	end
	for _, _0xv in pairs(_0xq) do
		if type(_0xv) == "table" and type(_0xv.Id) == "string" and Hub.QuestCompleted(_0xv) then
			_0xout[#_0xout + 1] = _0xv
		end
	end
	table.sort(_0xout, function(_0xa, _0xb)
		return tostring(_0xa.Id) < tostring(_0xb.Id)
	end)
	return _0xout
end

function Hub.EventSummary()
	local _0x4f2a = Hub.Event
	local _0x6e11 = Hub.EventCurrency()
	local _0x3a95 = Hub.EventPassData()
	local _0x2b6c = _0x3a95 and tonumber(_0x3a95.CurrentTier) or 0
	local _0x5d90 = _0x3a95 and tonumber(_0x3a95.EXP) or 0
	local _0x1a3b = _0x3a95 and tonumber(_0x3a95.NextTier) or 0
	local _0x7c19 = 0
	for _, _0x8e4d in ipairs(Hub.EventClaimable()) do
		_0x7c19 = _0x7c19 + 1
	end
	return string.format(
		"%s: %s | missions %d (%d ready) | pass tier %d -> %d, %d EXP",
		_0x4f2a.CurrencyName,
		_0x6e11 ~= nil and tostring(_0x6e11) or "?",
		_0x4f2a.QuestCount,
		_0x7c19,
		_0x2b6c,
		_0x1a3b,
		_0x5d90
	)
end
function Hub.EventMissionList()
	local _0x1f83 = Hub.Event.Quests
	if type(_0x1f83) ~= "table" then
		return "Waiting for the game to push mission data."
	end
	local _0x4d76 = {}
	for _0x3e28, _0x5b64 in pairs(_0x1f83) do
		if type(_0x5b64) == "table" and type(_0x5b64.Name) == "string" then
			_0x4d76[#_0x4d76 + 1] = _0x5b64
		end
	end
	table.sort(_0x4d76, function(_0x1a0e, _0x2c31)
		return tostring(_0x1a0e.Name) < tostring(_0x2c31.Name)
	end)
	local _0x6e95 = {}
	for _0x7c40, _0x4b2a in ipairs(_0x4d76) do
		local _0x8a11 = tonumber(_0x4b2a.CurrentProgress) or 0
		local _0x9d64 = tonumber(_0x4b2a.Progress) or 0
		local _0x3b9c
		if _0x4b2a.RewardClaimed == true then
			_0x3b9c = "claimed"
		elseif Hub.QuestCompleted(_0x4b2a) then
			_0x3b9c = "READY"
		else
			_0x3b9c = "open"
		end
		_0x6e95[#_0x6e95 + 1] = string.format(
			"%s  %s/%s  [%s]  +%s %s",
			tostring(_0x4b2a.Name),
			tostring(_0x8a11),
			tostring(_0x9d64),
			_0x3b9c,
			tostring(_0x4b2a.Currency or "?"),
			Hub.Event.CurrencyName
		)
	end
	if #_0x6e95 == 0 then
		return "Waiting for the game to push mission data."
	end
	return table.concat(_0x6e95, "\n")
end
function Hub.EventVisual()
	local _0x2b40 = Hub.EventSummary()
	if Hub.Event.LastClaim ~= "" then
		_0x2b40 = _0x2b40 .. "\n" .. Hub.Event.LastClaim
	end
	local _0x9c1d = Hub.Widgets and Hub.Widgets.EventState
	if _0x9c1d then
		pcall(function()
			_0x9c1d:SetDesc(_0x2b40)
		end)
	end
	local _0x5a70 = Hub.Widgets and Hub.Widgets.EventMissions
	if _0x5a70 then
		local _0x3f6a = Hub.EventMissionList()
		pcall(function()
			_0x5a70:SetDesc(_0x3f6a)
		end)
	end
end
function Hub.PassQuestStep(_force)
	-- _force идёт от кнопок "Claim Ready ... Now": они должны работать и при
	-- выключенном авто-режиме, иначе кнопка молча ничего не делает
	if not _force and not Settings.AutoClaimPassQuest then
		return
	end
	if not Hub.RewardLobby() then
		return
	end
	if os.clock() < (Hub.Next.PassQuest or 0) then
		return
	end
	if Hub.Event.QuestCount == 0 then
		Hub.Event.LastStatus = "Waiting for event missions from the game"
		Hub.SetStatus("Event", Hub.Event.LastStatus)
		return
	end

	-- Готовность берём по двум признакам сразу: игра показывает кнопку Claim
	-- ровно при State == "Completed", а наш расчёт по прогрессу ловит случай,
	-- когда окно ивента ещё не перерисовалось.
	local _0xready = Hub.EventGuiClaimable()
	local _0xseen = {}
	for _, _0xq in ipairs(_0xready) do
		_0xseen[_0xq.Id] = true
	end
	for _, _0xq in ipairs(Hub.EventClaimableQuests()) do
		if not _0xseen[_0xq.Id] then
			_0xready[#_0xready + 1] = _0xq
			_0xseen[_0xq.Id] = true
		end
	end
	if #_0xready == 0 then
		Hub.Event.LastStatus = "No completed event missions (" .. Hub.Event.QuestCount .. " tracked)"
		Hub.SetStatus("Event", Hub.Event.LastStatus)
		return
	end

	local _0xnow = os.clock()
	for _, _0xquest in ipairs(_0xready) do
		local _0xid = _0xquest.Id
		local _0xtried = Hub.EventClaimTried[_0xid]
		if not _0xtried or _0xnow - _0xtried >= 25 then
			Hub.EventClaimTried[_0xid] = _0xnow
			Hub.Next.PassQuest = _0xnow + 2

			-- Ровно тот же вызов, что делает игра:
			-- BindClaimButton(btn, "CollectPassQuest", table.pack(quest.Id), ...)
			-- -> RemoteFunction:InvokeServer(quest.Id)
			-- Кнопку не жмём: игра пересоздаёт привязку на каждом рендере и на
			-- одной кнопке копятся сотни соединений — один клик даёт их все.
			local _0xok, _0xret = Hub.Invoke("CollectPassQuest", _0xid)
			local _0xclaimed = _0xok and _0xret == true
			Hub.Event.LastClaim = (_0xclaimed and "Claimed event mission: " or "Event mission pending: ")
				.. _0xid
			Hub.Event.LastStatus = Hub.Event.LastClaim
			Hub.SetStatus("Event", Hub.Event.LastStatus)
			Hub.EventVisual()
			return
		end
	end
	Hub.Event.LastStatus = "Event missions claimed; waiting for refresh"
	Hub.SetStatus("Event", Hub.Event.LastStatus)
end
function Hub.TierClaimed(_skaaqpchxhxfw, _IIIIII1lIl1l, IIlI1Il11ll1)
	local I1llll11lI = _skaaqpchxhxfw.ClaimedTiers
		and _skaaqpchxhxfw.ClaimedTiers[IIlI1Il11ll1 and "Premium" or "Default"]
	if type(I1llll11lI) ~= "table" then
		return nil
	end
	if I1llll11lI[_IIIIII1lIl1l] == true or I1llll11lI[tostring(_IIIIII1lIl1l)] == true then
		return true
	end
	for _gitzxzapgzol, _0xc71ff36 in pairs(I1llll11lI) do
		if type(_0xc71ff36) ~= "boolean" and tonumber(_0xc71ff36) == _IIIIII1lIl1l then
			return true
		end
	end
	local _0xbdaeb402 = Hub.Path(
		LocalPlayer:FindFirstChild("PlayerGui"),
		"Main/Main/Battlepass/BattlepassFrame/EventPass/List/ScrollingFrame/Tier_"
			.. _IIIIII1lIl1l
			.. "/Holder/"
			.. (IIlI1Il11ll1 and "Premium" or "Free")
			.. "/TroopFrame/TroopsFrame/Price"
	)
	if _0xbdaeb402 and tostring(_0xbdaeb402.Text):lower() == "claimed" then
		return true
	end
	return false
end
function Hub.TierAvailable(I1111I1Il11l, _f_hvjss_xvkq, _amqxez_vhmq)
	if _amqxez_vhmq then
		return I1111I1Il11l.Premium == true and _f_hvjss_xvkq <= (tonumber(I1111I1Il11l.CurrentTier) or 0)
	end
	local _luebikyzl = tonumber(I1111I1Il11l.CurrentTier) or 0
	if _f_hvjss_xvkq <= _luebikyzl then
		return true
	end
	if _f_hvjss_xvkq ~= (tonumber(I1111I1Il11l.NextTier) or _luebikyzl + 1) then
		return false
	end
	local _lg_vaqctftckk = LocalPlayer:FindFirstChild("PlayerGui")
	local _anrnvsufjjy = Hub.Path(
		_lg_vaqctftckk,
		"Main/Main/Battlepass/BattlepassFrame/EventPass/List/ScrollingFrame/Tier_"
			.. _f_hvjss_xvkq
			.. "/Holder/Free/TroopFrame/TroopsFrame"
	)
	local _pklgxgmjodo = _anrnvsufjjy and _anrnvsufjjy:FindFirstChild("ClaimButton")
	local _0x62d09d = _anrnvsufjjy and _anrnvsufjjy:FindFirstChild("Price")
	local _fkmrgsiio = _0x62d09d and tostring(_0x62d09d.Text):lower() or ""
	if _fkmrgsiio:find("claimed", 1, true) or _fkmrgsiio:find("away", 1, true) then
		return false
	end
	if _pklgxgmjodo and _pklgxgmjodo.Visible then
		return true
	end
	local I1lI11lI1ll = Hub.Path(_lg_vaqctftckk, "Main/Main/Battlepass/BattlepassFrame/EventPass/Info/CurrentTier")
	local _0x5c437de6 = I1lI11lI1ll and I1lI11lI1ll:FindFirstChild("NextTier")
	local _vkulgpmldfj = I1lI11lI1ll and I1lI11lI1ll:FindFirstChild("XP")
	local _dhukagcpzhjdk = _0x5c437de6 and tonumber(tostring(_0x5c437de6.Text):match("%d+"))
	local _1III11I11Ill1 = _vkulgpmldfj and tonumber(tostring(_vkulgpmldfj.Text):gsub(",", ""):match("/%s*(%d+)%s*XP"))
	return _dhukagcpzhjdk == _f_hvjss_xvkq
		and _1III11I11Ill1 ~= nil
		and _1III11I11Ill1 > 0
		and (tonumber(I1111I1Il11l.EXP) or 0) >= _1III11I11Ill1
end
function Hub.BattlepassStep(_force)
	if not Hub.RewardLobby() or (not _force and not Settings.AutoClaimBattlepass) then
		return
	end
	if os.clock() < (Hub.Next.EventTier or 0) then
		return
	end
	local _0x8beeb4 = Hub.EventPassData()
	if not _0x8beeb4 then
		Hub.SetStatus("Event", "Waiting for event pass data")
		return
	end
	local _hmailywk = math.clamp(math.floor(tonumber(_0x8beeb4.CurrentTier) or 0), 0, 41)
	local _0x3f27 = math.clamp(math.floor(tonumber(_0x8beeb4.NextTier) or _hmailywk + 1), 0, 41)
	for _jifgemiaguh_ = 1, math.max(_hmailywk, _0x3f27) do
		local _0x6a92 = Hub.EventTierClaimed(_0x8beeb4, _jifgemiaguh_)
		local _0x2e51 = Hub.EventTierButton(_jifgemiaguh_)
		local _0x7a3d
		if _0x2e51 then
			-- the game recomputes ClaimButton.Visible on every render pass,
			-- so it is the authoritative "this tier is claimable right now" flag
			_0x7a3d = _0x2e51.CanClaim and not _0x2e51.Claimed
		else
			_0x7a3d = _0x6a92 == false and _jifgemiaguh_ <= _hmailywk
		end
		local _0x1c8f = _0x7a3d and Hub.EventTierTried[_jifgemiaguh_]
		if _0x7a3d and (not _0x1c8f or os.clock() - _0x1c8f >= 25) then
			Hub.EventTierTried[_jifgemiaguh_] = os.clock()
			Hub.Next.EventTier = os.clock() + 2
			-- verified from Client.UI/Battlepass: BindClaimButton(..., "ClaimTier", table.pack(i), ...)
			-- -> single argument, there is no premium track on the event pass
			local _0x3f5e, _0x7a29 = Hub.Invoke("ClaimTier", _jifgemiaguh_)
			local _0x4c02 = _0x3f5e and _0x7a29 == true
			Hub.Event.LastClaim = (_0x4c02 and "Claimed event tier " or "Event tier pending ") .. _jifgemiaguh_
			Hub.SetStatus("Event", Hub.Event.LastClaim)
			Hub.EventVisual()
			return
		end
	end
	Hub.SetStatus("Event", "No claimable event tiers | tier " .. _hmailywk .. " / " .. _0x3f27)
end
function Hub.CrateHUD()
	local _0xfe6aa1b = LocalPlayer:FindFirstChild("PlayerGui")
	local _0x8116b790 = Hub.Path(_0xfe6aa1b, Hub.Event.CurrencyPath)
	local _0xc6a0 = Hub.Path(_0xfe6aa1b, "Main/Main/Inventory/InventoryFrame")
	local _0x44137a = Hub.Path(_0xc6a0, "TopButtons/UnitLimit/UnitAmount")
	local Il1IIl11l1II, _1111IIl1Il1Il
	if _0x44137a then
		Il1IIl11l1II, _1111IIl1Il1Il = tostring(_0x44137a.Text):gsub(",", ""):match("(%d+)%s*/%s*(%d+)")
	end
	local lII1IlIIIlll = _0xc6a0 and _0xc6a0:FindFirstChild("Amounts")
	if not Il1IIl11l1II and Hub.Visible(lII1IlIIIlll) then
		Il1IIl11l1II = tostring(lII1IlIIIlll.Text):gsub(",", ""):match("^%s*(%d+)%s+Units?%s*$")
	end
	local IIllI11l = _0x8116b790 and tonumber(tostring(_0x8116b790.Text):gsub(",", ""):match("^%s*(%d+)%s*$"))
	return IIllI11l, tonumber(Il1IIl11l1II), tonumber(_1111IIl1Il1Il)
end
function Hub.CrateInventory(l1l11lIIl)
	local _0x4717c73 = Hub.InventoryData
	if type(_0x4717c73) ~= "table" or type(_0x4717c73.Items) ~= "table" then
		return nil
	end
	local _1l1ll111II, _pziobf_fymc = {}, 0
	for l1l1llIl1lI1, _0x58e222 in pairs(_0x4717c73.Items) do
		if
			type(l1l1llIl1lI1) == "string"
			and type(_0x58e222) == "table"
			and _0x58e222.Type == "Crate"
			and _0x58e222.Name == l1l11lIIl
		then
			_1l1ll111II[#_1l1ll111II + 1] = l1l1llIl1lI1
		end
	end
	for _0xff03 in pairs(_0x4717c73.Towers or {}) do
		_pziobf_fymc = _pziobf_fymc + 1
	end
	table.sort(_1l1ll111II)
	local l1l11I1l1I, _0x9807d4cf, _0xde8598ce = Hub.CrateHUD()
	local III1lIll = _0xde8598ce or tonumber(_0x4717c73.InventorySpace)
	if not III1lIll or III1lIll < 1 or III1lIll % 1 ~= 0 then
		III1lIll = nil
	end
	return {
		Ids = _1l1ll111II,
		Count = #_1l1ll111II,
		Towers = math.max(_0x9807d4cf or 0, _pziobf_fymc),
		Space = III1lIll,
		Balance = l1l11I1l1I or tonumber(_0x4717c73.Legs),
	}
end
function Hub.CrateOptions()
	local _1III11lll1l = { [Hub.Event.CrateName] = true, ["Woman Crate"] = true }
	local _1lIIl1lI11 = Hub.InventoryData
	for _zqwmmntnpirs, _pdcgpyev_mal_ in pairs(_1lIIl1lI11 and _1lIIl1lI11.Items or {}) do
		if
			type(_pdcgpyev_mal_) == "table"
			and _pdcgpyev_mal_.Type == "Crate"
			and type(_pdcgpyev_mal_.Name) == "string"
		then
			_1III11lll1l[_pdcgpyev_mal_.Name] = true
		end
	end
	if type(Settings.OpenCrateName) == "string" and Settings.OpenCrateName ~= "" then
		_1III11lll1l[Settings.OpenCrateName] = true
	end
	local _tzsqtiwtlc = {}
	for _mfd_jjvs in pairs(_1III11lll1l) do
		_tzsqtiwtlc[#_tzsqtiwtlc + 1] = _mfd_jjvs
	end
	table.sort(_tzsqtiwtlc)
	return _tzsqtiwtlc
end
function Hub.CratePrice(_hcmnprlxr)
	local _dccsetlj = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), Hub.Event.ShopPath .. _hcmnprlxr .. "/Price")
	local _evrkyavbgnlml = _dccsetlj and tostring(_dccsetlj.Text) or ""
	-- the event shop prints a bare number ("1,000"), no currency word
	local III1I1IlI1Il = tonumber((_evrkyavbgnlml:gsub("[^%d]", "")))
	if III1I1IlI1Il and III1I1IlI1Il > 0 then
		return III1I1IlI1Il
	end
	return Hub.Event.Prices[_hcmnprlxr]
end
function Hub.InventorySellOptions()
	local l1l11II1I1, _0xb932, _11I111llIIl, _0x089d8 = {}, { "(select a unit)" }, {}, {}
	for _goawith, l1lllI11I111l in pairs(Hub.InventoryData and Hub.InventoryData.Towers or {}) do
		if type(l1lllI11I111l) == "table" and type(l1lllI11I111l.Name) == "string" then
			l1l11II1I1[l1lllI11I111l.Name] = (l1l11II1I1[l1lllI11I111l.Name] or 0) + 1
		end
	end
	local _0x37ef1bd = {}
	for _0x3f53063 in pairs(l1l11II1I1) do
		_0x37ef1bd[#_0x37ef1bd + 1] = _0x3f53063
	end
	table.sort(_0x37ef1bd)
	for _0x656dcce2, _lI11111llI in ipairs(_0x37ef1bd) do
		local l111l1l1 = "(x" .. l1l11II1I1[_lI11111llI] .. ") " .. _lI11111llI
		_0xb932[#_0xb932 + 1] = l111l1l1
		_11I111llIIl[l111l1l1] = _lI11111llI
		_0x089d8[_lI11111llI] = l111l1l1
	end
	return _0xb932, _11I111llIIl, _0x089d8
end
function Hub.RefreshInventorySell()
	local _banxbqq = Hub.Widgets and Hub.Widgets.InventorySellSelect
	if not _banxbqq then
		return
	end
	local l1Il11l1111, II1IIII11, I1ll11llIll = Hub.InventorySellOptions()
	Hub.InventorySellLabels = II1IIII11
	if Hub.InventorySellName and not I1ll11llIll[Hub.InventorySellName] then
		Hub.InventorySellName = nil
	end
	local _eaqoeuxvhugtk = Hub.InventorySellName or "None"
	if Hub.Widgets.InventorySellSelected and Hub.InventorySellSelectedText ~= _eaqoeuxvhugtk then
		Hub.Widgets.InventorySellSelected:SetDesc(_eaqoeuxvhugtk)
		Hub.InventorySellSelectedText = _eaqoeuxvhugtk
	end
	local lI11I1lI = table.concat(l1Il11l1111, "\000")
	if lI11I1lI == Hub.InventorySellSignature then
		return
	end
	Hub.InventorySellSignature = lI11I1lI
	Hub.InventorySellRefreshing = true
	pcall(function()
		_banxbqq:Refresh(l1Il11l1111)
		_banxbqq:Select(I1ll11llIll[Hub.InventorySellName] or "(select a unit)")
	end)
	Hub.InventorySellRefreshing = false
end
function Hub.InventorySellPlan(lI1I1l1l1lI1I, _ejrg_rkcrdr)
	local llI11lIlIIllI = Hub.InventoryData
	if type(llI11lIlIIllI) ~= "table" or type(llI11lIlIIllI.Towers) ~= "table" then
		return nil, "Waiting for your inventory"
	end
	if type(lI1I1l1l1lI1I) ~= "string" or lI1I1l1l1lI1I == "" then
		return nil, "Select a unit first"
	end
	local lI1III1l, _0xf0cbc = {}, 0
	for _0x70c0056, _gqhvezy in pairs(llI11lIlIIllI.Towers) do
		if type(_0x70c0056) == "string" and type(_gqhvezy) == "table" and _gqhvezy.Name == lI1I1l1l1lI1I then
			_0xf0cbc = _0xf0cbc + 1
			if _gqhvezy.Equipped ~= true and (tonumber(_gqhvezy.Equipped) or 0) < 1 and _gqhvezy.Locked ~= true then
				lI1III1l[#lI1III1l + 1] = _0x70c0056
			end
		end
	end
	table.sort(lI1III1l)
	local _0x7d63df73
	if _ejrg_rkcrdr == "All" then
		_0x7d63df73 = #lI1III1l
	elseif _ejrg_rkcrdr == "Half" then
		_0x7d63df73 = math.min(#lI1III1l, math.floor(_0xf0cbc / 2))
	elseif _ejrg_rkcrdr == "KeepOne" then
		_0x7d63df73 = math.min(#lI1III1l, math.max(0, _0xf0cbc - 1))
	else
		return nil, "Unknown inventory sell mode"
	end
	while #lI1III1l > _0x7d63df73 do
		lI1III1l[#lI1III1l] = nil
	end
	return lI1III1l
end
function Hub.CheckInventorySale()
	local _0x66e07815 = Hub.InventorySellPending
	if not _0x66e07815 or not Hub.InventoryData or type(Hub.InventoryData.Towers) ~= "table" then
		return
	end
	for _II1llIIlIlI1, _q_dzrchzi in ipairs(_0x66e07815.Ids) do
		if Hub.InventoryData.Towers[_q_dzrchzi] ~= nil then
			return
		end
	end
	Hub.InventorySellPending = nil
	Hub.SetStatus("InventorySell", "Sold " .. #_0x66e07815.Ids .. " " .. _0x66e07815.Name .. " | Inventory confirmed")
end
function Hub.SellInventoryUnits(_0xf1bd026)
	if not Hub.Running or game.PlaceId ~= Hub.LobbyId or Hub.Teleporting then
		return
	end
	Hub.CheckInventorySale()
	if Hub.InventorySellPending then
		Hub.SetStatus("InventorySell", "Waiting for the previous sale to confirm; no repeat request")
		return
	end
	local _0xb86e56 = Hub.InventorySellName
	local I1lIIllII, _I1l1IlI11I = Hub.InventorySellPlan(_0xb86e56, _0xf1bd026)
	if not I1lIIllII or #I1lIIllII == 0 then
		Hub.SetStatus("InventorySell", _I1l1IlI11I or "No sellable copies for this action")
		return
	end
	local _0xa56cfab = { Ids = I1lIIllII, Name = _0xb86e56 }
	Hub.InventorySellPending = _0xa56cfab
	Hub.SetStatus(
		"InventorySell",
		"Selling " .. #I1lIIllII .. " " .. _0xb86e56 .. " | Waiting for inventory confirmation"
	)
	local _xgpttrrehdwzf, _ouwwhs_ = Hub.Fire("SellPart", I1lIIllII)
	if not _xgpttrrehdwzf then
		Hub.SetStatus("InventorySell", "Sale unconfirmed: " .. tostring(_ouwwhs_) .. " | No automatic retry")
	end
	Hub.CheckInventorySale()
end
function Hub.CrateRequest(_kqofefrjov, _11IIlIllI1ll, IIll111lIlII1)
	if _kqofefrjov == "Open" then
		return Hub.Invoke("OpenCrate", _11IIlIllI1ll, IIll111lIlII1)
	end
	if _kqofefrjov ~= "Buy" then
		return false, "Unknown crate action"
	end
	local l1lI11I111Il = Hub.Remote("BuyCrate", "RemoteEvent")
	if not l1lI11I111Il or not l1lI11I111Il:IsA("RemoteEvent") then
		return false, "Missing BuyCrate RemoteEvent"
	end
	-- тот же капкан, что и в Hub.Invoke: метод отдельно от self даёт
	-- "C stack overflow", поэтому зовём внутри замыкания
	return pcall(function()
		l1lI11I111Il:FireServer(_11IIlIllI1ll, IIll111lIlII1)
	end)
end
function Hub.CrateStep()
	if not Hub.RewardLobby() then
		return
	end
	local _wkdkgfpdmcjy = Hub.CratePending
	if _wkdkgfpdmcjy then
		local lI111IlII111Il = Hub.CrateInventory(_wkdkgfpdmcjy.Name)
		if not lI111IlII111Il then
			Hub.SetStatus("Crates", "Waiting for your crate inventory")
			return
		end
		local _mwzuznmhf = _wkdkgfpdmcjy.Kind == "Buy"
				and lI111IlII111Il.Count >= _wkdkgfpdmcjy.Count + _wkdkgfpdmcjy.Amount
				and lI111IlII111Il.Balance ~= nil
				and lI111IlII111Il.Balance <= _wkdkgfpdmcjy.Balance - _wkdkgfpdmcjy.Price
			or _wkdkgfpdmcjy.Kind == "Open" and lI111IlII111Il.Count <= _wkdkgfpdmcjy.Count - _wkdkgfpdmcjy.Amount
		if _mwzuznmhf then
			Hub.CratePending = nil
			Hub.Next.Crate = os.clock() + Settings.CrateDelay
			Hub.SetStatus(
				"Crates",
				_wkdkgfpdmcjy.Kind .. " confirmed: " .. _wkdkgfpdmcjy.Amount .. " " .. _wkdkgfpdmcjy.Name
			)
		elseif os.clock() - _wkdkgfpdmcjy.At >= 15 and not _wkdkgfpdmcjy.Warned then
			_wkdkgfpdmcjy.Warned = true
			Hub.SetStatus("Crates", "Waiting for inventory confirmation; no request will be repeated")
		end
		return
	end
	if not (Settings.AutoBuyCrate or Settings.AutoOpenCrate) or os.clock() < (Hub.Next.Crate or 0) then
		return
	end
	local lI1IlI1l, _l11I11l111l, _0x4bbc60, _0x6194d4, _0x8308, _dj_lbtqlvh
	if Settings.AutoOpenCrate then
		_l11I11l111l = Settings.OpenCrateName
		_0x6194d4 = Hub.CrateInventory(_l11I11l111l)
		if _0x6194d4 and _0x6194d4.Count > 0 and _0x6194d4.Space and _0x6194d4.Towers < _0x6194d4.Space then
			_0x4bbc60 = Settings.OpenCrateAmount == 10
					and _0x6194d4.Count >= 10
					and _0x6194d4.Space - _0x6194d4.Towers >= 10
					and 10
				or 1
			lI1IlI1l = "Open"
		elseif not _0x6194d4 then
			_dj_lbtqlvh = "Waiting for your crate inventory"
		elseif _0x6194d4.Count == 0 then
			_dj_lbtqlvh = "No owned " .. tostring(_l11I11l111l)
		elseif not _0x6194d4.Space then
			_dj_lbtqlvh = "Waiting for inventory capacity from game data"
		else
			_dj_lbtqlvh = "Tower inventory full: " .. _0x6194d4.Towers .. "/" .. _0x6194d4.Space
		end
	end
	if not lI1IlI1l and Settings.AutoBuyCrate then
		_l11I11l111l, _0x4bbc60 = Hub.Event.CrateName, Settings.BuyCrateAmount
		_0x6194d4 = Hub.CrateInventory(_l11I11l111l)
		local lIIll1ll = Hub.CratePrice(_0x4bbc60)
		if _0x6194d4 and lIIll1ll and _0x6194d4.Balance and _0x6194d4.Balance >= lIIll1ll then
			lI1IlI1l, _0x8308 = "Buy", lIIll1ll
		elseif not _0x6194d4 then
			_dj_lbtqlvh = "Waiting for your crate inventory"
		elseif not lIIll1ll then
			_dj_lbtqlvh = "Waiting for the event shop price; open Event Shop once"
		elseif not _0x6194d4.Balance then
			_dj_lbtqlvh = "Waiting for your " .. Hub.Event.CurrencyName .. " balance"
		else
			_dj_lbtqlvh = "Need " .. lIIll1ll .. " " .. Hub.Event.CurrencyName .. " | Available: " .. _0x6194d4.Balance
		end
	end
	if not lI1IlI1l then
		Hub.SetStatus("Crates", _dj_lbtqlvh or "Waiting for an available crate")
		return
	end
	_wkdkgfpdmcjy = {
		Kind = lI1IlI1l,
		Name = _l11I11l111l,
		Amount = _0x4bbc60,
		Count = _0x6194d4.Count,
		Balance = _0x6194d4.Balance,
		Price = _0x8308,
		At = os.clock(),
	}
	Hub.CratePending = _wkdkgfpdmcjy
	Hub.Next.Crate = os.clock() + math.max(2, Settings.CrateDelay)
	local _gkqaviap, IlIl1I11lIl =
		Hub.CrateRequest(lI1IlI1l, lI1IlI1l == "Buy" and _l11I11l111l or _0x6194d4.Ids[1], _0x4bbc60)
	Hub.Next.Crate = os.clock() + math.max(2, Settings.CrateDelay)
	_wkdkgfpdmcjy.Warned = not _gkqaviap or IlIl1I11lIl == false
	Hub.SetStatus(
		"Crates",
		_wkdkgfpdmcjy.Warned
				and lI1IlI1l .. " request unconfirmed: " .. tostring(IlIl1I11lIl):sub(1, 180) .. " | Waiting for inventory"
			or lI1IlI1l .. " sent; waiting for inventory confirmation"
	)
end
function Hub.GUI(_qfsbbpuzmbxrc)
	return Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), "GameUI/" .. _qfsbbpuzmbxrc)
end
function Hub.Visible(l1l1IIl1lllI)
	if not l1l1IIl1lllI then
		return false
	end
	while l1l1IIl1lllI do
		if l1l1IIl1lllI:IsA("GuiObject") and not l1l1IIl1lllI.Visible then
			return false
		end
		if l1l1IIl1lllI:IsA("ScreenGui") and not l1l1IIl1lllI.Enabled then
			return false
		end
		l1l1IIl1lllI = l1l1IIl1lllI.Parent
	end
	return true
end
function Hub.Final()
	return Hub.Visible(Hub.GUI("FinalUI/Content/Lobby"))
		or Hub.Visible(Hub.GUI("FinalUI/Content/PlayAgain"))
		or Hub.Visible(Hub.GUI("FinalUI/Content/Vote/Time"))
end
function Hub.Wave()
	local _0xecf3a4 = tostring(game.PlaceId) .. "/" .. tostring(game.JobId)
	if Hub.WaveSessionKey ~= _0xecf3a4 then
		Hub.WaveSessionKey = _0xecf3a4
		Hub.ObservedWave = 0
		Hub.WaveStartedGame = nil
		Hub.WaveStartTimes = {}
	end
	local _w_a_koyd = Hub.GUI("Stats/Wave")
	local _canzlxqya = _w_a_koyd and tonumber(_w_a_koyd.Text:match("[Ww]ave%s+(%d+)"))
	if _canzlxqya then
		if _canzlxqya > (Hub.ObservedWave or 0) then
			Hub.WaveStartedGame = Hub.GameClock()
			Hub.WaveStartTimes = Hub.WaveStartTimes or {}
			Hub.WaveStartTimes[_canzlxqya] = Hub.WaveStartedGame
		end
		Hub.ObservedWave = math.max(Hub.ObservedWave or 0, _canzlxqya)
	end
	return Hub.ObservedWave or 0
end
function Hub.Active()
	local _lIlIIlI1l = Hub.GUI("Stats/Wave")
	return game.PlaceId == Hub.MatchId
		and not Hub.SoloReturning
		and not Hub.FinalSeen
		and _lIlIIlI1l
		and Hub.Visible(_lIlIIlI1l)
		and not Hub.Final()
		and not _lIlIIlI1l.Text:lower():find("voting", 1, true)
end
function Hub.Cash()
	local _1111IIlIIIIl = Hub.Path(LocalPlayer, "leaderstats/Money")
	if _1111IIlIIIIl and _1111IIlIIIIl:IsA("ValueBase") then
		return tonumber(_1111IIlIIIIl.Value) or 0
	end
	local Ill1IlIIl = Hub.GUI("Stats/OtherUI/Money/Title")
	if Ill1IlIIl then
		local _0xdff771 = Ill1IlIIl.Text:gsub(",", "")
		return tonumber(_0xdff771:match("[%d%.]+")) or 0
	end
	return 0
end
function Hub.CurrentMap()
	local _0xfb057 = Workspace:FindFirstChild("Game")
	for _sjxmmbg, III11l1I111II in ipairs({ "Map", "MapName" }) do
		local _fyqdytsatm = _0xfb057 and _0xfb057:GetAttribute(III11l1I111II)
		if type(_fyqdytsatm) == "string" then
			return _fyqdytsatm
		end
	end
	local _0x774a873d = _0xfb057 and _0xfb057:FindFirstChild("Waypoints")
	if _0x774a873d then
		local _wuzvbxzarco = _0x774a873d:GetChildren()
		table.sort(_wuzvbxzarco, function(Il1II1II, _mzlfghfex)
			return Il1II1II.Name < _mzlfghfex.Name
		end)
		local _0x6fef = {}
		for _qgsikhtpohgs, _0xe0f5d in ipairs(_wuzvbxzarco) do
			if _0xe0f5d:IsA("BasePart") then
				local IIIIIlIll = _0xe0f5d.Position
				table.insert(
					_0x6fef,
					string.format("%s:%.1f,%.1f,%.1f", _0xe0f5d.Name, IIIIIlIll.X, IIIIIlIll.Y, IIIIIlIll.Z)
				)
			end
		end
		if #_0x6fef > 0 then
			return table.concat(_0x6fef, ";")
		end
	end
	return nil
end
function Hub.AdaptMacroMap(l1111lI1lI, _zfbaglsmzwkk)
	return l1111lI1lI
end
function Hub.CaptureLobbyMap()
	if game.PlaceId ~= Hub.LobbyId then
		return
	end
	local _kifaffm = Workspace:FindFirstChild("Elevators")
	local l1l111II111 = Hub.Elevator and _kifaffm and _kifaffm:FindFirstChild(Hub.Elevator)
	local _0x448f = l1l111II111 and l1l111II111:GetAttribute("Map")
	if type(_0x448f) ~= "string" or _0x448f == "" then
		local I11l11I11l = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), "ElevatorGui/QueueFrame/MapName")
		if I11l11I11l and Hub.Visible(I11l11I11l) then
			_0x448f = I11l11I11l.Text
		end
	end
	if type(_0x448f) == "string" and _0x448f ~= "" and not _0x448f:find("?", 1, true) then
		Settings.LastJoinedMap, Settings.LastJoinedMapAt = _0x448f, os.time()
		if Hub.FS then
			Hub.Write(Hub.SettingsFile, Settings)
		else
			Hub.SaveSettings()
		end
	end
end
function Hub.CurrentMapName()
	local IIlIlIlIl111I = Workspace:FindFirstChild("Game")
	for l11IIlII, I1II1llIlIll in ipairs({ "MapName", "Map" }) do
		local _0xb05e9a8 = IIlIlIlIl111I and IIlIlIlIl111I:GetAttribute(I1II1llIlIll)
		local II11lIIll11 = IIlIlIlIl111I and IIlIlIlIl111I:FindFirstChild(I1II1llIlIll)
		if type(_0xb05e9a8) ~= "string" and II11lIIll11 and II11lIIll11:IsA("StringValue") then
			_0xb05e9a8 = II11lIIll11.Value
		end
		if type(_0xb05e9a8) == "string" and _0xb05e9a8 ~= "" and not _0xb05e9a8:find("?", 1, true) then
			return _0xb05e9a8, "Match"
		end
	end
	local _wdatehnipt = Hub.GUI("FinalUI/Content/Map")
	local _kppxzlo = _wdatehnipt and _wdatehnipt.Text and _wdatehnipt.Text:gsub("^%s*Map:%s*", "")
	if type(_kppxzlo) == "string" and _kppxzlo ~= "" and not _kppxzlo:find("?", 1, true) then
		return _kppxzlo, "MatchUI"
	end
	if
		type(Settings.LastJoinedMap) == "string"
		and Settings.LastJoinedMap ~= ""
		and os.time() - (tonumber(Settings.LastJoinedMapAt) or 0) >= 0
		and os.time() - (tonumber(Settings.LastJoinedMapAt) or 0) < 600
	then
		Hub.MatchMapNameCache = Settings.LastJoinedMap
	end
	if Hub.MatchMapNameCache then
		return Hub.MatchMapNameCache, "Elevator"
	end
end
function Hub.DifficultyId()
	if Settings.Difficulty == "Halloween Easy" then
		return "HalloweenEasy"
	end
	if Settings.Difficulty == "Halloween Hard" then
		return "HalloweenHard"
	end
	return Settings.Difficulty
end
function Hub.DifficultyVoteButton()
	local _1ll1l1II = Hub.DifficultyId()
	local _pxnot_gbktza = (_1ll1l1II == "HalloweenEasy" or _1ll1l1II == "HalloweenHard") and "HalloweenMode/"
		or "MainFrame/"
	return Hub.GUI("GamemodeVoting/" .. _pxnot_gbktza .. _1ll1l1II .. "/Vote/Vote")
end
function Hub.Own(_0x6537f9c0)
	return type(_0x6537f9c0) == "table" and tonumber(_0x6537f9c0.OwnerUserId) == LocalPlayer.UserId
end
function Hub.Position(_ptesyidvol)
	if typeof(_ptesyidvol.PlacementPos) == "Vector3" then
		return _ptesyidvol.PlacementPos
	end
	if typeof(_ptesyidvol.HomePos) == "Vector3" then
		return _ptesyidvol.HomePos
	end
	if typeof(_ptesyidvol.HomeCFrame) == "CFrame" then
		return _ptesyidvol.HomeCFrame.Position
	end
	if typeof(_ptesyidvol.Pos) == "Vector3" then
		return _ptesyidvol.Pos
	end
	if typeof(_ptesyidvol.CFrame) == "CFrame" then
		return _ptesyidvol.CFrame.Position
	end
	local _0xad99c374 = Hub.Path(Workspace, "Game/Towers/" .. tostring(_ptesyidvol.Id))
	return _0xad99c374 and _0xad99c374:IsA("Model") and _0xad99c374:GetPivot().Position or nil
end
function Hub.Owned()
	local _yqr_oejvxm = {}
	for _gonukgdvlu, _0x7691cf in pairs(Hub.Towers) do
		if Hub.Own(_0x7691cf) then
			table.insert(_yqr_oejvxm, _0x7691cf)
		end
	end
	table.sort(_yqr_oejvxm, function(_I1Il1llI1lI, _xjqcsyixy)
		return tostring(_I1Il1llI1lI.Id) < tostring(_xjqcsyixy.Id)
	end)
	return _yqr_oejvxm
end
function Hub.IsFarm(_0x9a11ce)
	return Hub.Own(_0x9a11ce) and type(_0x9a11ce.Stats) == "table" and (tonumber(_0x9a11ce.Stats.CashPerWave) or 0) > 0
end
function Hub.SellFarmStep()
	if not Settings.AutoSellFarm then
		Hub.FarmSell = nil
		return
	end
	if not Hub.Active() or Hub.FinalSeen or Hub.SoloReturning or Hub.Wave() < Settings.SellFarmWave then
		return
	end
	local Il11IlIl1I1I1I = os.clock()
	local _0xcff28a49 = Hub.FarmSell
	if not _0xcff28a49 then
		_0xcff28a49 =
			{ Queue = {}, Index = 1, Pending = {}, Attempted = {}, Retries = {}, NextAt = Il11IlIl1I1I1I, Sold = 0 }
		Hub.FarmSell = _0xcff28a49
	end
	local function _0x3545a54()
		local _0xe3af0efd = false
		for _gfrobfixszeos, _0xec43e in ipairs(Hub.Owned()) do
			if Hub.IsFarm(_0xec43e) and not _0xcff28a49.Attempted[_0xec43e.Id] then
				_0xcff28a49.Attempted[_0xec43e.Id] = true
				table.insert(_0xcff28a49.Queue, _0xec43e.Id)
				_0xe3af0efd = true
			end
		end
		return _0xe3af0efd
	end
	if _0x3545a54() then
		_0xcff28a49.Done = nil
	end
	if _0xcff28a49.Done then
		return
	end
	if _0xcff28a49.Index > #_0xcff28a49.Queue and not next(_0xcff28a49.Pending) then
		Hub.FarmSell = nil
		return
	end
	local IIII11I1I1I = false
	for _bfjtsytdvowo, ll1111II in pairs(_0xcff28a49.Pending) do
		if not Hub.Towers[_bfjtsytdvowo] then
			_0xcff28a49.Pending[_bfjtsytdvowo] = nil
			_0xcff28a49.Sold = _0xcff28a49.Sold + 1
		elseif Il11IlIl1I1I1I >= ll1111II then
			_0xcff28a49.Pending[_bfjtsytdvowo] = nil
			_0xcff28a49.Retries = _0xcff28a49.Retries or {}
			local _elywvrjqoxjw = (_0xcff28a49.Retries[_bfjtsytdvowo] or 0) + 1
			_0xcff28a49.Retries[_bfjtsytdvowo] = _elywvrjqoxjw
			if _elywvrjqoxjw <= 3 and Hub.IsFarm(Hub.Towers[_bfjtsytdvowo]) then
				_0xcff28a49.Done = nil
				table.insert(_0xcff28a49.Queue, _bfjtsytdvowo)
			else
				_0xcff28a49.Unconfirmed = (_0xcff28a49.Unconfirmed or 0) + 1
			end
		else
			IIII11I1I1I = true
		end
	end
	if Il11IlIl1I1I1I < _0xcff28a49.NextAt or Hub.NextMacroUpgradeAt and Il11IlIl1I1I1I < Hub.NextMacroUpgradeAt then
		return
	end
	local _0x11dc = _0xcff28a49.Queue[_0xcff28a49.Index]
	if _0x11dc then
		_0xcff28a49.Index = _0xcff28a49.Index + 1
		local _ynsoqhjdou = Hub.Towers[_0x11dc]
		if Hub.IsFarm(_ynsoqhjdou) then
			local ll1II1lIl1 = math.max(tonumber(Settings.SellFarmDelay) or 0.1, 0.35)
			_0xcff28a49.NextAt = Il11IlIl1I1I1I + ll1II1lIl1
			Hub.NextMacroUpgradeAt = Il11IlIl1I1I1I + 0.35
			_0xcff28a49.Pending[_0x11dc] = Il11IlIl1I1I1I + 2.5
			Hub.FarmSellThreads = Hub.FarmSellThreads or setmetatable({}, { __mode = "k" })
			local _0x699172 = coroutine.running()
			local _lIlllII1l1 = Hub.FarmSellThreads[_0x699172]
			Hub.FarmSellThreads[_0x699172] = true
			local _vsrwuxla, _I1lIlIIII111 = pcall(Hub.Fire, "TowerSell", { Id = _0x11dc })
			Hub.FarmSellThreads[_0x699172] = _lIlllII1l1
			if not _vsrwuxla or not _I1lIlIIII111 then
				_0xcff28a49.Pending[_0x11dc] = nil
				_0xcff28a49.Unconfirmed = (_0xcff28a49.Unconfirmed or 0) + 1
			end
		end
	elseif not IIII11I1I1I then
		if _0x3545a54() then
			_0xcff28a49.Done = nil
		else
			_0xcff28a49.Done = true
			Hub.SetStatus(
				"FarmSell",
				string.format("Farm sale: %d confirmed, %d unconfirmed", _0xcff28a49.Sold, _0xcff28a49.Unconfirmed or 0)
			)
		end
	end
end
function Hub.Learn(_lvfdtxy_vwx)
	if Hub.Own(_lvfdtxy_vwx) and type(_lvfdtxy_vwx.UnitId) == "string" and type(_lvfdtxy_vwx.Name) == "string" then
		local _0x0c1b = Hub.Units[_lvfdtxy_vwx.UnitId] or {}
		_0x0c1b.Name, _0x0c1b.Id = _lvfdtxy_vwx.Name, _lvfdtxy_vwx.UnitId
		Hub.Units[_lvfdtxy_vwx.UnitId] = _0x0c1b
		local _ijdsoa_tf = tonumber(_lvfdtxy_vwx.Stats and _lvfdtxy_vwx.Stats.Price)
		if _ijdsoa_tf and _ijdsoa_tf > 0 and tonumber(_lvfdtxy_vwx.Level) then
			Hub.KnownCosts[_lvfdtxy_vwx.Name] = Hub.KnownCosts[_lvfdtxy_vwx.Name] or {}
			Hub.KnownCosts[_lvfdtxy_vwx.Name][tonumber(_lvfdtxy_vwx.Level)] = _ijdsoa_tf
		end
	end
end
function Hub.Inventory(_0x8792e40a)
	if type(_0x8792e40a) ~= "table" or type(_0x8792e40a.Towers) ~= "table" then
		return
	end
	Hub.InventoryData = _0x8792e40a
	if Hub.CheckInventorySale then
		Hub.CheckInventorySale()
	end
	if Hub.RefreshInventorySell then
		Hub.RefreshInventorySell()
	end
	for IllIIIlI11Il, _0x08c5b in pairs(Hub.Units) do
		_0x08c5b.Equipped = 0
	end
	for _0xa187f67d, _I1llIIllIl in pairs(_0x8792e40a.Towers) do
		if type(_I1llIIllIl) == "table" and type(_I1llIIllIl.Name) == "string" then
			Hub.Units[tostring(_0xa187f67d)] =
				{ Id = tostring(_0xa187f67d), Name = _I1llIIllIl.Name, Equipped = tonumber(_I1llIIllIl.Equipped) or 0 }
		end
	end
end
function Hub.ReadLocalReplica(_tgvfc_gukzuz, __uqgvfozddkm, _arhpzwcfxpjfl)
	if type(_tgvfc_gukzuz) ~= "table" then
		return false
	end
	local _yfuffoe, _qssgloehy = rawget(_tgvfc_gukzuz, "Tags"), rawget(_tgvfc_gukzuz, "Data")
	local _tsdfpskyopt = rawget(_tgvfc_gukzuz, "Id")
	if type(_yfuffoe) ~= "table" or type(_qssgloehy) ~= "table" then
		_yfuffoe, _qssgloehy = rawget(_tgvfc_gukzuz, 2), rawget(_tgvfc_gukzuz, 3)
		_tsdfpskyopt = tonumber(_arhpzwcfxpjfl) and _arhpzwcfxpjfl or nil
	end
	local _0x8d0371e = type(_yfuffoe) == "table" and rawget(_yfuffoe, "UserId")
	if _0x8d0371e == nil and type(_yfuffoe) == "table" then
		_0x8d0371e = rawget(_yfuffoe, 1)
	end
	if
		type(_yfuffoe) ~= "table"
		or tonumber(_0x8d0371e) ~= LocalPlayer.UserId
		or type(_qssgloehy) ~= "table"
		or type(rawget(_qssgloehy, "Towers")) ~= "table"
	then
		return false
	end
	Hub.Inventory(_qssgloehy)
	if _tsdfpskyopt ~= nil then
		Hub.ReplicaId = _tsdfpskyopt
	end
	Hub.LoadoutSource = __uqgvfozddkm
	return true
end
function Hub.RecoverLoadout(_rrbculgiqgok, IIl1I1II)
	local _jlvhqgou, II1Il11I11IIlI, _0x3fae, _aykhmjgto = {}, 0, 0, os.clock()
	local function _oamazeaknt(_lI1IIl1111, _nxmhhdvsow, _l1lllI1IllI, _0xce0f4dc)
		local _0xec1e8 = type(_lI1IIl1111)
		if
			_0xec1e8 ~= "table" and _0xec1e8 ~= "function"
			or _jlvhqgou[_lI1IIl1111]
			or _nxmhhdvsow > 6
			or II1Il11I11IIlI >= 4096
			or _0x3fae >= 20000
			or not Hub.Running
		then
			return false
		end
		_jlvhqgou[_lI1IIl1111] = true
		II1Il11I11IIlI = II1Il11I11IIlI + 1
		if IIl1I1II and os.clock() - _aykhmjgto >= 0.002 then
			task.wait()
			_aykhmjgto = os.clock()
		end
		if _0xec1e8 == "table" then
			if Hub.ReadLocalReplica(_lI1IIl1111, _l1lllI1IllI, _0xce0f4dc) then
				return true
			end
			for IIll1I1I11l, _0xb2e6 in next, _lI1IIl1111 do
				_0x3fae = _0x3fae + 1
				if _0x3fae >= 20000 then
					break
				end
				if _oamazeaknt(_0xb2e6, _nxmhhdvsow + 1, _l1lllI1IllI, IIll1I1I11l) then
					return true
				end
			end
		else
			local _0x6ccde1e1 = getupvalues or debug and debug.getupvalues
			if type(_0x6ccde1e1) == "function" then
				local _iegejxht_wko, _iqehdptc_e = pcall(_0x6ccde1e1, _lI1IIl1111)
				if
					_iegejxht_wko
					and type(_iqehdptc_e) == "table"
					and _oamazeaknt(_iqehdptc_e, _nxmhhdvsow + 1, _l1lllI1IllI)
				then
					return true
				end
			else
				local _gldrjzdnyomlb = getupvalue or debug and debug.getupvalue
				if type(_gldrjzdnyomlb) == "function" then
					for _djxutkz = 1, 64 do
						local _hvnbman_ihhj, _zfvhicbyny, _futxibol = pcall(_gldrjzdnyomlb, _lI1IIl1111, _djxutkz)
						if not _hvnbman_ihhj or _zfvhicbyny == nil then
							break
						end
						local _l1111lI = _futxibol ~= nil and _futxibol or _zfvhicbyny
						if _oamazeaknt(_l1111lI, _nxmhhdvsow + 1, _l1lllI1IllI) then
							return true
						end
					end
				end
			end
		end
		return false
	end
	if type(getloadedmodules) == "function" then
		local _0xd8b2, _vstnnjmg = pcall(getloadedmodules)
		if _0xd8b2 and type(_vstnnjmg) == "table" then
			for IlI1lII1Il, Il1I111lllI1 in pairs(_vstnnjmg) do
				pcall(function()
					local _0x2019fd1a = Il1I111lllI1.Name:lower()
					if
						_0x2019fd1a:find("replica", 1, true)
						or _0x2019fd1a:find("playerdata", 1, true)
						or _0x2019fd1a:find("inventory", 1, true)
						or _0x2019fd1a == "ui"
						or _0x2019fd1a == "replication"
					then
						local _fjfld_lnck, _1l1llI1l1 = pcall(require, Il1I111lllI1)
						if _fjfld_lnck then
							_oamazeaknt(_1l1llI1l1, 0, "loaded client module")
						end
					end
				end)
				if Hub.InventoryData then
					return true
				end
			end
		end
	end
	local _prmr_ki = Hub.Remote("Replication")
	if _prmr_ki and type(getconnections) == "function" then
		local _ymjwnrhey, _0x768fad1a = pcall(getconnections, _prmr_ki.OnClientEvent)
		if _ymjwnrhey and type(_0x768fad1a) == "table" then
			_jlvhqgou, II1Il11I11IIlI, _0x3fae = {}, 0, 0
			for _meozpsiexi, _gwkbzirupy in pairs(_0x768fad1a) do
				pcall(function()
					_oamazeaknt(_gwkbzirupy.Function, 0, "network replication callback")
				end)
				if Hub.InventoryData then
					return true
				end
			end
		end
	end
	_jlvhqgou, II1Il11I11IIlI, _0x3fae = {}, 0, 0
	if type(_rrbculgiqgok) == "table" then
		for _vivdivqfqv, Ill1ll1IIIII in pairs(_rrbculgiqgok) do
			if type(Ill1ll1IIIII) == "function" and _oamazeaknt(Ill1ll1IIIII, 0, "GC function replica") then
				return true
			end
			if II1Il11I11IIlI >= 4096 or _0x3fae >= 20000 then
				break
			end
		end
	end
	_jlvhqgou, II1Il11I11IIlI, _0x3fae = {}, 0, 0
	local __suedctmbd = TweenService:FindFirstChild("RemoteEvents")
	if __suedctmbd and type(getconnections) == "function" then
		for _ueytjcskzhn, _nooynoine in ipairs({ "ReplicaCreate", "ReplicaSet" }) do
			local _kewacmyji = __suedctmbd:FindFirstChild(_nooynoine)
			if _kewacmyji then
				local _ythvzldsp, _0xd6de = pcall(getconnections, _kewacmyji.OnClientEvent)
				if _ythvzldsp and type(_0xd6de) == "table" then
					for _bendducwtm, _0x8c8a5 in pairs(_0xd6de) do
						pcall(function()
							_oamazeaknt(_0x8c8a5.Function, 0, "replica callback")
						end)
						if Hub.InventoryData then
							return true
						end
					end
				end
			end
		end
	end
	_jlvhqgou, II1Il11I11IIlI, _0x3fae = {}, 0, 0
	if type(_rrbculgiqgok) == "table" then
		for _p_znho_oermeu, I1IllI1lllIl in pairs(_rrbculgiqgok) do
			if type(I1IllI1lllIl) == "table" and _oamazeaknt(I1IllI1lllIl, 0, "nested GC replica") then
				return true
			end
			if II1Il11I11IIlI >= 4096 or _0x3fae >= 20000 then
				break
			end
		end
	end
	return Hub.InventoryData ~= nil
end
function Hub.Hydrate(_0x11186ce9)
	local l1III1I1lI1I11, _0x66f8 = false, nil
	if type(getgc) == "function" then
		l1III1I1lI1I11, _0x66f8 = pcall(getgc, true)
	end
	Hub.LoadoutGC = l1III1I1lI1I11 and type(_0x66f8) == "table" and "available" or "unavailable"
	if type(_0x66f8) ~= "table" then
		_0x66f8 = {}
	end
	local l1lIlI1l1III = os.clock()
	for _0x17b0f, IlI11IllIl in pairs(_0x66f8) do
		if _0x11186ce9 then
			if not Hub.Running then
				return
			end
			if os.clock() - l1lIlI1l1III >= 0.002 then
				task.wait()
				l1lIlI1l1III = os.clock()
			end
		end
		if type(IlI11IllIl) == "table" then
			Hub.ReadLocalReplica(IlI11IllIl, "GC replica")
			if
				rawget(IlI11IllIl, "OwnerUserId") == LocalPlayer.UserId
				and type(rawget(IlI11IllIl, "Id")) == "string"
				and type(rawget(IlI11IllIl, "Name")) == "string"
				and rawget(IlI11IllIl, "CFrame")
			then
				local _sizsqsst = rawget(IlI11IllIl, "Id")
				if Hub.Path(Workspace, "Game/Towers/" .. _sizsqsst) then
					local _imhxcht_y = Hub.Towers[_sizsqsst] or {}
					for _rtkazmadsw, _utc_raobemwm in pairs(IlI11IllIl) do
						_imhxcht_y[_rtkazmadsw] = _utc_raobemwm
					end
					Hub.Towers[_sizsqsst] = _imhxcht_y
					Hub.Learn(_imhxcht_y)
				end
			end
		end
	end
	if not Hub.InventoryData then
		Hub.RecoverLoadout(_0x66f8, _0x11186ce9)
	end
	return l1III1I1lI1I11 and type(_0x66f8) == "table"
end
function Hub.Equipped()
	if Hub.InventoryData then
		Hub.Inventory(Hub.InventoryData)
	end
	local _0xb6ea = {}
	for _okscttfbctuix, IlllllII1lIlIl in pairs(Hub.Units) do
		if (tonumber(IlllllII1lIlIl.Equipped) or 0) > 0 then
			table.insert(_0xb6ea, IlllllII1lIlIl)
		end
	end
	table.sort(_0xb6ea, function(lIlI1l1IlI11II, _0x1c80)
		return lIlI1l1IlI11II.Equipped < _0x1c80.Equipped
	end)
	return _0xb6ea
end
function Hub.ResolveUnit(_yofmwu_ucp, _lIll1I111)
	local _qifvpq_sxicc = Hub.Equipped()
	for _0x65995, _0xf73e4f in ipairs(_qifvpq_sxicc) do
		if _0xf73e4f.Id == _yofmwu_ucp.UnitId and _0xf73e4f.Name == _yofmwu_ucp.Name then
			return _0xf73e4f.Id
		end
	end
	local _0xe542415, IIIll1l1lll1l = nil, 0
	for _lll1ll11, _0x56dec in ipairs(_qifvpq_sxicc) do
		if _0x56dec.Name == _yofmwu_ucp.Name then
			_0xe542415 = _0x56dec.Id
			IIIll1l1lll1l = IIIll1l1lll1l + 1
		end
	end
	if IIIll1l1lll1l == 1 then
		return _0xe542415
	end
	if IIIll1l1lll1l > 1 then
		return nil, "Multiple equipped copies match " .. _yofmwu_ucp.Name
	end
	if
		not Hub.InventoryData
		and #_qifvpq_sxicc == 0
		and Hub.Units[_yofmwu_ucp.UnitId]
		and Hub.Units[_yofmwu_ucp.UnitId].Name == _yofmwu_ucp.Name
	then
		return _yofmwu_ucp.UnitId
	end
	if not Hub.InventoryData and #_qifvpq_sxicc == 0 then
		if _lIll1I111 ~= nil and tonumber(_lIll1I111) ~= LocalPlayer.UserId then
			return nil, "Macro belongs to another account; local equipped loadout is required"
		end
		local _0xd17d6 = _yofmwu_ucp.UnitId
		if
			type(_0xd17d6) == "string"
			and #_0xd17d6 == 36
			and _0xd17d6:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$")
		then
			return _0xd17d6, "Recorded UUID; awaiting server placement confirmation"
		end
	end
	return nil
end
function Hub.CheckMacroLoadout(_1111I1l)
	if not Hub.InventoryData then
		return true
	end
	local _0x8eebb5, lI1llIlII11l, _0x675922 = {}, {}, {}
	for _tkd_spzctxkig, _0x1ed5 in ipairs(Hub.Equipped()) do
		_0x8eebb5[_0x1ed5.Name] = true
	end
	for _llll1l1I1l, _vqxqrdk_vnzk in ipairs(_1111I1l.Actions) do
		if
			_vqxqrdk_vnzk.Kind == "Place"
			and not _0x8eebb5[_vqxqrdk_vnzk.Name]
			and not _0x675922[_vqxqrdk_vnzk.Name]
		then
			_0x675922[_vqxqrdk_vnzk.Name] = true
			lI1llIlII11l[#lI1llIlII11l + 1] = _vqxqrdk_vnzk.Name
		end
	end
	if #lI1llIlII11l > 0 then
		table.sort(lI1llIlII11l)
		return false, "Equip required towers before playback: " .. table.concat(lI1llIlII11l, ", ")
	end
	return true
end
function Hub.WaitForUnit(_IlII1l11l11, _mmnhcvxac, _azosz_uj)
	local _I1l1I11Il1I1l, _0xc6d2f = Hub.ResolveUnit(_IlII1l11l11, _azosz_uj)
	if _I1l1I11Il1I1l then
		return _I1l1I11Il1I1l
	end
	local _0x57f201 = 0
	local IIIlll1I, ll11I11ll1Il = Hub.WaitUntil(function()
		if os.clock() >= _0x57f201 then
			_0x57f201 = os.clock() + 2
			Hub.Hydrate(true)
		end
		_I1l1I11Il1I1l, _0xc6d2f = Hub.ResolveUnit(_IlII1l11l11, _azosz_uj)
		return _I1l1I11Il1I1l ~= nil
	end, 15, _mmnhcvxac)
	if IIIlll1I and Hub.Running and Hub.Playing and Hub.Serial == _mmnhcvxac and Hub.Active() then
		return _I1l1I11Il1I1l
	end
	if IIIlll1I then
		return nil, "Cancelled / match ended"
	end
	if ll11I11ll1Il == "Cancelled / match ended" then
		return nil, ll11I11ll1Il
	end
	return nil,
		_0xc6d2f
			or (
				Hub.InventoryData and "Recorded unit is not equipped: " .. tostring(_IlII1l11l11.Name)
				or "Cannot read local equipped loadout on this executor (GC "
					.. tostring(Hub.LoadoutGC)
					.. "); no placement sent. Re-equip a unit to refresh the local replica."
			)
end
function Hub.Profiles()
	local _vwssxbj = {}
	if Hub.FS then
		local IlllI11l, _0x21489 = pcall(listfiles, Hub.Folder)
		if IlllI11l then
			for _1Il1l1ll11I1I, _IllIIlllIll1l in ipairs(_0x21489) do
				local _raybmchf = _IllIIlllIll1l:match("([^/\\]+)%.json$")
				if _raybmchf and _raybmchf ~= "Settings" then
					table.insert(_vwssxbj, _raybmchf)
				end
			end
		end
	end
	table.sort(_vwssxbj)
	return #_vwssxbj > 0 and _vwssxbj or { "(none)" }
end
function Hub.RefreshProfiles()
	local _hpqffldphpa = Hub.Widgets.Profiles
	if _hpqffldphpa then
		Hub.Refreshing = true
		pcall(function()
			_hpqffldphpa:Refresh(Hub.Profiles())
			if Settings.Profile ~= "" then
				_hpqffldphpa:Select(Settings.Profile)
			end
		end)
		Hub.Refreshing = false
	end
end
function Hub.ValidProfile(_11l1IlI)
	if
		type(_11l1IlI) ~= "table"
		or _11l1IlI.Game ~= "CameraTD"
		or _11l1IlI.Version ~= 1
		or type(_11l1IlI.Actions) ~= "table"
	then
		return false
	end
	if _11l1IlI.ActionCount ~= #_11l1IlI.Actions then
		return false
	end
	local _0x25b6a3 = {}
	for _f_phkilwfnfou, __aobydb in ipairs(_11l1IlI.Actions) do
		if
			type(__aobydb) ~= "table"
			or not table.find({ "Place", "Upgrade", "Target", "Sell", "Skip", "Relocate" }, __aobydb.Kind)
			or __aobydb.Kind ~= "Skip" and type(__aobydb.Key) ~= "string"
			or type(__aobydb.Time) ~= "number"
			or __aobydb.Time < 0
			or type(__aobydb.Wave) ~= "number"
			or __aobydb.Wave < 0
		then
			return false
		end
		if __aobydb.Kind == "Place" then
			if
				_0x25b6a3[__aobydb.Key]
				or type(__aobydb.Name) ~= "string"
				or type(__aobydb.UnitId) ~= "string"
				or type(__aobydb.CFrame) ~= "table"
				or #__aobydb.CFrame ~= 12
			then
				return false
			end
			for _0x4b69, _0x83d8c in ipairs(__aobydb.CFrame) do
				if type(_0x83d8c) ~= "number" or _0x83d8c ~= _0x83d8c or math.abs(_0x83d8c) == math.huge then
					return false
				end
			end
			if __aobydb.Pos ~= nil then
				if type(__aobydb.Pos) ~= "table" or #__aobydb.Pos ~= 3 then
					return false
				end
				for _0x6577 = 1, 3 do
					local _brpcdsyvq = __aobydb.Pos[_0x6577]
					if
						type(_brpcdsyvq) ~= "number"
						or _brpcdsyvq ~= _brpcdsyvq
						or math.abs(_brpcdsyvq) == math.huge
					then
						return false
					end
				end
			end
			_0x25b6a3[__aobydb.Key] = true
		elseif __aobydb.Kind == "Skip" then
			if
				__aobydb.WaveTime ~= nil
				and (
					type(__aobydb.WaveTime) ~= "number"
					or __aobydb.WaveTime ~= __aobydb.WaveTime
					or __aobydb.WaveTime < 0
					or __aobydb.WaveTime == math.huge
				)
			then
				return false
			end
			if __aobydb.Wave < 1 then
				return false
			end
		elseif not _0x25b6a3[__aobydb.Key] then
			return false
		end
		if __aobydb.Kind == "Upgrade" and (type(__aobydb.Level) ~= "number" or __aobydb.Level < 2) then
			return false
		end
		if
			__aobydb.WaveTime ~= nil
			and (
				type(__aobydb.WaveTime) ~= "number"
				or __aobydb.WaveTime ~= __aobydb.WaveTime
				or __aobydb.WaveTime < 0
				or __aobydb.WaveTime == math.huge
			)
		then
			return false
		end
		if __aobydb.Kind == "Relocate" then
			if
				type(__aobydb.CFrame) ~= "table"
				or #__aobydb.CFrame ~= 12
				or type(__aobydb.Cost) ~= "number"
				or __aobydb.Cost <= 0
				or __aobydb.Cost ~= __aobydb.Cost
				or __aobydb.Cost == math.huge
			then
				return false
			end
			for llI1l11IlI, _kqloubfmx in ipairs(__aobydb.CFrame) do
				if type(_kqloubfmx) ~= "number" or _kqloubfmx ~= _kqloubfmx or math.abs(_kqloubfmx) == math.huge then
					return false
				end
			end
			if __aobydb.Pos ~= nil then
				if type(__aobydb.Pos) ~= "table" or #__aobydb.Pos ~= 3 then
					return false
				end
				for _twhxbuei, _afgnglkx in ipairs(__aobydb.Pos) do
					if type(_afgnglkx) ~= "number" or _afgnglkx ~= _afgnglkx or math.abs(_afgnglkx) == math.huge then
						return false
					end
				end
				for _apessjpwkqa = 1, 3 do
					if math.abs(__aobydb.Pos[_apessjpwkqa] - __aobydb.CFrame[_apessjpwkqa]) > 0.01 then
						return false
					end
				end
			end
		end
		if __aobydb.Kind == "Target" and type(__aobydb.Target) ~= "string" then
			return false
		end
	end
	return true
end
function Hub.LearnProfileCosts(_zhciyeuw)
	local _mslqxszve = {}
	for _gmkjztcsec, _0xfd113b9c in ipairs(_zhciyeuw.Actions) do
		if _0xfd113b9c.Kind == "Place" then
			_mslqxszve[_0xfd113b9c.Key] = _0xfd113b9c.Name
		end
		local _trzzetzsjowt = _mslqxszve[_0xfd113b9c.Key]
		local _0x7e99e = _0xfd113b9c.Kind == "Place" and 1 or _0xfd113b9c.Kind == "Upgrade" and _0xfd113b9c.Level
		if _trzzetzsjowt and _0x7e99e and (tonumber(_0xfd113b9c.Cost) or 0) > 0 then
			Hub.KnownCosts[_trzzetzsjowt] = Hub.KnownCosts[_trzzetzsjowt] or {}
			Hub.KnownCosts[_trzzetzsjowt][_0x7e99e] = _0xfd113b9c.Cost
		end
	end
end
function Hub.RecordAction(_1I11Il1I, lI11l1II11II, _q_vqqteg_)
	local _0xab2b80dc = Hub.Recording
	if not _0xab2b80dc or not Hub.Own(lI11l1II11II) then
		return
	end
	if Hub.HookOK and (not _q_vqqteg_ or _q_vqqteg_.Record ~= _0xab2b80dc) then
		return
	end
	local _oo_kasqnuv = _0xab2b80dc.Keys[lI11l1II11II.Id]
	if _1I11Il1I == "Place" then
		if _oo_kasqnuv then
			return
		end
		if typeof(lI11l1II11II.CFrame) ~= "CFrame" then
			return
		end
		_0xab2b80dc.Counter = _0xab2b80dc.Counter + 1
		_oo_kasqnuv = "T" .. _0xab2b80dc.Counter
		_0xab2b80dc.Keys[lI11l1II11II.Id] = _oo_kasqnuv
	elseif not _oo_kasqnuv then
		Hub.SetStatus("Macro", "Unknown tower skipped; start recording before placing units")
		return
	end
	local _0xaa15f683 = {
		Kind = _1I11Il1I,
		Key = _oo_kasqnuv,
		Time = _q_vqqteg_ and _q_vqqteg_.Time or Hub.RecordTime(_0xab2b80dc),
		Wave = _q_vqqteg_ and _q_vqqteg_.Wave or Hub.Wave(),
		WaveTime = _q_vqqteg_ and _q_vqqteg_.WaveTime,
	}
	if _1I11Il1I == "Place" then
		local __kcjfxxsgbwq = _q_vqqteg_ and _q_vqqteg_.Payload
		local _0x256bacce = __kcjfxxsgbwq and __kcjfxxsgbwq.CFrame
		local _ncjtkvap = typeof(_0x256bacce) == "CFrame" and _0x256bacce
			or lI11l1II11II.PlacementCFrame
			or lI11l1II11II.HomeCFrame
			or lI11l1II11II.CFrame
		_0xaa15f683.Name, _0xaa15f683.UnitId = lI11l1II11II.Name, lI11l1II11II.UnitId
		_0xaa15f683.CFrame = { _ncjtkvap:GetComponents() }
		local _wnchoivns_jf = __kcjfxxsgbwq and __kcjfxxsgbwq.Pos
		if typeof(_wnchoivns_jf) ~= "Vector3" then
			_wnchoivns_jf = _ncjtkvap.Position
		end
		if typeof(_wnchoivns_jf) == "Vector3" then
			_0xaa15f683.Pos = { _wnchoivns_jf.X, _wnchoivns_jf.Y, _wnchoivns_jf.Z }
		end
		_0xaa15f683.Cost = _q_vqqteg_ and tonumber(_q_vqqteg_.Cost) or 0
		if not _0xaa15f683.Cost or _0xaa15f683.Cost <= 0 then
			_0xaa15f683.Cost = tonumber(lI11l1II11II.Stats and lI11l1II11II.Stats.Price) or 0
		end
	elseif _1I11Il1I == "Upgrade" then
		_0xaa15f683.Level = lI11l1II11II.Level
		_0xaa15f683.Cost = _q_vqqteg_ and tonumber(_q_vqqteg_.Cost) or 0
		if not _0xaa15f683.Cost or _0xaa15f683.Cost <= 0 then
			_0xaa15f683.Cost = tonumber(lI11l1II11II.Stats and lI11l1II11II.Stats.Price) or 0
		end
	elseif _1I11Il1I == "Relocate" then
		local _0x16fbfb3 = _q_vqqteg_ and _q_vqqteg_.Payload
		if not _0x16fbfb3 or typeof(_0x16fbfb3.TargetCFrame) ~= "CFrame" then
			return
		end
		_0xaa15f683.CFrame = { _0x16fbfb3.TargetCFrame:GetComponents() }
		local _0x0d09 = _0x16fbfb3.TargetCFrame.Position
		_0xaa15f683.Pos = { _0x0d09.X, _0x0d09.Y, _0x0d09.Z }
		_0xaa15f683.Cost = _q_vqqteg_.Cost
		_0xaa15f683.Name = lI11l1II11II.Name
	elseif _1I11Il1I == "Target" then
		_0xaa15f683.Target = lI11l1II11II.TargetMode
	end
	table.insert(_0xab2b80dc.Profile.Actions, _0xaa15f683)
	Hub.SetStatus("Macro", "Recording: " .. #_0xab2b80dc.Profile.Actions .. " confirmed actions")
end
function Hub.SortMacroActions(_jpwgxgixwjfc)
	if type(_jpwgxgixwjfc) ~= "table" or type(_jpwgxgixwjfc.Actions) ~= "table" then
		return _jpwgxgixwjfc
	end
	local _0xb069b3e5 = {}
	for llllIIl11l, I1Ill11lIlI in ipairs(_jpwgxgixwjfc.Actions) do
		_0xb069b3e5[llllIIl11l] =
			{ Action = I1Ill11lIlI, Index = llllIIl11l, Time = tonumber(I1Ill11lIlI.Time) or math.huge }
	end
	table.sort(_0xb069b3e5, function(_ygketrhpesmnq, _ooyyaomq)
		if _ygketrhpesmnq.Time == _ooyyaomq.Time then
			return _ygketrhpesmnq.Index < _ooyyaomq.Index
		end
		return _ygketrhpesmnq.Time < _ooyyaomq.Time
	end)
	for lIIII1lllII1l, _0x609cdafa in ipairs(_0xb069b3e5) do
		_jpwgxgixwjfc.Actions[lIIII1lllII1l] = _0x609cdafa.Action
	end
	_jpwgxgixwjfc.ActionCount = #_jpwgxgixwjfc.Actions
	return _jpwgxgixwjfc
end
function Hub.RecordManualSkip(I11llIll11ll1)
	local _0x9afe740c = Hub.Recording
	if
		not I11llIll11ll1
		or not Hub.Running
		or not _0x9afe740c
		or _0x9afe740c ~= I11llIll11ll1.Record
		or I11llIll11ll1.Wave < 1
	then
		return
	end
	Hub.SkipSubmittedWave = I11llIll11ll1.Wave
	_0x9afe740c.SkipWaves = _0x9afe740c.SkipWaves or {}
	if _0x9afe740c.SkipWaves[I11llIll11ll1.Wave] then
		return
	end
	_0x9afe740c.SkipWaves[I11llIll11ll1.Wave] = true
	table.insert(
		_0x9afe740c.Profile.Actions,
		{
			Kind = "Skip",
			Wave = I11llIll11ll1.Wave,
			Time = I11llIll11ll1.Time,
			WaveTime = I11llIll11ll1.WaveTime,
			Cost = 0,
		}
	)
	Hub.SetStatus(
		"Macro",
		"Recording: " .. #_0x9afe740c.Profile.Actions .. " actions | manual Skip W" .. I11llIll11ll1.Wave
	)
end
function Hub.Stamp(_0x9a85a4, _kdphgwhaa)
	if not Hub.Recording or type(_kdphgwhaa) ~= "table" then
		return
	end
	local _l1lllI11111 = {
		Id = _kdphgwhaa.Id,
		Name = _kdphgwhaa.Name,
		UnitId = _kdphgwhaa.UnitId,
		Pos = _kdphgwhaa.Pos,
		CFrame = _kdphgwhaa.CFrame,
	}
	if _0x9a85a4 == "TowerAbility" then
		local _0x69bd6 = _kdphgwhaa.Args
		if type(_0x69bd6) ~= "table" or typeof(_0x69bd6.TargetCFrame) ~= "CFrame" then
			return
		end
		_l1lllI11111.TargetCFrame, _l1lllI11111.TargetPosition = _0x69bd6.TargetCFrame, _0x69bd6.TargetPosition
	end
	local _0xf337d57 = os.clock()
	local _0x9f0790 = {
		At = _0xf337d57,
		Record = Hub.Recording,
		Time = Hub.RecordTime(Hub.Recording),
		Wave = Hub.RecordWave or Hub.LastWave or 0,
		Payload = _l1lllI11111,
	}
	if Hub.WaveStartedGame and _0x9f0790.Wave > 0 then
		_0x9f0790.WaveTime = math.max(0, Hub.GameClock() - Hub.WaveStartedGame)
	end
	local IIIl11lllI1ll1 = Hub.Towers[_kdphgwhaa.Id]
	if _0x9a85a4 == "TowerAbility" then
		if not IIIl11lllI1ll1 or IIIl11lllI1ll1.Name ~= "Upgraded Titan Cameraman" then
			return
		end
		_0x9f0790.Source = IIIl11lllI1ll1
		_0x9f0790.Cost = 20000
	end
	if _0x9a85a4 == "TowerUpgrade" then
		local IIlI1llIll = IIIl11lllI1ll1 and Hub.KnownCosts[IIIl11lllI1ll1.Name]
		_0x9f0790.Cost = IIlI1llIll and IIlI1llIll[(tonumber(IIIl11lllI1ll1.Level) or 1) + 1] or 0
		_0x9f0790.BeforeLevel = IIIl11lllI1ll1 and tonumber(IIIl11lllI1ll1.Level)
	end
	if _0x9a85a4 == "TowerAdd" then
		local _ccnjt_dz = Hub.KnownCosts[_kdphgwhaa.Name]
		_0x9f0790.Cost = _ccnjt_dz and _ccnjt_dz[1] or 0
	end
	Hub.Pending[_0x9a85a4] = Hub.Pending[_0x9a85a4] or {}
	local _0xf6237 = Hub.Pending[_0x9a85a4]
	if #_0xf6237 >= 64 then
		table.remove(_0xf6237, 1)
	end
	table.insert(_0xf6237, _0x9f0790)
end
function Hub.TakeStamp(_aorghndrqt, _ekitkgfhp_)
	local l1Il1I11I111I = Hub.Pending[_aorghndrqt] or {}
	for _0xba7df = #l1Il1I11I111I, 1, -1 do
		if os.clock() - l1Il1I11I111I[_0xba7df].At > 15 then
			table.remove(l1Il1I11I111I, _0xba7df)
		end
	end
	if _aorghndrqt == "TowerAdd" then
		local _0x0ae4 = Hub.Position(_ekitkgfhp_)
		local lIlI1II1, _llIlI1lI1I1 = nil, 1
		for _0x4a2f = #l1Il1I11I111I, 1, -1 do
			local _0xb1319 = l1Il1I11I111I[_0x4a2f].Payload
			if _0xb1319.UnitId == _ekitkgfhp_.UnitId and typeof(_0xb1319.Pos) == "Vector3" and _0x0ae4 then
				local I11l1l11I = (_0xb1319.Pos - _0x0ae4).Magnitude
				if I11l1l11I < _llIlI1lI1I1 - 1e-4 then
					lIlI1II1, _llIlI1lI1I1 = _0x4a2f, I11l1l11I
					if I11l1l11I < 1e-3 then
						break
					end
				end
			end
		end
		if lIlI1II1 then
			local I1IIlllII11l = l1Il1I11I111I[lIlI1II1]
			for I11III1lIlI = lIlI1II1, 1, -1 do
				if l1Il1I11I111I[I11III1lIlI].Payload.UnitId == _ekitkgfhp_.UnitId then
					table.remove(l1Il1I11I111I, I11III1lIlI)
				end
			end
			return I1IIlllII11l
		end
		return
	end
	for _eegtqda = #l1Il1I11I111I, 1, -1 do
		local _0xff518 = l1Il1I11I111I[_eegtqda]
		local III1I1lll1l1I = _0xff518.Payload
		local _mjkykwvr = _aorghndrqt ~= "TowerUpgrade"
			or not _0xff518.BeforeLevel
			or _0xff518.BeforeLevel < (tonumber(_ekitkgfhp_.Level) or 1)
		if III1I1lll1l1I.Id == _ekitkgfhp_.Id and _mjkykwvr then
			for _0x4f9bcbbb = _eegtqda, 1, -1 do
				if l1Il1I11I111I[_0x4f9bcbbb].Payload.Id == _ekitkgfhp_.Id then
					table.remove(l1Il1I11I111I, _0x4f9bcbbb)
				end
			end
			return _0xff518
		end
	end
end
function Hub.InstallRecorderHook()
	local _0xd8930f04 = Environment.__CameraTDRecorderRouter
	if _0xd8930f04 and _0xd8930f04.Version ~= 5 then
		_0xd8930f04.Hub = nil
		_0xd8930f04 = nil
		Environment.__CameraTDRecorderRouter = nil
	end
	if not _0xd8930f04 then
		_0xd8930f04 = { Version = 5 }
		Environment.__CameraTDRecorderRouter = _0xd8930f04
		if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
			Environment.__CameraTDRecorderRouter = nil
			return false
		end
		local _xuyzeqj
		local _ygyuogcxmfncb = function(self, ...)
			local _mznkpaxhd_ = _0xd8930f04.Hub
			local _1IlII1l1I1II = _mznkpaxhd_
				and _mznkpaxhd_.Recording
				and _mznkpaxhd_.Running
				and _mznkpaxhd_.RecordRemotes[self]
			if _1IlII1l1I1II and getnamecallmethod() == "FireServer" then
				if _1IlII1l1I1II == "WaveSkip" then
					if
						not (
							_mznkpaxhd_.SkipAutomationThreads and _mznkpaxhd_.SkipAutomationThreads[coroutine.running()]
						)
					then
						local ll11IlIIIlllIl = _mznkpaxhd_.Recording
						local _0x94d5fc5 = {
							Record = ll11IlIIIlllIl,
							Wave = _mznkpaxhd_.RecordWave or _mznkpaxhd_.LastWave or 0,
							Time = _mznkpaxhd_.RecordTime(ll11IlIIIlllIl),
							WaveTime = _mznkpaxhd_.WaveStartedGame
								and math.max(0, _mznkpaxhd_.GameClock() - _mznkpaxhd_.WaveStartedGame),
						}
						local _0x457f = table.pack(_xuyzeqj(self, ...))
						pcall(_mznkpaxhd_.RecordManualSkip, _0x94d5fc5)
						return table.unpack(_0x457f, 1, _0x457f.n)
					end
				elseif
					_1IlII1l1I1II
					and not (
						_1IlII1l1I1II == "TowerSell"
						and _mznkpaxhd_.FarmSellThreads
						and _mznkpaxhd_.FarmSellThreads[coroutine.running()]
					)
				then
					pcall(_mznkpaxhd_.Stamp, _1IlII1l1I1II, ...)
				end
			end
			return _xuyzeqj(self, ...)
		end
		if type(newcclosure) == "function" then
			_ygyuogcxmfncb = newcclosure(_ygyuogcxmfncb)
		end
		local _fgphfwjnzpx, _ogvmxupqaaejm = pcall(hookmetamethod, game, "__namecall", _ygyuogcxmfncb)
		if not _fgphfwjnzpx then
			Environment.__CameraTDRecorderRouter = nil
			return false
		end
		_xuyzeqj = _ogvmxupqaaejm
		_0xd8930f04.Installed = true
	end
	_0xd8930f04.Hub = Hub
	Hub.RecordRemotes = {}
	for _lfzsah_uzvsyk, _0xfb82807 in ipairs({
		"TowerAdd",
		"TowerUpgrade",
		"TowerTarget",
		"TowerSell",
		"WaveSkip",
		"TowerAbility",
	}) do
		local _0xc47b17 = Hub.Remote(_0xfb82807)
		if _0xc47b17 then
			Hub.RecordRemotes[_0xc47b17] = _0xfb82807
		end
	end
	return _0xd8930f04.Installed == true
end
function Hub.StartRecord()
	if Hub.Playing or Hub.Recording then
		Hub.Notify("Stop the active macro first")
		return
	end
	local _0xf8eae79 = game.PlaceId == Hub.MatchId
		and not Hub.SoloReturning
		and not Hub.FinalSeen
		and not Hub.Final()
		and (Hub.Visible(Hub.GUI("GamemodeVoting/MainFrame")) or Hub.Visible(Hub.GUI("GamemodeVoting/HalloweenMode")))
	if not Hub.Active() and not _0xf8eae79 then
		Hub.Notify("Start recording during mode voting or in a match")
		return
	end
	if Settings.Profile == "" then
		Hub.Notify("Create / select a macro first")
		return
	end
	if not Hub.FS then
		Hub.Notify("Recording needs executor filesystem support")
		return
	end
	if Hub.Auto and Hub.Auto.Busy() then
		Hub.Notify("Wait for outstanding Auto Play requests before recording")
		return
	end
	Settings.AutoPlayback = false
	Hub.SaveSettings()
	Hub.SetToggle("Playback", false)
	Hub.Hydrate()
	if #Hub.Owned() > 0 then
		Hub.Notify("Start with no owned towers so the macro has a complete placement history")
		return
	end
	Hub.HookOK = Hub.InstallRecorderHook()
	if not Hub.HookOK then
		Hub.Notify(
			"Recorder hook unavailable; manual Skip and sells cannot be recorded; upgrade/target use incoming confirmations"
		)
	end
	Hub.Pending = {}
	Hub.LastWave = Hub.Wave()
	local _11Il11ll11l, _bptzpoa = Hub.CurrentMapName()
	Hub.Recording = {
		MapRoot = not _0xf8eae79 and Workspace:FindFirstChild("Game") or nil,
		ArmedDuringVote = _0xf8eae79,
		At = os.clock(),
		GameAt = Hub.GameClock(),
		Counter = 0,
		Keys = {},
		Profile = {
			Game = "CameraTD",
			Version = 1,
			Map = Hub.CurrentMap() or _11Il11ll11l or "Unknown",
			MapName = _11Il11ll11l,
			MapSource = _bptzpoa or "Unknown",
			LobbyMap = _11Il11ll11l,
			Difficulty = Settings.Difficulty,
			Created = os.time(),
			TimeBasis = "GameSeconds",
			TimeOrigin = (Hub.Wave() <= 1 or Hub.WaveStartTimes and Hub.WaveStartTimes[1]) and "Wave1" or "RecordStart",
			RecordedSpeed = Hub.Speed.Value,
			Actions = {},
		},
	}
	Hub.RecordWave = Hub.Wave()
	local lI1II1l1lI = Hub.Recording
	local _0xe1b346f = Hub.GUI("Stats/Wave")
	if _0xe1b346f then
		lI1II1l1lI.WaveConnection = Hub.Connect(_0xe1b346f:GetPropertyChangedSignal("Text"), function()
			if Hub.Recording == lI1II1l1lI then
				Hub.RecordWave = Hub.Wave()
			end
		end)
	end
	Hub.SetStatus("Macro", "Recording: 0 confirmed actions")
	Hub.SetToggle("Record", true)
end
function Hub.StopRecord()
	local _III1lll = Hub.Recording
	if not _III1lll then
		return
	end
	if _III1lll.WaveConnection then
		_III1lll.WaveConnection:Disconnect()
	end
	Hub.RecordWave = nil
	Hub.Recording = nil
	Hub.Pending = {}
	if _III1lll.ArmedDuringVote and #_III1lll.Profile.Actions == 0 then
		Hub.SetToggle("Record", false)
		Hub.SetStatus("Macro", "Recording cancelled: no confirmed actions")
		return
	end
	if not _III1lll.MapRoot or _III1lll.MapRoot == Workspace:FindFirstChild("Game") then
		local lIIlllIlI111ll, _nnjb_lulrfsl = Hub.CurrentMapName()
		if lIIlllIlI111ll then
			_III1lll.Profile.MapName, _III1lll.Profile.LobbyMap, _III1lll.Profile.MapSource =
				lIIlllIlI111ll, lIIlllIlI111ll, _nnjb_lulrfsl
		end
		if not _III1lll.MapRoot or _III1lll.Profile.Map == "Unknown" then
			_III1lll.Profile.Map = Hub.CurrentMap() or lIIlllIlI111ll or _III1lll.Profile.Map
		end
	end
	Hub.SortMacroActions(_III1lll.Profile)
	Hub.SetToggle("Record", false)
	Hub.Draft = _III1lll.Profile
	Hub.DraftName = Settings.Profile
	if not Hub.ValidProfile(_III1lll.Profile) then
		Hub.Notify("Macro validation failed; draft retained")
		return false, "Macro validation failed"
	end
	local _0x8f12d, _fefmxbltyuh = Hub.Write(Hub.File(Settings.Profile), _III1lll.Profile)
	Hub.SetStatus(
		"Macro",
		_0x8f12d and "Saved " .. Settings.Profile .. ": " .. _III1lll.Profile.ActionCount .. " actions"
			or "Save failed: " .. tostring(_fefmxbltyuh)
	)
	if _0x8f12d then
		Hub.RefreshProfiles()
	else
		Hub.Notify("Save failed; recording draft retained")
	end
	if _0x8f12d then
		Hub.SetProfileOwner(Settings.Profile, LocalPlayer.UserId)
		Hub.LoadedProfile = _III1lll.Profile
		Hub.LearnProfileCosts(_III1lll.Profile)
	end
	return _0x8f12d, _fefmxbltyuh
end
function Hub.MergeTower(ll1lI1IlII)
	if type(ll1lI1IlII) ~= "table" or type(ll1lI1IlII.Id) ~= "string" then
		return nil
	end
	local _myutuodyhpi = Hub.Towers[ll1lI1IlII.Id] or {}
	local _oqugzknrpc = _myutuodyhpi.PlacementPos or ll1lI1IlII.HomePos or _myutuodyhpi.HomePos
	local ll11lIl11lII11 = _myutuodyhpi.PlacementCFrame or ll1lI1IlII.HomeCFrame or _myutuodyhpi.HomeCFrame
	if typeof(ll11lIl11lII11) ~= "CFrame" then
		ll11lIl11lII11 = _myutuodyhpi.CFrame or ll1lI1IlII.CFrame
	end
	if typeof(_oqugzknrpc) ~= "Vector3" then
		_oqugzknrpc = typeof(ll11lIl11lII11) == "CFrame" and ll11lIl11lII11.Position or ll1lI1IlII.Pos
	end
	for I1lI111II, _paypezi_f in pairs(ll1lI1IlII) do
		_myutuodyhpi[I1lI111II] = _paypezi_f
	end
	_myutuodyhpi.PlacementPos, _myutuodyhpi.PlacementCFrame = _oqugzknrpc, ll11lIl11lII11
	_myutuodyhpi.ReceivedAt = os.clock()
	Hub.Towers[ll1lI1IlII.Id] = _myutuodyhpi
	Hub.Learn(_myutuodyhpi)
	return _myutuodyhpi
end
function Hub.RelocateMatches(_0x3b20, _f_fcuhtic, _ftjwdas_, _0xe776674)
	if
		not Hub.Own(_0x3b20)
		or _0x3b20.Id == _f_fcuhtic.Id
		or _0xe776674 and _0xe776674[_0x3b20.Id]
		or _0x3b20.Name ~= _f_fcuhtic.Name
		or _0x3b20.UnitId ~= _f_fcuhtic.UnitId
		or _f_fcuhtic.Index and _0x3b20.Index ~= _f_fcuhtic.Index
	then
		return false
	end
	local _0x58c5d8 = _0x3b20.HomePos or typeof(_0x3b20.HomeCFrame) == "CFrame" and _0x3b20.HomeCFrame.Position
	return typeof(_0x58c5d8) == "Vector3" and (_0x58c5d8 - _ftjwdas_).Magnitude < 0.5
end
function Hub.ConfirmRelocation(_0xf9bb80e)
	local _qpgwes_vd = Hub.PendingMacroRelocate
	if
		_qpgwes_vd
		and Hub.Playing
		and Hub.Serial == _qpgwes_vd.Serial
		and Hub.RelocateMatches(_0xf9bb80e, _qpgwes_vd.Source, _qpgwes_vd.Target, _qpgwes_vd.Before)
	then
		if _qpgwes_vd.NewId and _qpgwes_vd.NewId ~= _0xf9bb80e.Id then
			_qpgwes_vd.Error = "Ambiguous Relocate receipt"
		else
			_qpgwes_vd.NewId = _0xf9bb80e.Id
		end
		return true
	end
	local _grfpesyehiq = Hub.Pending.TowerAbility or {}
	for __rcxqupb = #_grfpesyehiq, 1, -1 do
		local II1IllIII = _grfpesyehiq[__rcxqupb]
		if os.clock() - II1IllIII.At > 15 or II1IllIII.Record ~= Hub.Recording then
			table.remove(_grfpesyehiq, __rcxqupb)
		elseif
			II1IllIII.Source
			and Hub.RelocateMatches(_0xf9bb80e, II1IllIII.Source, II1IllIII.Payload.TargetCFrame.Position)
		then
			table.remove(_grfpesyehiq, __rcxqupb)
			local lIl1lll1lI, IIllIl1l1ll = Hub.Recording, II1IllIII.Source
			Hub.RecordAction("Relocate", IIllIl1l1ll, II1IllIII)
			if lIl1lll1lI and lIl1lll1lI.Keys[IIllIl1l1ll.Id] then
				lIl1lll1lI.Keys[_0xf9bb80e.Id] = lIl1lll1lI.Keys[IIllIl1l1ll.Id]
				lIl1lll1lI.Keys[IIllIl1l1ll.Id] = nil
			end
			return true
		end
	end
	return false
end
function Hub.PlayRelocate(_fdnav_dhvov__, _cet_pzgeq, _gfxtultqhxl, IIllIlIl1)
	local _ru_jvfll = Hub.Towers[_cet_pzgeq]
	if not _ru_jvfll or _ru_jvfll.Name ~= "Upgraded Titan Cameraman" then
		return nil, "Relocate tower unavailable"
	end
	local _0xbba819, lllI1IIll = Hub.WaitUntil(function()
		if not Hub.Towers[_cet_pzgeq] then
			error("Relocate source disappeared before sending", 0)
		end
		local _xakbhuer = Hub.AbilityCooldowns and Hub.AbilityCooldowns[_cet_pzgeq] or 0
		local _wwypkhndefvna = _xakbhuer - Hub.ServerNow()
		if _wwypkhndefvna > 0 then
			Hub.SetStatus("Macro", IIllIlIl1 .. " | waiting for Relocate cooldown")
			return false
		end
		local I11I1I1II1ll = 20000
		if Hub.MacroCash() < I11I1I1II1ll then
			Hub.SetStatus(
				"Macro",
				IIllIlIl1 .. " | waiting for Relocate money: " .. Hub.MacroCash() .. " / " .. I11I1I1II1ll
			)
			return false
		end
		return true
	end, nil, _gfxtultqhxl)
	if not _0xbba819 then
		return nil, lllI1IIll
	end
	local Ill1II11lI1IlI = CFrame.new(table.unpack(_fdnav_dhvov__.CFrame))
	local lIII1IlII1llI1 = {}
	for IllII1II1Ill in pairs(Hub.Towers) do
		lIII1IlII1llI1[IllII1II1Ill] = true
	end
	local _m_d_fpfhdnvzx =
		{ Source = _ru_jvfll, Target = Ill1II11lI1IlI.Position, Before = lIII1IlII1llI1, Serial = _gfxtultqhxl }
	Hub.PendingMacroRelocate = _m_d_fpfhdnvzx
	local _0x3df2d = Hub.Cash()
	local __scn_kybmyoym, _0xb2dea6b = Hub.Fire(
		"TowerAbility",
		{ Id = _cet_pzgeq, Args = { TargetCFrame = Ill1II11lI1IlI, TargetPosition = Ill1II11lI1IlI.Position } }
	)
	if not __scn_kybmyoym then
		Hub.PendingMacroRelocate = nil
		return nil, _0xb2dea6b
	end
	Hub.ReserveMacroSpend(_0x3df2d, 20000)
	_0xbba819, lllI1IIll = Hub.WaitUntil(function()
		if _m_d_fpfhdnvzx.Error then
			error(_m_d_fpfhdnvzx.Error, 0)
		end
		local _0xd7409bc = _m_d_fpfhdnvzx.NewId and Hub.Towers[_m_d_fpfhdnvzx.NewId]
		return _0xd7409bc and (_0xd7409bc.Landed == true or _0xd7409bc.Flying ~= true)
	end, 20, _gfxtultqhxl)
	Hub.PendingMacroRelocate = nil
	if not _0xbba819 then
		return nil, "Relocate unconfirmed; no duplicate request sent: " .. tostring(lllI1IIll)
	end
	return _m_d_fpfhdnvzx.NewId
end
function Hub.ServerNow()
	local _eznayfq, _0x7916 = pcall(function()
		return Workspace:GetServerTimeNow()
	end)
	return _eznayfq and _0x7916 or os.time()
end
function Hub.BindRemotes()
	local function _0x113248(_wnjslgyfg, _0x852f5ce8)
		if not _wnjslgyfg or Hub.Bound[_wnjslgyfg] then
			return
		end
		Hub.Bound[_wnjslgyfg] = true
		Hub.Connect(_wnjslgyfg.OnClientEvent, _0x852f5ce8)
	end
	_0x113248(Hub.Remote("Notificate"), Hub.SpeedNotice)
	_0x113248(Hub.Remote("TowerAdd"), function(_0xb9be08)
		local _0x3f8f60 = type(_0xb9be08) == "table" and Hub.Towers[_0xb9be08.Id] ~= nil
		local _zvfigsbwid = Hub.MergeTower(_0xb9be08)
		local _moupfflzypwyi = Hub.PendingMacroPlacement
		if
			_zvfigsbwid
			and _moupfflzypwyi
			and Hub.Playing
			and not (_moupfflzypwyi.Before and _moupfflzypwyi.Before[_zvfigsbwid.Id])
			and Hub.Own(_zvfigsbwid)
			and _zvfigsbwid.Name == _moupfflzypwyi.Name
			and tostring(_zvfigsbwid.UnitId) == tostring(_moupfflzypwyi.UnitId)
		then
			if _moupfflzypwyi.ReceiptId and _moupfflzypwyi.ReceiptId ~= _zvfigsbwid.Id then
				_moupfflzypwyi.IdentityError =
					"Multiple new matching towers received; pause manual placement during playback"
			else
				_moupfflzypwyi.ReceiptId = _zvfigsbwid.Id
			end
		end
		local _plf_wzukwmfvy = _zvfigsbwid and Hub.ConfirmRelocation and Hub.ConfirmRelocation(_zvfigsbwid)
		if _zvfigsbwid and Hub.Recording and not _0x3f8f60 and not _plf_wzukwmfvy then
			Hub.RecordAction("Place", _zvfigsbwid, Hub.TakeStamp("TowerAdd", _zvfigsbwid))
		end
	end)
	_0x113248(Hub.Remote("TowerAbilityUpdate"), function(_0xeed9b04e)
		if type(_0xeed9b04e) ~= "table" or type(_0xeed9b04e.Id) ~= "string" then
			return
		end
		Hub.AbilityCooldowns = Hub.AbilityCooldowns or {}
		Hub.AbilityCooldowns[_0xeed9b04e.Id] = tonumber(_0xeed9b04e.CooldownEndsAt) or 0
	end)
	_0x113248(Hub.Remote("TowerMove"), function(_kmbrvih)
		local I1ll111IIl11Il = Hub.MergeTower(_kmbrvih)
		if I1ll111IIl11Il and _kmbrvih.Landed == true then
			I1ll111IIl11Il.Flying = false
		end
	end)
	_0x113248(Hub.Remote("TowerUpgrade"), function(_dvrwvwlnckj)
		local _0x15cfff1b = type(_dvrwvwlnckj) == "table" and Hub.Towers[_dvrwvwlnckj.Id]
		local _0xea9d6 = _0x15cfff1b and _0x15cfff1b.Level or 0
		local _0x62f25 = Hub.MergeTower(_dvrwvwlnckj)
		if _0x62f25 and tonumber(_0x62f25.Level) and _0x62f25.Level > _0xea9d6 then
			Hub.RecordAction("Upgrade", _0x62f25, Hub.TakeStamp("TowerUpgrade", _0x62f25))
		end
	end)
	_0x113248(Hub.Remote("TowerTarget"), function(__sv_qnio_m)
		local l1IIlIlIIl1 = type(__sv_qnio_m) == "table" and Hub.Towers[__sv_qnio_m.Id]
		local _0x2a6f6b69 = l1IIlIlIIl1 and l1IIlIlIIl1.TargetMode
		local _0x0cfc39 = Hub.MergeTower(__sv_qnio_m)
		if _0x0cfc39 and _0x2a6f6b69 ~= _0x0cfc39.TargetMode then
			Hub.RecordAction("Target", _0x0cfc39, Hub.TakeStamp("TowerTarget", _0x0cfc39))
		end
	end)
	_0x113248(Hub.Remote("TowerRemove"), function(_qrortlr)
		if type(_qrortlr) ~= "table" then
			return
		end
		local _0x9dc1f7 = Hub.Towers[_qrortlr.Id]
		if _0x9dc1f7 then
			local IlI1lIIl1I1 = Hub.TakeStamp("TowerSell", _0x9dc1f7)
			if IlI1lIIl1I1 then
				Hub.RecordAction("Sell", _0x9dc1f7, IlI1lIIl1I1)
			end
			Hub.Removed[_qrortlr.Id] = os.clock()
			Hub.Towers[_qrortlr.Id] = nil
		end
		if type(_qrortlr.Towers) == "table" then
			for _ycrxzhmth, _l11l1Il11II in pairs(_qrortlr.Towers) do
				Hub.MergeTower(_l11l1Il11II)
			end
		end
	end)
	_0x113248(Hub.Remote("ElevatorEntered"), function(l1111II1ll, _l1ll1ll)
		Hub.Elevator = l1111II1ll
		Hub.CaptureLobbyMap()
		Hub.ModifierAppliedKey = nil
		Hub.Next.Modifiers = nil
		Hub.IsHost = _l1ll1ll == true
		Hub.StartRequested = nil
	end)
	_0x113248(Hub.Remote("ElevatorLeft"), function()
		Hub.Elevator = nil
		Hub.IsHost = false
		Hub.StartRequested = nil
		Hub.LobbyAttempt = nil
	end)
	_0x113248(Hub.Remote("ElevatorTeleporting"), function()
		Hub.Teleporting = true
		Hub.QueueTeleport()
	end)
	-- event missions are pushed, not replicated: this is the only source
	_0x113248(Hub.Remote("SendPassQuestData"), function(_0x6b41)
		if Hub.SetEventQuests(_0x6b41) then
			Hub.EventVisual()
		end
	end)
	local _uaxrzezsbksh = TweenService:FindFirstChild("RemoteEvents")
	_0x113248(_uaxrzezsbksh and _uaxrzezsbksh:FindFirstChild("ReplicaCreate"), function(_1IlIll1l1II1I)
		if type(_1IlIll1l1II1I) ~= "table" then
			return
		end
		for _ioyhtlaf, llIl1lI1l1II1 in pairs(_1IlIll1l1II1I) do
			if type(llIl1lI1l1II1) == "table" then
				Hub.ReadLocalReplica(llIl1lI1l1II1, "ReplicaCreate", _ioyhtlaf)
			end
		end
	end)
	_0x113248(_uaxrzezsbksh and _uaxrzezsbksh:FindFirstChild("ReplicaSet"), function(_0x6dc0, _0x9b44, _vfmzrgfsf_z)
		if tostring(_0x6dc0) ~= tostring(Hub.ReplicaId) or not Hub.InventoryData or type(_0x9b44) ~= "table" then
			return
		end
		local _11IIIlIIII1Il = Hub.InventoryData
		for _0x3752 = 1, #_0x9b44 - 1 do
			if type(_11IIIlIIII1Il[_0x9b44[_0x3752]]) ~= "table" then
				_11IIIlIIII1Il[_0x9b44[_0x3752]] = {}
			end
			_11IIIlIIII1Il = _11IIIlIIII1Il[_0x9b44[_0x3752]]
		end
		if #_0x9b44 > 0 then
			_11IIIlIIII1Il[_0x9b44[#_0x9b44]] = _vfmzrgfsf_z
			if _0x9b44[1] == "Towers" then
				Hub.Inventory(Hub.InventoryData)
			end
		end
	end)
end
function Hub.StopPlayback(lII11lI1II11)
	Hub.Serial = Hub.Serial + 1
	Hub.Playing = false
	Hub.PendingMacroPlacement = nil
	Hub.PendingMacroRelocate = nil
	if Hub.ClearPlacementProbe then
		Hub.ClearPlacementProbe()
	end
	Hub.SetStatus("Macro", lII11lI1II11 or "Playback stopped")
end
function Hub.WaitUntil(_0x3385c, _yyqvm_bzrm, I1lI1ll1l1lII1)
	local _kfxamrnjva = _yyqvm_bzrm and os.clock() + _yyqvm_bzrm or math.huge
	while true do
		if not Hub.Running or Hub.Serial ~= I1lI1ll1l1lII1 or not Hub.Playing or not Hub.Active() then
			return false, "Cancelled / match ended"
		end
		if _0x3385c() then
			return true
		end
		local _sfbl_rgiupf = _kfxamrnjva - os.clock()
		if _sfbl_rgiupf <= 0 then
			return false, "Timed out waiting for confirmation"
		end
		task.wait(math.min(0.03, _sfbl_rgiupf))
	end
end
function Hub.MacroCash()
	local _0x8761417 = Hub.Cash()
	local _ysorrvgdzdt = Hub.MacroSpend
	if _ysorrvgdzdt and _0x8761417 ~= _ysorrvgdzdt.Before then
		Hub.MacroSpend = nil
		_ysorrvgdzdt = nil
	end
	return math.max(0, _0x8761417 - (_ysorrvgdzdt and _ysorrvgdzdt.Amount or 0))
end
function Hub.ReserveMacroSpend(_0x53d32984, _0xb28116)
	_0xb28116 = math.max(0, tonumber(_0xb28116) or 0)
	if Hub.Cash() ~= _0x53d32984 then
		Hub.MacroSpend = nil
		return
	end
	local _y_elq_agxxhaw = Hub.MacroSpend
	Hub.MacroSpend = {
		Before = _0x53d32984,
		Amount = _0xb28116 + (_y_elq_agxxhaw and _y_elq_agxxhaw.Before == _0x53d32984 and _y_elq_agxxhaw.Amount or 0),
	}
end
function Hub.WaitFunds(_0xd02bf, _0xa4670, _0x7c30d411, _0xd2ff8)
	return Hub.WaitUntil(function()
		local _0xff04a = tonumber(_0xd02bf()) or 0
		local llIl1IllII111 = Hub.MacroCash()
		if llIl1IllII111 >= _0xff04a then
			return true
		end
		Hub.SetStatus("Macro", string.format("%s | waiting for money: %s / %s", _0xd2ff8, llIl1IllII111, _0xff04a))
		return false
	end, _0xa4670, _0x7c30d411)
end
function Hub.WaitUpgradeCadence(llIII1ll, _0x8d91de)
	return Hub.WaitUntil(function()
		local _tbch_gpn = (Hub.NextMacroUpgradeAt or 0) - os.clock()
		if _tbch_gpn <= 0 then
			return true
		end
		Hub.SetStatus("Macro", _0x8d91de .. " | synchronizing previous upgrade")
		return false
	end, nil, llIII1ll)
end
function Hub.SendSkip(__ehyeilnngr)
	Hub.SkipAutomationThreads = Hub.SkipAutomationThreads or setmetatable({}, { __mode = "k" })
	local Illll1IIll1 = coroutine.running()
	local _0xc0f0dc = Hub.SkipAutomationThreads[Illll1IIll1]
	local _0xca29 = Hub.Wave()
	Hub.SkipAutomationThreads[Illll1IIll1] = __ehyeilnngr
	local lIl1Il111 = table.pack(pcall(Hub.Fire, "WaveSkip"))
	Hub.SkipAutomationThreads[Illll1IIll1] = _0xc0f0dc
	if not lIl1Il111[1] then
		return false, "WaveSkip call failed"
	end
	if lIl1Il111[2] then
		Hub.SkipSubmittedWave = _0xca29
	end
	return table.unpack(lIl1Il111, 2, lIl1Il111.n)
end
function Hub.SkipVoteComplete(IIIlII1I)
	if Hub.Wave() ~= IIIlII1I then
		return false
	end
	local _0xe95b = Hub.GUI("Stats/WaveSkipGui/Title")
	local II1l1l1lI1, _0x6e03c248
	if _0xe95b then
		II1l1l1lI1, _0x6e03c248 = _0xe95b.Text:match("(%d+)%s*/%s*(%d+)")
	end
	return tonumber(_0x6e03c248) and tonumber(_0x6e03c248) > 0 and tonumber(II1l1l1lI1) >= tonumber(_0x6e03c248)
		or false
end
function Hub.PlayRecordedSkip(lI1I1I1l11lII1, _0x9df6f2f)
	local III1lIIlI1III = tonumber(lI1I1I1l11lII1.Wave) or 0
	local _dqyxnyqcpoxs, _xwhaduae_s = Hub.WaitUntil(function()
		return Hub.Wave() >= III1lIIlI1III
	end, nil, _0x9df6f2f)
	if not _dqyxnyqcpoxs then
		return false, _xwhaduae_s
	end
	if Hub.Wave() > III1lIIlI1III or Hub.SkipVoteComplete(III1lIIlI1III) then
		return true
	end
	_dqyxnyqcpoxs, _xwhaduae_s = Hub.WaitUntil(function()
		return Hub.Wave() > III1lIIlI1III or Hub.Visible(Hub.GUI("Stats/WaveSkipGui"))
	end, 30, _0x9df6f2f)
	if not _dqyxnyqcpoxs then
		return false, "Skip vote did not become available"
	end
	if Hub.Wave() > III1lIIlI1III then
		return true
	end
	local IlllI111l = Hub.GUI("Stats/WaveSkipGui/Title")
	local _uxpiogr, _0xbe9edd7
	if IlllI111l then
		_uxpiogr, _0xbe9edd7 = IlllI111l.Text:match("(%d+)%s*/%s*(%d+)")
	end
	if
		_uxpiogr
		and tonumber(_0xbe9edd7)
		and tonumber(_0xbe9edd7) > 0
		and tonumber(_uxpiogr) >= tonumber(_0xbe9edd7)
	then
		return true
	end
	return Hub.SendSkip("Playback")
end
function Hub.FindPlacement(_0xf412f2, _0xcbe20, _bxxbiqsv)
	_0xcbe20 = _0xcbe20 or {}
	if _bxxbiqsv and _bxxbiqsv.IdentityError then
		return nil, _bxxbiqsv.IdentityError
	end
	local lII111IlIIl = _bxxbiqsv and _bxxbiqsv.ReceiptId and Hub.Towers[_bxxbiqsv.ReceiptId]
	if lII111IlIIl and not _0xcbe20[lII111IlIIl.Id] and lII111IlIIl.Name == _0xf412f2.Name then
		return lII111IlIIl
	end
	local _0x0c9059 = _0xf412f2.Pos or _0xf412f2.CFrame
	local _0xeee0d62 = _bxxbiqsv and _bxxbiqsv.Position or Vector3.new(_0x0c9059[1], _0x0c9059[2], _0x0c9059[3])
	local _0x03486d = {}
	for _ddrxmyqvxvyo, _IIlII1l in ipairs(Hub.Owned()) do
		local _0xea9cd = Hub.Position(_IIlII1l)
		if
			not _0xcbe20[_IIlII1l.Id]
			and not (_bxxbiqsv and _bxxbiqsv.Before and _bxxbiqsv.Before[_IIlII1l.Id])
			and _IIlII1l.Name == _0xf412f2.Name
			and (not _bxxbiqsv or not _bxxbiqsv.UnitId or _IIlII1l.UnitId == _bxxbiqsv.UnitId)
			and _0xea9cd
			and (_0xea9cd - _0xeee0d62).Magnitude < 1
		then
			table.insert(_0x03486d, { Tower = _IIlII1l, Distance = (_0xea9cd - _0xeee0d62).Magnitude })
		end
	end
	table.sort(_0x03486d, function(_1lI1lI1, _0x1c635)
		return _1lI1lI1.Distance < _0x1c635.Distance
	end)
	if #_0x03486d > 1 and math.abs(_0x03486d[1].Distance - _0x03486d[2].Distance) < 0.05 then
		return nil, "Placed tower identity is ambiguous"
	end
	return _0x03486d[1] and _0x03486d[1].Tower
end
function Hub.AdjustMacroPlacement(ll1I1lIIIll, _Il1I111IlI, _qpmxxnoe, _IlII1llll1ll1)
	if not _qpmxxnoe then
		return ll1I1lIIIll, _Il1I111IlI, Vector3.new(0, 0, 0)
	end
	local _0x8faf = tonumber(_IlII1llll1ll1) or 3.2
	local _I1IlI11ll1l = Vector3.new(0, 0, 0)
	for _0x4a76b = 1, 12 do
		local _teznrzql_n = false
		for _0xaf005, _zfzj_ryovwu in ipairs(Hub.Owned()) do
			local _0xe647 = Hub.Position(_zfzj_ryovwu)
			if _0xe647 then
				local _0x2c32, _1IIIllIIIll = _Il1I111IlI.X - _0xe647.X, _Il1I111IlI.Z - _0xe647.Z
				local Ill11IlI1Ill1 = math.sqrt(_0x2c32 * _0x2c32 + _1IIIllIIIll * _1IIIllIIIll)
				if Ill11IlI1Ill1 < _0x8faf then
					if Ill11IlI1Ill1 < 0.001 then
						_0x2c32, _1IIIllIIIll, Ill11IlI1Ill1 = 1, 0, 1
					end
					local _0xd33ad0 = _0x8faf - Ill11IlI1Ill1
					local _lIl1II1I1II =
						Vector3.new(_0x2c32 / Ill11IlI1Ill1 * _0xd33ad0, 0, _1IIIllIIIll / Ill11IlI1Ill1 * _0xd33ad0)
					_Il1I111IlI, ll1I1lIIIll, _I1IlI11ll1l =
						_Il1I111IlI + _lIl1II1I1II, ll1I1lIIIll + _lIl1II1I1II, _I1IlI11ll1l + _lIl1II1I1II
					_teznrzql_n = true
				end
			end
		end
		if not _teznrzql_n then
			break
		end
	end
	return ll1I1lIIIll, _Il1I111IlI, _I1IlI11ll1l
end
function Hub.ClearPlacementProbe()
	local _0x923ce = Hub.PlacementProbe
	Hub.PlacementProbe = nil
	if _0x923ce and _0x923ce.Part then
		pcall(_0x923ce.Part.Destroy, _0x923ce.Part)
	end
end
function Hub.MakePlacementProbe(_0xdc5f, _0x1265905, _jbioeqa)
	Hub.ClearPlacementProbe()
	local function IIl1lIIl(_Il11l1l1I11)
		if not _Il11l1l1I11 or not _Il11l1l1I11:IsA("Model") then
			return nil
		end
		for _xyjcrwpm, _siwpuoqckfsk in ipairs({ "SpawningHitbox", "PlacementHitbox" }) do
			local _0x4ba75f = _Il11l1l1I11:FindFirstChild(_siwpuoqckfsk, true)
			if _0x4ba75f and _0x4ba75f:IsA("BasePart") then
				return _0x4ba75f, _Il11l1l1I11
			end
		end
	end
	local function _oz_ookxgar(_gdjwrac_glr)
		local IlIIll1l1llIIl = Hub.Units and Hub.Units[_gdjwrac_glr.Name]
		local _wsfrbhfvfnipx = Hub.Towers and Hub.Towers[_gdjwrac_glr.Name]
		return _gdjwrac_glr.Name == _0xdc5f
			or _jbioeqa and _gdjwrac_glr.Name == _jbioeqa
			or IlIIll1l1llIIl and IlIIll1l1llIIl.Name == _0xdc5f
			or _wsfrbhfvfnipx and _wsfrbhfvfnipx.Name == _0xdc5f
	end
	local I11l1lIl1lI11, _l11lIl1
	local _o_husamhe = Hub.Path(Workspace, "Game/PlacingTowers")
	if _o_husamhe then
		for _0xa553500, _0x3ed1aa in ipairs(_o_husamhe:GetChildren()) do
			if _oz_ookxgar(_0x3ed1aa) then
				I11l1lIl1lI11, _l11lIl1 = IIl1lIIl(_0x3ed1aa)
				if I11l1lIl1lI11 then
					break
				end
			end
		end
	end
	Hub.PlacementTemplates = Hub.PlacementTemplates or {}
	local _I1llIlll = Hub.PlacementTemplates[_0xdc5f]
	if not I11l1lIl1lI11 and _I1llIlll and _I1llIlll.Parent then
		I11l1lIl1lI11, _l11lIl1 = IIl1lIIl(_I1llIlll)
	end
	Hub.PlacementTemplateReads = Hub.PlacementTemplateReads or {}
	if not I11l1lIl1lI11 and (_I1llIlll == nil or os.clock() >= (Hub.PlacementTemplateReads[_0xdc5f] or 0)) then
		Hub.PlacementTemplateReads[_0xdc5f] = os.clock() + 5
		Hub.PlacementTemplates[_0xdc5f] = false
		for I111lII1, lllIIl1lI1l1l in ipairs(TweenService:GetDescendants()) do
			if lllIIl1lI1l1l:IsA("Model") and _oz_ookxgar(lllIIl1lI1l1l) then
				I11l1lIl1lI11, _l11lIl1 = IIl1lIIl(lllIIl1lI1l1l)
				if I11l1lIl1lI11 then
					Hub.PlacementTemplates[_0xdc5f] = _l11lIl1
					break
				end
			end
		end
	end
	if not I11l1lIl1lI11 then
		local _I1IllI1l11l1 = Hub.Path(Workspace, "Game/Towers")
		if _I1IllI1l11l1 then
			for _0xeb3bf, _0x66021 in ipairs(_I1IllI1l11l1:GetChildren()) do
				local llllI11l = Hub.Towers[_0x66021.Name]
				if _0x66021.Name == _0xdc5f or llllI11l and llllI11l.Name == _0xdc5f then
					I11l1lIl1lI11, _l11lIl1 = IIl1lIIl(_0x66021)
					if I11l1lIl1lI11 then
						break
					end
				end
			end
		end
	end
	if not I11l1lIl1lI11 then
		return nil, "Placement shape unavailable; receipt-only confirmation"
	end
	local _fzvizuvyxbvu = {}
	local _0x184a, _cvmvhz_ = pcall(function()
		local IIlllllI11l = _l11lIl1:GetPivot():ToObjectSpace(I11l1lIl1lI11.CFrame)
		_fzvizuvyxbvu.Part = I11l1lIl1lI11:Clone()
		assert(_fzvizuvyxbvu.Part, "Placement shape cannot be cloned")
		for _juzslpsgk, _0x06e2 in ipairs(_fzvizuvyxbvu.Part:GetChildren()) do
			_0x06e2:Destroy()
		end
		local I11II11lI = _fzvizuvyxbvu.Part
		I11II11lI.Name = "krendelMacroPlacementQuery"
		I11II11lI.Anchored, I11II11lI.CanCollide, I11II11lI.CanTouch, I11II11lI.CanQuery = true, false, false, false
		I11II11lI.Transparency, I11II11lI.CastShadow = 1, false
		I11II11lI.CFrame = _0x1265905 * IIlllllI11l
		I11II11lI.Parent = Workspace
		_fzvizuvyxbvu.Source, _fzvizuvyxbvu.Offset = I11l1lIl1lI11, IIlllllI11l
		_fzvizuvyxbvu.Params = OverlapParams.new()
		_fzvizuvyxbvu.Params.FilterType = Enum.RaycastFilterType.Include
		_fzvizuvyxbvu.Params.RespectCanCollide = false
		_fzvizuvyxbvu.Params.CollisionGroup = I11l1lIl1lI11.CollisionGroup
	end)
	if not _0x184a then
		if _fzvizuvyxbvu.Part then
			pcall(_fzvizuvyxbvu.Part.Destroy, _fzvizuvyxbvu.Part)
		end
		return nil, tostring(_cvmvhz_)
	end
	Hub.PlacementProbe = _fzvizuvyxbvu
	return _fzvizuvyxbvu
end
function Hub.PlacementClear(ll1l111Ill)
	if not ll1l111Ill then
		return true
	end
	local _0x3559ac8 = Hub.Path(Workspace, "Game/Towers")
	if not _0x3559ac8 then
		return true
	end
	ll1l111Ill.Params.FilterDescendantsInstances = { _0x3559ac8 }
	local _0xd79c2, _eiserxrah = pcall(Workspace.GetPartsInPart, Workspace, ll1l111Ill.Part, ll1l111Ill.Params)
	if not _0xd79c2 then
		return nil, "Placement geometry query failed: " .. tostring(_eiserxrah)
	end
	for _l1l1Il11, _I1l11II1lIl in ipairs(_eiserxrah) do
		if _I1l11II1lIl:IsA("BasePart") and _I1l11II1lIl:IsDescendantOf(_0x3559ac8) then
			return false, _I1l11II1lIl.Parent and _I1l11II1lIl.Parent.Name or _I1l11II1lIl.Name
		end
	end
	return true
end
function Hub.WaitPlacementResources(_hzeleubljwy, _yukblcurlh, _kxzizhjkjxf, _1IIIIll1IlIl, _nxjxxvp)
	local _0x3e2ae553
	local _0xf0d15df5, _0x8c891, Il1lIlIl
	local _o_mx_ugn_, _IIIlI1l = Hub.WaitUntil(function()
		_0x3e2ae553 = Hub.UnitCost(_hzeleubljwy.Name, Hub.Units[_yukblcurlh]) or _hzeleubljwy.Cost or 0
		local II1IlIIl = Hub.MacroCash()
		local _roggwdv_gu = Hub.GUI("Stats/OtherUI/Towers")
		local l1l1lIIll1l1I, _0xdf447592
		if _roggwdv_gu then
			l1l1lIIll1l1I, _0xdf447592 = _roggwdv_gu.Text:match("(%d+)%s*/%s*(%d+)")
		end
		l1l1lIIll1l1I, _0xdf447592 = tonumber(l1l1lIIll1l1I), tonumber(_0xdf447592)
		if l1l1lIIll1l1I and _0xdf447592 and _0xdf447592 > 0 and l1l1lIIll1l1I >= _0xdf447592 then
			_0x8c891 = nil
			Hub.SetStatus(
				"Macro",
				string.format("%s | waiting for a free tower slot: %d/%d", _1IIIIll1IlIl, l1l1lIIll1l1I, _0xdf447592)
			)
			return false
		end
		if II1IlIIl < _0x3e2ae553 then
			_0x8c891 = nil
			Hub.SetStatus(
				"Macro",
				string.format("%s | waiting for money: %s / %s", _1IIIIll1IlIl, II1IlIIl, _0x3e2ae553)
			)
			return false
		end
		if os.clock() < math.max(Hub.NextMacroPlacementAt or 0, Hub.NextMacroUpgradeAt or 0) then
			_0x8c891 = nil
			Hub.SetStatus("Macro", _1IIIIll1IlIl .. " | synchronizing previous placement")
			return false
		end
		if _nxjxxvp then
			local _0x0a4b64b5, I1ll1lll1llIll = Hub.PlacementClear(_nxjxxvp)
			if _0x0a4b64b5 == nil then
				Il1lIlIl = I1ll1lll1llIll
				return true
			end
			if not _0x0a4b64b5 then
				_0x8c891 = nil
				_0xf0d15df5 = _0xf0d15df5 or os.clock()
				local _0x6a11cae = os.clock() - _0xf0d15df5
				Hub.SetStatus(
					"Macro",
					string.format(
						"%s | waiting for hitbox to clear: %s (%.1f/20s)",
						_1IIIIll1IlIl,
						tostring(I1ll1lll1llIll),
						_0x6a11cae
					)
				)
				if _0x6a11cae >= 20 then
					Il1lIlIl =
						"Recorded position remained blocked for 20s; move nearby towers or record with more spacing"
					return true
				end
				return false
			end
			_0x8c891 = _0x8c891 or os.clock()
			if os.clock() - _0x8c891 < 0.12 then
				Hub.SetStatus("Macro", _1IIIIll1IlIl .. " | checking stable clear hitbox")
				return false
			end
		end
		return true
	end, nil, _kxzizhjkjxf)
	if Il1lIlIl then
		return false, Il1lIlIl, _0x3e2ae553
	end
	return _o_mx_ugn_, _IIIlI1l, _0x3e2ae553
end
function Hub.ActionReady(_0x5f8b7d, _IIIIIl1l111ll, _0x0c14417, _llll1l1IllI11)
	if _0x0c14417 == "Money" then
		return true
	end
	local _mwtrnrylorj, IlIlllIIIl = tonumber(_0x5f8b7d.Wave) or 0, Hub.Wave()
	local _0x637e262 = _IIIIIl1l111ll
	if _llll1l1IllI11 and _llll1l1IllI11.TimeOrigin == "Wave1" then
		_0x637e262 = Hub.WaveStartTimes and Hub.WaveStartTimes[1]
		if not _0x637e262 then
			return _mwtrnrylorj == 0
		end
	end
	-- PlaybackShift растёт, когда игрок скипнул волну вручную: макро-часы
	-- подтягиваются вперёд, иначе действия пропущенной волны ждут впустую
	local _0x587f06c = Hub.GameClock() - _0x637e262 + (Hub.PlaybackShift or 0) >= (tonumber(_0x5f8b7d.Time) or 0)
	if _0x0c14417 == "Time" then
		return _0x587f06c
	end
	if IlIlllIIIl < _mwtrnrylorj then
		return false
	end
	if IlIlllIIIl > _mwtrnrylorj or _0x5f8b7d.Kind == "Skip" and Hub.SkipVoteComplete(_mwtrnrylorj) then
		return true
	end
	if tonumber(_0x5f8b7d.WaveTime) and Hub.WaveStartedGame then
		return Hub.GameClock() - Hub.WaveStartedGame >= math.max(0, _0x5f8b7d.WaveTime)
	end
	return _0x587f06c
end
-- Голосование за скип активно: в Stats/WaveSkipGui/Title видно "X/Y".
-- Нужен, чтобы отличить ручной скип от обычного конца волны.
function Hub.SkipVoteActive()
	local _0x4f1c = Hub.GUI("Stats/WaveSkipGui/Title")
	if not _0x4f1c then
		return false
	end
	local _0x9b2e, _0x31aa = _0x4f1c.Text:match("(%d+)%s*/%s*(%d+)")
	_0x31aa = tonumber(_0x31aa)
	return _0x31aa ~= nil and _0x31aa > 0 and (tonumber(_0x9b2e) or 0) > 0
end
-- Игрок скипнул волну сам (или авто-скип хаба): волна кончилась раньше, чем
-- её ждал макрос. Подтягиваем макро-часы к записанному времени новой волны,
-- чтобы действия пропущенной не отстреливались пачкой с опозданием.
function Hub.ShiftPlayback(_0x2d70)
	local _0x7b1f = Hub.LoadedProfile
	if not _0x7b1f or type(_0x7b1f.Actions) ~= "table" then
		return false
	end
	local _0x1c55
	for _, _0x6e2a in ipairs(_0x7b1f.Actions) do
		if (tonumber(_0x6e2a.Wave) or 0) >= _0x2d70 then
			local _0x3f7d = tonumber(_0x6e2a.Time) or 0
			if _0x1c55 == nil or _0x3f7d < _0x1c55 then
				_0x1c55 = _0x3f7d
			end
		end
	end
	if _0x1c55 == nil then
		return false
	end
	local _0x8a44 = Hub.GameClock() - (Hub.PlaybackOrigin or Hub.GameClock()) + (Hub.PlaybackShift or 0)
	if _0x1c55 <= _0x8a44 + 0.05 then
		return false
	end
	Hub.PlaybackShift = (Hub.PlaybackShift or 0) + (_0x1c55 - _0x8a44)
	Hub.LastManualSkip = { Wave = _0x2d70, Gained = _0x1c55 - _0x8a44, At = os.time() }
	Hub.SetStatus(
		"Macro",
		string.format("Manual skip on wave %d: macro fast-forwarded %.1fs", _0x2d70, _0x1c55 - _0x8a44)
	)
	return true
end
function Hub.SetToggle(IIl11lIll, lI1Il1I11lll)
	local _ygvgdueb = Hub.Widgets[IIl11lIll]
	if not _ygvgdueb then
		return
	end
	Hub.ChangingToggle = true
	pcall(function()
		_ygvgdueb:Set(lI1Il1I11lll)
	end)
	Hub.ChangingToggle = false
end
function Hub.StartPlayback()
	if Hub.Playing or Hub.Recording then
		Hub.Notify("Stop the active macro first")
		return false
	end
	if not Hub.Active() then
		Hub.SetStatus("Macro", "Waiting for match / intermission")
		return false, "wait"
	end
	if Hub.Auto and Hub.Auto.Busy() then
		Hub.SetStatus("Macro", "Waiting for outstanding Auto Play requests")
		return false, "wait"
	end
	local _weyctefiuob = Hub.Read(Hub.File(Settings.Profile))
	local _0x87e784 = Hub.ProfileOwner(Settings.Profile, _weyctefiuob, true)
	if not Hub.ValidProfile(_weyctefiuob) or #_weyctefiuob.Actions == 0 then
		Hub.Notify("Selected macro is empty or invalid")
		return false
	end
	Hub.LoadedProfile = _weyctefiuob
	Hub.LearnProfileCosts(_weyctefiuob)
	Hub.SortMacroActions(_weyctefiuob)
	Hub.Hydrate()
	local _fijfeeq, IlIlllI11 = Hub.CheckMacroLoadout(_weyctefiuob)
	if not _fijfeeq then
		Hub.PlaybackFailure, Hub.PlaybackCompleted = true, nil
		Hub.SetStatus("Macro", IlIlllI11)
		Hub.Notify(IlIlllI11)
		return false
	end
	local _adtpyiz = Settings.PlaybackMode
	if _adtpyiz ~= "Money" and (tonumber(_weyctefiuob.Actions[1].Wave) or 0) > 0 and Hub.Wave() < 1 then
		Hub.SetStatus("Macro", "Playback armed: waiting for wave 1")
		return false, "wait"
	end
	Hub.PlaybackFailure = nil
	Hub.PlaybackCompleted = nil
	Hub.PendingMacroPlacement = nil
	Hub.NextMacroUpgradeAt = nil
	Hub.NextMacroPlacementAt = nil
	Hub.MacroSpend = nil
	Hub.Playing = true
	Hub.Serial = Hub.Serial + 1
	if Settings.AutoPlayback then
		Hub.AutoPlayed = true
	end
	local _0xdca7b = Hub.Serial
	local l1Ill1IIl111 = Hub.GameClock()
	Hub.PlaybackOrigin, Hub.PlaybackShift = l1Ill1IIl111, 0
	Hub.LastManualSkip = nil
	-- Следим за ручным скипом: если волна сменилась, пока висело голосование
	-- (или перескочила сразу на несколько), игрок ускорил матч сам. Макро-часы
	-- подтягиваем, иначе весь остаток макроса едет с опозданием.
	task.spawn(function()
		local _0x7f21 = Hub.Wave()
		local _0x2c93 = false
		while Hub.Playing and Hub.Serial == _0xdca7b do
			task.wait(0.15)
			if not Hub.Playing or Hub.Serial ~= _0xdca7b then
				break
			end
			if Hub.SkipVoteActive() then
				_0x2c93 = true
			end
			local _0x5d8a = Hub.Wave()
			if _0x5d8a ~= _0x7f21 then
				if _0x2c93 or _0x5d8a > _0x7f21 + 1 then
					Hub.ShiftPlayback(_0x5d8a)
				end
				_0x2c93 = false
				_0x7f21 = _0x5d8a
			end
		end
	end)
	local _11l1I1Ill1I = { TimeOrigin = _weyctefiuob.TimeOrigin }
	local _0x3053215 = {}
	local _pjbn_qiqhcu = {}
	local llIll1111l11I1 = nil
	for _0x77fa, lIIIIIIIl11II in ipairs(Hub.Owned()) do
		_pjbn_qiqhcu[lIIIIIIIl11II.Id] = true
	end
	task.spawn(function()
		local IlI1I1lIlII1ll, _0xf8d73d6 = "starting", "macro"
		local _hqqgfoscsnb, Il1I1IIl111 = pcall(function()
			for _IlII11Illl1l, _imvpelsfdjpao in ipairs(_weyctefiuob.Actions) do
				_0xf8d73d6 = string.format(
					"Action %d/%d | %s %s",
					_IlII11Illl1l,
					#_weyctefiuob.Actions,
					_imvpelsfdjpao.Kind,
					_imvpelsfdjpao.Name or _imvpelsfdjpao.Key or "WaveSkip"
				)
				IlI1I1lIlII1ll = "waiting for playback condition"
				Hub.SetStatus(
					"Macro",
					string.format(
						"Playing %s: %d/%d | %s",
						Settings.Profile,
						_IlII11Illl1l,
						#_weyctefiuob.Actions,
						_imvpelsfdjpao.Kind
					)
				)
				Hub.PlaybackIndex = _IlII11Illl1l
				Hub.PlaybackTotal = #_weyctefiuob.Actions
				local _hhjhdcva, _skthzjdv = true, nil
				if _adtpyiz ~= "Money" then
					_hhjhdcva, _skthzjdv = Hub.WaitUntil(function()
						local _zpsumyku = Hub.ActionReady(
							_imvpelsfdjpao,
							Hub.PlaybackOrigin or l1Ill1IIl111,
							_adtpyiz,
							_11l1I1Ill1I
						)
						if not _zpsumyku then
							Hub.SetStatus("Macro", _0xf8d73d6 .. " | waiting for recorded " .. _adtpyiz .. " schedule")
						end
						return _zpsumyku
					end, nil, _0xdca7b)
					assert(_hhjhdcva, "Playback condition not reached (wave / time / money)")
				end
				if _imvpelsfdjpao.Kind == "Place" then
					IlI1I1lIlII1ll = "waiting for equipped loadout"
					local ll1lIIl1I1lI1, IIl1ll1l = Hub.WaitForUnit(_imvpelsfdjpao, _0xdca7b, _0x87e784)
					assert(
						ll1lIIl1I1lI1,
						IIl1ll1l
							or "Cannot resolve equipped unit: "
								.. _imvpelsfdjpao.Name
								.. "; refresh loadout / equip the recorded unit"
					)
					local _vvxeuzoekzp = CFrame.new(unpack(_imvpelsfdjpao.CFrame))
					local _0x5c2d14fd = type(_imvpelsfdjpao.Pos) == "table" and Vector3.new(unpack(_imvpelsfdjpao.Pos))
						or _vvxeuzoekzp.Position
					local l11lI11IlIl11I, _0x616d =
						Hub.MakePlacementProbe(_imvpelsfdjpao.Name, _vvxeuzoekzp, ll1lIIl1I1lI1)
					local _0x8258a8, I1l1I111I
					local _0x1687 = {}
					for _0x182841, _fezkqdc in ipairs(Hub.Owned()) do
						_0x1687[_fezkqdc.Id] = true
					end
					local _0xb364801 = {}
					local _0x6b016 = Hub.Path(Workspace, "Game/Towers")
					if _0x6b016 then
						for _ynzzcvanij, _bmtwckkct_nn in ipairs(_0x6b016:GetChildren()) do
							_0xb364801[_bmtwckkct_nn.Name] = true
						end
					end
					local _qvmbnzowtfsjk = {}
					for _sebwpwineghy = 1, 5 do
						IlI1I1lIlII1ll = "waiting for placement money / tower slot / clear hitbox"
						local _llI1II1Il
						_hhjhdcva, _skthzjdv, _llI1II1Il = Hub.WaitPlacementResources(
							_imvpelsfdjpao,
							ll1lIIl1I1lI1,
							_0xdca7b,
							_0xf8d73d6,
							l11lI11IlIl11I
						)
						assert(_hhjhdcva, _skthzjdv)
						IlI1I1lIlII1ll = "sending placement"
						local _llI111111
						_vvxeuzoekzp, _0x5c2d14fd, _llI111111 = Hub.AdjustMacroPlacement(_vvxeuzoekzp, _0x5c2d14fd)
						local _0xc065036 = Hub.Cash()
						Hub.LastMacroPlacement = {
							Name = _imvpelsfdjpao.Name,
							RecordedUnitId = _imvpelsfdjpao.UnitId,
							SentUnitId = ll1lIIl1I1lI1,
							LoadoutSource = Hub.LoadoutSource
								or (Hub.InventoryData and "local replica" or "recorded UUID fallback"),
							Cash = _0xc065036,
							AvailableCash = Hub.MacroCash(),
							Cost = _llI1II1Il or _imvpelsfdjpao.Cost,
							SentAt = os.clock(),
							Frame = _imvpelsfdjpao.CFrame,
							Pos = { _0x5c2d14fd.X, _0x5c2d14fd.Y, _0x5c2d14fd.Z },
							GeometryChecked = l11lI11IlIl11I ~= nil,
							GeometryNote = _0x616d,
							Adjustment = { _llI111111.X, _llI111111.Y, _llI111111.Z },
							Confirmed = false,
						}
						Hub.NextMacroPlacementAt = os.clock() + 0.5
						Hub.NextMacroUpgradeAt = os.clock() + 0.35
						if _sebwpwineghy > 1 then
							_0x8258a8, I1l1I111I =
								Hub.FindPlacement(_imvpelsfdjpao, _pjbn_qiqhcu, Hub.PendingMacroPlacement)
							assert(not I1l1I111I, I1l1I111I)
							if _0x8258a8 then
								break
							end
						end
						local _0xe1e7ee8 = {
							Name = _imvpelsfdjpao.Name,
							UnitId = ll1lIIl1I1lI1,
							Position = _0x5c2d14fd,
							Before = _0x1687,
							SentAt = os.clock(),
						}
						Hub.PendingMacroPlacement = _0xe1e7ee8
						Hub.LastMacroPlacement.Attempt = _sebwpwineghy
						Hub.LastMacroPlacement.Attempts = _qvmbnzowtfsjk
						_qvmbnzowtfsjk[#_qvmbnzowtfsjk + 1] = { Number = _sebwpwineghy, At = os.clock() }
						local _khvwnzyymo, ll11lI1IllI1l = Hub.Fire(
							"TowerAdd",
							{
								Name = _imvpelsfdjpao.Name,
								UnitId = ll1lIIl1I1lI1,
								Pos = _0x5c2d14fd,
								CFrame = _vvxeuzoekzp,
							}
						)
						if not _khvwnzyymo then
							Hub.PendingMacroPlacement = nil
						end
						assert(_khvwnzyymo, ll11lI1IllI1l)
						Hub.ReserveMacroSpend(_0xc065036, _llI1II1Il or _imvpelsfdjpao.Cost)
						IlI1I1lIlII1ll = "waiting for TowerAdd confirmation"
						_hhjhdcva, _skthzjdv = Hub.WaitUntil(function()
							_0x8258a8, I1l1I111I = Hub.FindPlacement(_imvpelsfdjpao, _pjbn_qiqhcu, _0xe1e7ee8)
							if
								not _0x8258a8
								and not I1l1I111I
								and not _0xe1e7ee8.Refreshed
								and os.clock() - _0xe1e7ee8.SentAt >= 1.5
							then
								_0xe1e7ee8.Refreshed = true
								Hub.Hydrate(true)
								if Hub.Serial ~= _0xdca7b or not Hub.Playing then
									return false
								end
								_0x8258a8, I1l1I111I = Hub.FindPlacement(_imvpelsfdjpao, _pjbn_qiqhcu, _0xe1e7ee8)
							end
							return _0x8258a8 ~= nil or I1l1I111I ~= nil or _0xe1e7ee8.PlacementRejected == true
						end, 2, _0xdca7b)
						assert(not I1l1I111I, I1l1I111I)
						if _0xe1e7ee8.PlacementRejected and not _0x8258a8 then
							Hub.Hydrate(true)
							assert(Hub.Playing and Hub.Serial == _0xdca7b, "Cancelled / match ended")
							_0x8258a8, I1l1I111I = Hub.FindPlacement(_imvpelsfdjpao, _pjbn_qiqhcu, _0xe1e7ee8)
							assert(not I1l1I111I, I1l1I111I)
						end
						_hhjhdcva = _0x8258a8 ~= nil
						_qvmbnzowtfsjk[#_qvmbnzowtfsjk].Rejected = _0xe1e7ee8.PlacementRejected == true
						_qvmbnzowtfsjk[#_qvmbnzowtfsjk].Notice = _0xe1e7ee8.RejectionNotice
						assert(Hub.Playing and Hub.Serial == _0xdca7b, "Cancelled / match ended")
						local _auhqnosda = _0xe1e7ee8.PlacementRejected == true
						if not _0x8258a8 and not _auhqnosda and _sebwpwineghy < 5 then
							local _kbcgnqy = Hub.Hydrate(true)
							assert(Hub.Playing and Hub.Serial == _0xdca7b, "Cancelled / match ended")
							_0x8258a8, I1l1I111I = Hub.FindPlacement(_imvpelsfdjpao, _pjbn_qiqhcu, _0xe1e7ee8)
							assert(not I1l1I111I, I1l1I111I)
							local _xyibazszvejj = Hub.Path(Workspace, "Game/Towers")
							local _0x7806d7 = false
							if _xyibazszvejj then
								for _yrudbjz, _1l11IlIllIIlI in ipairs(_xyibazszvejj:GetChildren()) do
									if not _0xb364801[_1l11IlIllIIlI.Name] and not Hub.Towers[_1l11IlIllIIlI.Name] then
										_0x7806d7 = true
										break
									end
								end
							end
							_auhqnosda = _kbcgnqy == true and _xyibazszvejj ~= nil and not _0x7806d7
							_qvmbnzowtfsjk[#_qvmbnzowtfsjk].SnapshotOK = _kbcgnqy == true
							_qvmbnzowtfsjk[#_qvmbnzowtfsjk].UnidentifiedModel = _0x7806d7
							_qvmbnzowtfsjk[#_qvmbnzowtfsjk].SilentRetry = _auhqnosda and not _0x8258a8 or false
						end
						if not _0x8258a8 and _auhqnosda and _sebwpwineghy < 5 then
							Hub.MacroSpend = nil
							Hub.SetStatus(
								"Macro",
								_0xf8d73d6 .. " | waiting to retry placement (" .. _sebwpwineghy + 1 .. "/5)"
							)
							local _0x79bc1 = Hub.WaitUntil(function()
								return os.clock() - _0xe1e7ee8.SentAt >= 0.6
							end, 2, _0xdca7b)
							assert(_0x79bc1, "Cancelled / match ended")
							if not l11lI11IlIl11I then
								l11lI11IlIl11I, _0x616d =
									Hub.MakePlacementProbe(_imvpelsfdjpao.Name, _vvxeuzoekzp, ll1lIIl1I1lI1)
							end
						else
							if not _hhjhdcva and type(writefile) == "function" then
								pcall(function()
									Hub.LastMacroPlacement.CurrentCash = Hub.Cash()
									Hub.LastMacroPlacement.LoadoutGC = Hub.LoadoutGC
									Hub.LastMacroPlacement.Notices = _0xe1e7ee8.Notices
									Hub.LastMacroPlacement.ServerMessage = _0xe1e7ee8.RejectionNotice
									Hub.LastMacroPlacement.Mode = _adtpyiz
									Hub.LastMacroPlacement.Action = _IlII11Illl1l
									Hub.LastMacroPlacement.Refreshed = _0xe1e7ee8.Refreshed
									Hub.LastMacroPlacement.Nearby = {}
									for lll1l1I1I1I1I, _111l1II in ipairs(Hub.Owned()) do
										local _qrmsaxhzdt = Hub.Position(_111l1II)
										if _qrmsaxhzdt then
											local I1I1llIllIIll = (_qrmsaxhzdt - _0x5c2d14fd).Magnitude
											if I1I1llIllIIll < 10 or _111l1II.Name == _imvpelsfdjpao.Name then
												table.insert(
													Hub.LastMacroPlacement.Nearby,
													{
														Id = _111l1II.Id,
														Name = _111l1II.Name,
														UnitId = _111l1II.UnitId,
														Distance = I1I1llIllIIll,
														Level = _111l1II.Level,
														Before = _0x1687[_111l1II.Id] or false,
													}
												)
											end
										end
									end
									writefile(
										"CameraTD_Macro_Debug.json",
										HttpService:JSONEncode(Hub.LastMacroPlacement)
									)
								end)
							end
							assert(
								_hhjhdcva,
								"Placement unconfirmed for "
									.. _imvpelsfdjpao.Name
									.. (_0xe1e7ee8.RejectionNotice and " | server: " .. _0xe1e7ee8.RejectionNotice or " | no creation receipt after recovery read")
									.. ". Attempts: "
									.. _sebwpwineghy
									.. "/5. Details: CameraTD_Macro_Debug.json"
							)
							Hub.PendingMacroPlacement = nil
							Hub.ClearPlacementProbe()
							Hub.LastMacroPlacement.Confirmed = true
							break
						end
					end
					Hub.PendingMacroPlacement = nil
					Hub.ClearPlacementProbe()
					Hub.LastMacroPlacement.Confirmed = _0x8258a8 ~= nil
					_0x3053215[_imvpelsfdjpao.Key] = _0x8258a8.Id
					_pjbn_qiqhcu[_0x8258a8.Id] = true
				elseif _imvpelsfdjpao.Kind == "Skip" then
					IlI1I1lIlII1ll = "waiting for recorded skip wave / vote"
					_hhjhdcva, _skthzjdv = Hub.PlayRecordedSkip(_imvpelsfdjpao, _0xdca7b)
					assert(_hhjhdcva, _skthzjdv)
				else
					local _cqufrpelxpdx = _0x3053215[_imvpelsfdjpao.Key]
					local _1I1lIl11111 = _cqufrpelxpdx and Hub.Towers[_cqufrpelxpdx]
					assert(_1I1lIl11111, "Missing recorded tower " .. _imvpelsfdjpao.Key)
					if _imvpelsfdjpao.Kind == "Upgrade" then
						while (tonumber(_1I1lIl11111.Level) or 1) < _imvpelsfdjpao.Level do
							local _0xfcdb = tonumber(_1I1lIl11111.Level) or 1
							IlI1I1lIlII1ll = "waiting for upgrade money"
							_hhjhdcva, _skthzjdv = Hub.WaitFunds(function()
								_1I1lIl11111 = Hub.Towers[_cqufrpelxpdx] or _1I1lIl11111
								return Hub.UpgradeCost(_1I1lIl11111) or _imvpelsfdjpao.Cost or 0
							end, llIll1111l11I1, _0xdca7b, _0xf8d73d6)
							assert(_hhjhdcva, _skthzjdv)
							_hhjhdcva, _skthzjdv = Hub.WaitUpgradeCadence(_0xdca7b, _0xf8d73d6)
							assert(_hhjhdcva, _skthzjdv)
							_1I1lIl11111 = Hub.Towers[_cqufrpelxpdx] or _1I1lIl11111
							if (tonumber(_1I1lIl11111.Level) or 1) >= _imvpelsfdjpao.Level then
								break
							end
							_0xfcdb = tonumber(_1I1lIl11111.Level) or 1
							IlI1I1lIlII1ll = "sending upgrade"
							local _yvlsbeasyukzh = Hub.Cash()
							local _1lI11I1l1 = Hub.UpgradeCost(_1I1lIl11111) or _imvpelsfdjpao.Cost or 0
							local _0x0febe = os.clock()
							local IllI1Il111 = false
							Hub.LastMacroUpgrade = {
								Action = _IlII11Illl1l,
								Name = _1I1lIl11111.Name,
								Id = _cqufrpelxpdx,
								From = _0xfcdb,
								Target = _imvpelsfdjpao.Level,
								SentAt = _0x0febe,
								Cash = _yvlsbeasyukzh,
								Cost = _1lI11I1l1,
								Mode = _adtpyiz,
							}
							local _lllIlIlI1I1Il, _eclukhsygabw = Hub.Fire("TowerUpgrade", { Id = _cqufrpelxpdx })
							assert(_lllIlIlI1I1Il, _eclukhsygabw)
							Hub.NextMacroUpgradeAt = os.clock() + 0.35
							Hub.ReserveMacroSpend(_yvlsbeasyukzh, _1lI11I1l1)
							IlI1I1lIlII1ll = "waiting for TowerUpgrade confirmation"
							_hhjhdcva, _skthzjdv = Hub.WaitUntil(function()
								_1I1lIl11111 = Hub.Towers[_cqufrpelxpdx]
								if
									_1I1lIl11111
									and (tonumber(_1I1lIl11111.Level) or 1) <= _0xfcdb
									and not IllI1Il111
									and os.clock() - _0x0febe >= 2
								then
									IllI1Il111 = true
									Hub.Hydrate(true)
									if Hub.Serial ~= _0xdca7b or not Hub.Playing then
										return false
									end
									_1I1lIl11111 = Hub.Towers[_cqufrpelxpdx]
								end
								return _1I1lIl11111 and (tonumber(_1I1lIl11111.Level) or 1) > _0xfcdb
							end, 12, _0xdca7b)
							if not _hhjhdcva and type(writefile) == "function" then
								pcall(function()
									Hub.LastMacroUpgrade.CurrentCash = Hub.Cash()
									Hub.LastMacroUpgrade.CurrentLevel = _1I1lIl11111 and _1I1lIl11111.Level
									Hub.LastMacroUpgrade.Refreshed = IllI1Il111
									writefile(
										"CameraTD_Macro_Upgrade_Debug.json",
										HttpService:JSONEncode(Hub.LastMacroUpgrade)
									)
								end)
							end
							assert(
								_hhjhdcva,
								"Upgrade unconfirmed for "
									.. tostring(_1I1lIl11111 and _1I1lIl11111.Name or _imvpelsfdjpao.Key)
									.. " | level "
									.. _0xfcdb
									.. " -> "
									.. _imvpelsfdjpao.Level
									.. "; details: CameraTD_Macro_Upgrade_Debug.json"
							)
						end
					elseif _imvpelsfdjpao.Kind == "Target" then
						for _0x3609552 = 1, 12 do
							if _1I1lIl11111.TargetMode == _imvpelsfdjpao.Target then
								break
							end
							_hhjhdcva, _skthzjdv = Hub.WaitUpgradeCadence(_0xdca7b, _0xf8d73d6)
							assert(_hhjhdcva, _skthzjdv)
							IlI1I1lIlII1ll = "waiting for TowerTarget confirmation"
							local _shqyfqvh = _1I1lIl11111.TargetMode
							local l1lllI1IlI1I, _0xc445b33 = Hub.Fire("TowerTarget", { Id = _cqufrpelxpdx })
							assert(l1lllI1IlI1I, _0xc445b33)
							Hub.NextMacroUpgradeAt = os.clock() + 0.35
							_hhjhdcva, _skthzjdv = Hub.WaitUntil(function()
								_1I1lIl11111 = Hub.Towers[_cqufrpelxpdx]
								return _1I1lIl11111 and _1I1lIl11111.TargetMode ~= _shqyfqvh
							end, 5, _0xdca7b)
							assert(_hhjhdcva, _skthzjdv)
						end
						assert(_1I1lIl11111.TargetMode == _imvpelsfdjpao.Target, "Target mode could not be reached")
					elseif _imvpelsfdjpao.Kind == "Relocate" then
						IlI1I1lIlII1ll = "waiting for Relocate money / cooldown / landing"
						local _0x069c4, ___qaxzay =
							Hub.PlayRelocate(_imvpelsfdjpao, _cqufrpelxpdx, _0xdca7b, _0xf8d73d6)
						assert(_0x069c4, ___qaxzay)
						_0x3053215[_imvpelsfdjpao.Key] = _0x069c4
						_pjbn_qiqhcu[_0x069c4] = true
					elseif _imvpelsfdjpao.Kind == "Sell" then
						IlI1I1lIlII1ll = "waiting for TowerRemove confirmation"
						local l1IIlIll1, l11l1l111II = Hub.Fire("TowerSell", { Id = _cqufrpelxpdx })
						assert(l1IIlIll1, l11l1l111II)
						_hhjhdcva, _skthzjdv = Hub.WaitUntil(function()
							return Hub.Removed[_cqufrpelxpdx] ~= nil
						end, 10, _0xdca7b)
						assert(_hhjhdcva, _skthzjdv)
					end
				end
				_11l1I1Ill1I.Previous, _11l1I1Ill1I.CompletedAt = _imvpelsfdjpao, Hub.GameClock()
			end
		end)
		if Hub.Serial == _0xdca7b then
			Hub.PendingMacroPlacement = nil
			Hub.PendingMacroRelocate = nil
			Hub.ClearPlacementProbe()
			Hub.Playing = false
			Hub.PlaybackFailure = not _hqqgfoscsnb and true or nil
			Hub.PlaybackCompleted = _hqqgfoscsnb and true or nil
			if _hqqgfoscsnb then
				Hub.Auto.NextAt = 0
				Hub.PlaybackIndex = 0
			end
			local _0xf8c6253 = tostring(Il1I1IIl111):gsub("^.-:%d+:%s*", "")
			Hub.SetStatus(
				"Macro",
				_hqqgfoscsnb and "Playback complete"
					or string.format(
						"Stopped: %s | %s | cash %s | %s",
						_0xf8d73d6,
						IlI1I1lIlII1ll,
						Hub.Cash(),
						_0xf8c6253
					)
			)
		end
	end)
	return true
end
function Hub.TradingReturnStep(_0x23631229)
	if
		game.PlaceId ~= Hub.TradingId
		or not Settings.AutoPlayback
		or not Hub.Running
		or Hub.Teleporting
		or Hub.TradingReturnBusy
		or _0x23631229 < (Hub.Next.TradingReturn or 0)
	then
		return
	end
	Hub.Next.TradingReturn = _0x23631229 + 15
	Hub.TradingReturnBusy = true
	local _0x024080, _faatxye = pcall(function()
		Hub.QueueTeleport()
		game:GetService("TeleportService"):Teleport(Hub.LobbyId, LocalPlayer)
	end)
	Hub.TradingReturnBusy = false
	Hub.SetStatus(
		"Lobby",
		_0x024080 and "Auto Playback: returning from Trading Plaza" or "Trading Plaza return failed; retrying in 15s"
	)
end
function Hub.AutoPlaybackStep(_0xec44fb4b, _0xad6f4a6)
	if
		_0xec44fb4b
		and Settings.AutoPlayback
		and not Hub.AutoPlayed
		and not Hub.Recording
		and not Hub.Playing
		and _0xad6f4a6 >= (Hub.Next.AutoPlayback or 0)
	then
		local _aiflthepa, Ill1I11I1lI = Hub.StartPlayback()
		Hub.Next.AutoPlayback = _0xad6f4a6 + (Ill1I11I1lI == "wait" and 0.3 or 10)
		Hub.AutoPlayed = _aiflthepa or Ill1I11I1lI ~= "wait" or nil
	end
end
function Hub.ConfigUnit(_zqpzmgkgegz_h)
	local _0x9330d85 = Hub.Path(TweenService, "ModuleLoader/Configs/Config")
	if not _0x9330d85 then
		return nil
	end
	if _0x9330d85:IsA("ModuleScript") then
		if not Hub.Config then
			local _0xeefba7, __dookqzwem = pcall(require, _0x9330d85)
			if _0xeefba7 then
				Hub.Config = __dookqzwem
			end
		end
		local _mbhbnfgfho = Hub.Config
		if type(_mbhbnfgfho) == "table" and type(_mbhbnfgfho.Towers) == "table" then
			return _mbhbnfgfho.Towers[_zqpzmgkgegz_h]
		end
	end
	local Illl1IlII1 = Hub.Path(_0x9330d85, "Towers/" .. _zqpzmgkgegz_h)
	if Illl1IlII1 then
		local __bgahdq = Illl1IlII1:IsA("ModuleScript") and Illl1IlII1 or Illl1IlII1:FindFirstChild("Config")
		if __bgahdq and __bgahdq:IsA("ModuleScript") then
			Hub.ConfigUnits = Hub.ConfigUnits or {}
			if not Hub.ConfigUnits[_zqpzmgkgegz_h] then
				local _vmnmouv, _hjziwzrcjxh_e = pcall(require, __bgahdq)
				if _vmnmouv then
					Hub.ConfigUnits[_zqpzmgkgegz_h] = _hjziwzrcjxh_e
				end
			end
			return Hub.ConfigUnits[_zqpzmgkgegz_h]
		end
	end
end
function Hub.UnitCost(_ncklnnxxv, _0x66ff)
	local _0xba68 = Hub.ConfigUnit(_ncklnnxxv)
	if type(_0xba68) == "table" then
		local _0x1277be8 = _0xba68[1] or _0xba68.Stats or _0xba68
		local I1lI1llI11III = type(_0x1277be8) == "table" and tonumber(_0x1277be8.Price or _0x1277be8.Cost)
		if I1lI1llI11III and I1lI1llI11III > 0 then
			return I1lI1llI11III
		end
	end
	local function _0x1aa6f(_otuoaihdk)
		local l1I1I1I11ll = tonumber(_otuoaihdk.Equipped)
		if not l1I1I1I11ll or l1I1I1I11ll < 1 or l1I1I1I11ll > 5 or l1I1I1I11ll % 1 ~= 0 then
			return nil
		end
		local _IIII11IlI1lll = Hub.GUI("Slots/Slot" .. string.format("%d", l1I1I1I11ll) .. "/TroopFrame/Price")
		local lI111lI11l1 = _IIII11IlI1lll and _IIII11IlI1lll.Text:gsub(",", ""):match("[%d%.]+")
		local l1l11IIl = tonumber(lI111lI11l1)
		if l1l11IIl and l1l11IIl > 0 then
			return l1l11IIl
		end
	end
	if _0x66ff then
		local _0x86e004 = _0x1aa6f(_0x66ff)
		if _0x86e004 then
			return _0x86e004
		end
	else
		for _0xf957, _0xefe122a in ipairs(Hub.Equipped()) do
			if _0xefe122a.Name == _ncklnnxxv then
				local _I1l1IIII1 = _0x1aa6f(_0xefe122a)
				if _I1l1IIII1 then
					return _I1l1IIII1
				end
			end
		end
	end
	return Hub.KnownCosts[_ncklnnxxv] and Hub.KnownCosts[_ncklnnxxv][1] or nil
end
function Hub.UpgradeCost(lIIIIIlll)
	if not lIIIIIlll then
		return nil
	end
	local lIlIl11lll = Hub.ConfigUnit(lIIIIIlll.Name)
	local _juswveb = type(lIlIl11lll) == "table" and (lIlIl11lll.Upgrades or lIlIl11lll.Levels or lIlIl11lll)
	local _0x43c55d7 = type(_juswveb) == "table" and _juswveb[(tonumber(lIIIIIlll.Level) or 1) + 1]
	local _cske_zo = type(_0x43c55d7) == "table" and tonumber(_0x43c55d7.Price or _0x43c55d7.Cost)
	if _cske_zo ~= nil then
		return _cske_zo
	end
	local IIll111ll = Hub.KnownCosts[lIIIIIlll.Name]
	return IIll111ll and IIll111ll[(tonumber(lIIIIIlll.Level) or 1) + 1] or nil
end
function Hub.Maps()
	local _pyff_rf, _0x6360 = {}, {}
	local _uvgmdfd = Workspace:FindFirstChild("Elevators")
	for _0xfac0, _0xe9799 in ipairs(_uvgmdfd and _uvgmdfd:GetChildren() or {}) do
		local _0x0476d1a3 = _0xe9799:GetAttribute("Map")
		if type(_0x0476d1a3) == "string" and not _0x6360[_0x0476d1a3] then
			_0x6360[_0x0476d1a3] = true
			table.insert(_pyff_rf, _0x0476d1a3)
		end
	end
	if #_pyff_rf == 0 then
		_pyff_rf = { "Toilet City", "Desert", "Cameraman HQ", "Halloween Town", "Toilet HQ" }
	end
	table.sort(_pyff_rf)
	return _pyff_rf
end
function Hub.CircleOccupied(_jjtbcfp, _mhazxzuwteu)
	if (tonumber(_jjtbcfp:GetAttribute("Players")) or 0) > (_mhazxzuwteu and 1 or 0) then
		return true
	end
	local _0xf5744 = _jjtbcfp:GetAttribute("Host")
	if
		_0xf5744
		and tostring(_0xf5744) ~= ""
		and tostring(_0xf5744) ~= "0"
		and tostring(_0xf5744) ~= tostring(LocalPlayer.UserId)
		and tostring(_0xf5744) ~= LocalPlayer.Name
	then
		return true
	end
	local Il11lIlI1Il = _jjtbcfp:FindFirstChild("Pad")
	if not Il11lIlI1Il or not Players.GetPlayers then
		return false
	end
	local _uvfattd, _0xe146
	if Il11lIlI1Il:IsA("Model") then
		_uvfattd, _0xe146 = Il11lIlI1Il:GetBoundingBox()
	elseif Il11lIlI1Il:IsA("BasePart") then
		_uvfattd, _0xe146 = Il11lIlI1Il.CFrame, Il11lIlI1Il.Size
	end
	if not _uvfattd or not _0xe146 then
		return false
	end
	local l11111lI1ll1I = math.max(6, math.max(_0xe146.X, _0xe146.Z) / 2)
	for _I1IlI1IlIl, II1llI1II1lll in ipairs(Players:GetPlayers()) do
		if II1llI1II1lll ~= LocalPlayer then
			local lIll11IIII1 = II1llI1II1lll.Character and II1llI1II1lll.Character:FindFirstChild("HumanoidRootPart")
			if lIll11IIII1 then
				local _0xbf5e17f = lIll11IIII1.Position - _uvfattd.Position
				if
					math.abs(_0xbf5e17f.Y) <= 10
					and Vector3.new(_0xbf5e17f.X, 0, _0xbf5e17f.Z).Magnitude <= l11111lI1ll1I
				then
					return true
				end
			end
		end
	end
	return false
end
local function _0x7daf()
	local l1I1IllI, _l11Ill1IlIIl, _0x39462, lllIlIIII1, _0xdd91e, _0xf8cfeb6
	local function lIlIl111I(_xnckbylbhhq)
		return Vector3.new(_xnckbylbhhq.X, 0, _xnckbylbhhq.Z)
	end
	local function _krcsiwpikwjd()
		l1I1IllI, _l11Ill1IlIIl, _0x39462, lllIlIIII1, _0xdd91e, _0xf8cfeb6 = nil, nil, nil, nil, nil, nil
	end
	local function _upcemaxbbxs(_l111lIl11IIl, lIl1Il1llllIII, _0x0455f4)
		local IIllIllI1l1 = _l111lIl11IIl.SeatPart
		local _0x982a2ed = IIllIllI1l1 ~= nil or _l111lIl11IIl.Sit
		if l1I1IllI ~= lIl1Il1llllIII then
			_krcsiwpikwjd()
		end
		if _0x982a2ed then
			local l1lIl1ll11I = os.clock()
			if not l1I1IllI then
				l1I1IllI, _l11Ill1IlIIl, lllIlIIII1, _0xf8cfeb6 =
					lIl1Il1llllIII, IIllIllI1l1 and IIllIllI1l1.Position or lIl1Il1llllIII.Position, l1lIl1ll11I + 2, 0
			end
			if l1lIl1ll11I >= lllIlIIII1 then
				_krcsiwpikwjd()
				return false
			end
			if not _0xdd91e or l1lIl1ll11I >= _0xdd91e then
				_0xdd91e = l1lIl1ll11I + 0.35
				_l111lIl11IIl.Sit = false
				_l111lIl11IIl.Jump = true
				_l111lIl11IIl:ChangeState(Enum.HumanoidStateType.Jumping)
			end
			_0x39462 = nil
			return true
		end
		if not l1I1IllI then
			return false
		end
		local __wfeifpgxowb = os.clock()
		if not _0x39462 then
			local _0x1afde4f = game:GetService("Workspace")
			local I1lIl1lI1I1 = RaycastParams.new()
			I1lIl1lI1I1.FilterType = Enum.RaycastFilterType.Exclude
			I1lIl1lI1I1.FilterDescendantsInstances = { _l111lIl11IIl.Parent }
			I1lIl1lI1I1.RespectCanCollide = true
			local _0x9a1aa74b = lIlIl111I(lIl1Il1llllIII.CFrame.LookVector)
			if _0x9a1aa74b.Magnitude < 0.1 then
				_0x9a1aa74b = Vector3.new(0, 0, 1)
			end
			_0x9a1aa74b = _0x9a1aa74b.Unit
			local l1llIIl1lII = Vector3.new(-_0x9a1aa74b.Z, 0, _0x9a1aa74b.X)
			local _0xc17e = {
				_0x9a1aa74b,
				l1llIIl1lII,
				l1llIIl1lII * -1,
				_0x9a1aa74b * -1,
				(_0x9a1aa74b + l1llIIl1lII).Unit,
				(_0x9a1aa74b - l1llIIl1lII).Unit,
				(l1llIIl1lII - _0x9a1aa74b).Unit,
				(_0x9a1aa74b + l1llIIl1lII).Unit * -1,
			}
			for _0x5a4c = 0, #_0xc17e - 1 do
				local _xbcwlvw = _0xc17e[(_0xf8cfeb6 + _0x5a4c) % #_0xc17e + 1]
				local _flrqdaafzicj = _xbcwlvw * 10
				local lI1lI111 = lIl1Il1llllIII.Position + _flrqdaafzicj
				local l11lII11 =
					_0x1afde4f:Raycast(lI1lI111 + Vector3.new(0, 2, 0), Vector3.new(0, -10, 0), I1lIl1lI1I1)
				if
					l11lII11
					and l11lII11.Normal.Y >= 0.6
					and not l11lII11.Instance:IsA("Seat")
					and not l11lII11.Instance:IsA("VehicleSeat")
					and lIlIl111I(lI1lI111 - _l11Ill1IlIIl).Magnitude >= 8
					and not _0x1afde4f:Raycast(lIl1Il1llllIII.Position, _flrqdaafzicj, I1lIl1lI1I1)
				then
					_0x39462, lllIlIIII1, _0xf8cfeb6 = lI1lI111, __wfeifpgxowb + 1.1, _0xf8cfeb6 + _0x5a4c + 1
					break
				end
			end
			if not _0x39462 then
				_krcsiwpikwjd()
				return false
			end
		end
		local _0x21ad2bc = lIlIl111I(_0x39462 - lIl1Il1llllIII.Position)
		if _0x21ad2bc.Magnitude <= 2 then
			_krcsiwpikwjd()
			return false, true
		end
		if __wfeifpgxowb >= lllIlIIII1 then
			if _0xf8cfeb6 < 8 then
				_0x39462 = nil
				return true
			end
			_krcsiwpikwjd()
			return false, true
		end
		if _0x0455f4 then
			_l111lIl11IIl:Move(_0x21ad2bc.Unit, false)
		else
			_l111lIl11IIl:MoveTo(_0x39462)
		end
		return true
	end
	return _upcemaxbbxs, _krcsiwpikwjd
end
local l1IlIl1I11, _hgvwuggu_w = _0x7daf()
function Hub.CancelJoinWalk()
	_hgvwuggu_w()
	local lIlIlll1l = Hub.JoinWalk
	Hub.JoinWalk = nil
	if lIlIlll1l and lIlIlll1l.Root.Parent and lIlIlll1l.Humanoid.Parent then
		pcall(lIlIlll1l.Humanoid.MoveTo, lIlIlll1l.Humanoid, lIlIlll1l.Root.Position)
	end
end
function Hub.WalkToJoin(I1l1lIIII, _0x8d3c)
	if not Hub.Running or not Settings.AutoLobby or Settings.JoinMethod ~= "Walk" or game.PlaceId ~= Hub.LobbyId then
		Hub.CancelJoinWalk()
		return false
	end
	local _ptzhzxw_sh = LocalPlayer.Character
	local l1lIlll1 = _ptzhzxw_sh and _ptzhzxw_sh:FindFirstChild("HumanoidRootPart")
	local _zqau_vnib = _ptzhzxw_sh and _ptzhzxw_sh:FindFirstChildOfClass("Humanoid")
	if not l1lIlll1 or not _zqau_vnib or _zqau_vnib.Health <= 0 then
		Hub.CancelJoinWalk()
		Hub.SetStatus("Lobby", "Waiting for character")
		return false
	end
	if l1IlIl1I11(_zqau_vnib, l1lIlll1) then
		return false
	end
	local function I1I11I11ll111l(__jdrlpekx, _11lllII1, l1I1I11I11)
		local _idnormmq_ = __jdrlpekx - _11lllII1
		return Vector3.new(_idnormmq_.X, 0, _idnormmq_.Z).Magnitude <= l1I1I11I11 and math.abs(_idnormmq_.Y) <= 6
	end
	local _0x976c1b5 = Hub.JoinWalk
	if
		_0x976c1b5
		and (
			_0x976c1b5.Character ~= _ptzhzxw_sh
			or _0x976c1b5.Target ~= _0x8d3c
			or (_0x976c1b5.Position - I1l1lIIII).Magnitude > 2
		)
	then
		Hub.CancelJoinWalk()
		_0x976c1b5 = nil
	end
	if I1I11I11ll111l(l1lIlll1.Position, I1l1lIIII, 2.5) then
		Hub.CancelJoinWalk()
		return true
	end
	local Il1llII1l11 = os.clock()
	if not _0x976c1b5 then
		_0x976c1b5 = {
			Character = _ptzhzxw_sh,
			Root = l1lIlll1,
			Humanoid = _zqau_vnib,
			Position = I1l1lIIII,
			Target = _0x8d3c,
			ProgressPosition = l1lIlll1.Position,
			ProgressAt = Il1llII1l11,
			NextPlanAt = 0,
		}
		Hub.JoinWalk = _0x976c1b5
		task.spawn(function()
			local _0xa31b6 = 0
			local _1Il1I1l1I = Settings.Map
			while Hub.JoinWalk == _0x976c1b5 do
				if
					not Hub.Running
					or not Settings.AutoLobby
					or Settings.JoinMethod ~= "Walk"
					or game.PlaceId ~= Hub.LobbyId
					or Hub.Teleporting
					or Hub.Elevator
					or LocalPlayer.Character ~= _ptzhzxw_sh
					or not l1lIlll1.Parent
					or not _zqau_vnib.Parent
					or _zqau_vnib.Health <= 0
					or Settings.Map ~= _1Il1I1l1I
				then
					Hub.CancelJoinWalk()
					return
				end
				if os.clock() >= _0xa31b6 then
					_0xa31b6 = os.clock() + 0.4
					local IlI1III11 = Workspace:FindFirstChild("Elevators")
					local _0xc3c4f9 = IlI1III11 and IlI1III11:FindFirstChild(_0x8d3c)
					if
						not string.match(_0x8d3c, "^Exit:")
						and (
							not _0xc3c4f9
							or _0xc3c4f9:GetAttribute("Map") ~= Settings.Map
							or Hub.CircleOccupied(_0xc3c4f9, false)
						)
					then
						Hub.CancelJoinWalk()
						return
					end
				end
				local _vabvchhxxeex, _pabo_rciei = pcall(Hub.WalkToJoin, I1l1lIIII, _0x8d3c)
				if not _vabvchhxxeex then
					if Hub.JoinWalk == _0x976c1b5 then
						Hub.CancelJoinWalk()
					end
					Hub.SetStatus("Lobby", "Walking failed: " .. tostring(_pabo_rciei))
					return
				end
				if Hub.JoinWalk ~= _0x976c1b5 then
					return
				end
				task.wait(0.08)
			end
		end)
	end
	if (l1lIlll1.Position - _0x976c1b5.ProgressPosition).Magnitude >= 0.75 then
		_0x976c1b5.ProgressPosition, _0x976c1b5.ProgressAt = l1lIlll1.Position, Il1llII1l11
	end
	if
		not Hub.JoinPathBusy
		and Il1llII1l11 >= _0x976c1b5.NextPlanAt
		and (not _0x976c1b5.Points or Il1llII1l11 - _0x976c1b5.ProgressAt >= 3)
	then
		_0x976c1b5.NextPlanAt = Il1llII1l11 + 4
		Hub.JoinPathBusy = true
		task.spawn(function()
			local lIlIlII1lIlllI, _0x5036 = pcall(function()
				local _0x42092ec = game:GetService("PathfindingService")
					:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true })
				_0x42092ec:ComputeAsync(l1lIlll1.Position, I1l1lIIII)
				if _0x42092ec.Status == Enum.PathStatus.Success then
					return _0x42092ec:GetWaypoints()
				end
			end)
			Hub.JoinPathBusy = false
			if
				Hub.JoinWalk ~= _0x976c1b5
				or not Hub.Running
				or not Settings.AutoLobby
				or Settings.JoinMethod ~= "Walk"
				or game.PlaceId ~= Hub.LobbyId
				or LocalPlayer.Character ~= _ptzhzxw_sh
			then
				return
			end
			_0x976c1b5.Points = lIlIlII1lIlllI and type(_0x5036) == "table" and #_0x5036 > 0 and _0x5036
				or { { Position = I1l1lIIII } }
			_0x976c1b5.Index, _0x976c1b5.LastMoveIndex, _0x976c1b5.ProgressAt = 1, nil, os.clock()
		end)
	end
	if not _0x976c1b5.Points then
		return false
	end
	while
		_0x976c1b5.Index <= #_0x976c1b5.Points
		and I1I11I11ll111l(l1lIlll1.Position, _0x976c1b5.Points[_0x976c1b5.Index].Position, 2)
	do
		_0x976c1b5.Index = _0x976c1b5.Index + 1
	end
	local _eznscldkyc = _0x976c1b5.Points[_0x976c1b5.Index]
	if not _eznscldkyc then
		_0x976c1b5.Points = nil
		return false
	end
	if _0x976c1b5.LastMoveIndex ~= _0x976c1b5.Index or Il1llII1l11 - (_0x976c1b5.LastMoveAt or -math.huge) >= 6 then
		if _eznscldkyc.Action == Enum.PathWaypointAction.Jump then
			_zqau_vnib.Jump = true
		end
		_zqau_vnib:MoveTo(_eznscldkyc.Position)
		_0x976c1b5.LastMoveIndex, _0x976c1b5.LastMoveAt = _0x976c1b5.Index, Il1llII1l11
	end
	return false
end
function Hub.SetJoinMethod(_bhdhokevpape)
	Settings.JoinMethod = _bhdhokevpape == "Walk" and "Walk" or "TP"
	Hub.CancelJoinWalk()
	Hub.JoinWalkExit, Hub.LobbyAttempt = nil, nil
	Hub.SaveSettings()
end
function Hub.AvoidCircle(_ikqzqugmyhl)
	Hub.CircleCooldowns = Hub.CircleCooldowns or {}
	Hub.CircleCooldowns[_ikqzqugmyhl.Name] = os.clock() + 15
	Hub.Invoke("ElevatorLeave", _ikqzqugmyhl.Name)
	local _IlIl1l1IlIll = _ikqzqugmyhl:FindFirstChild("Pad")
	local _pzjfinet = _IlIl1l1IlIll
		and (_IlIl1l1IlIll:IsA("Model") and _IlIl1l1IlIll:GetPivot().Position or _IlIl1l1IlIll.Position)
	Hub.CancelJoinWalk()
	if _pzjfinet and LocalPlayer.Character then
		if Settings.JoinMethod == "Walk" then
			Hub.JoinWalkExit = { Position = _pzjfinet + Vector3.new(24, 0, 0), Id = _ikqzqugmyhl.Name }
		else
			LocalPlayer.Character:PivotTo(CFrame.new(_pzjfinet + Vector3.new(24, 3, 0)))
		end
	end
	Hub.Elevator = nil
	Hub.IsHost = false
	Hub.StartRequested = nil
	Hub.LobbyAttempt = nil
	Hub.SetStatus("Lobby", "Another player in " .. _ikqzqugmyhl.Name .. "; switching to an empty circle")
end
Hub.ModifierCatalog = { Hp_Mobs = "X2 Hp Toilets", Speed_Mobs = "X2 Speed Toilets" }
for _0x5484cd, _ukhgpnk in pairs(Settings.ModifierNames) do
	if type(_0x5484cd) == "string" and type(_ukhgpnk) == "string" and _ukhgpnk ~= "" then
		Hub.ModifierCatalog[_0x5484cd] = _ukhgpnk
	end
end
for _0x20f2b0b, _0xf1db in ipairs(Settings.Modifiers) do
	if type(_0xf1db) == "string" and not Hub.ModifierCatalog[_0xf1db] then
		Hub.ModifierCatalog[_0xf1db] = _0xf1db
	end
end
function Hub.ModifierOptions()
	local lI1I1I1ll11Il = LocalPlayer:FindFirstChild("PlayerGui")
	local _0x8b8b9 = game.PlaceId == Hub.LobbyId and "ElevatorGui/Modifiers/List/ScrollingFrame"
		or game.PlaceId == Hub.MatchId and "ModifierVotingUI/Modifiers"
	local _0x6d7da = _0x8b8b9 and Hub.Path(lI1I1I1ll11Il, _0x8b8b9)
	local _0x22b1c9 = false
	if _0x6d7da then
		for _0xecc98daa, _sjsvodgxc in ipairs(_0x6d7da:GetChildren()) do
			local Il1IlllII = _sjsvodgxc.Name ~= "Template" and Hub.Path(_sjsvodgxc, "Holder/Title")
			if Il1IlllII and Il1IlllII.Text ~= "" then
				Hub.ModifierCatalog[_sjsvodgxc.Name] = Il1IlllII.Text
			end
		end
	end
	for lIlII1llIlll, _ghenkcp in pairs(Hub.ModifierCatalog) do
		if Settings.ModifierNames[lIlII1llIlll] ~= _ghenkcp then
			Settings.ModifierNames[lIlII1llIlll] = _ghenkcp
			_0x22b1c9 = true
		end
	end
	if _0x22b1c9 then
		Hub.SaveSettings()
	end
	local _11lI1lIII = {}
	for ll111llIIllI, lIl11I1l1lI in pairs(Hub.ModifierCatalog) do
		table.insert(_11lI1lIII, lIl11I1l1lI)
	end
	table.sort(_11lI1lIII)
	return _11lI1lIII
end
function Hub.RefreshModifiers()
	if game.PlaceId ~= Hub.LobbyId or os.clock() < (Hub.Next.ModifierCatalog or 0) then
		return
	end
	Hub.Next.ModifierCatalog = os.clock() + 5
	local _0x28d269f6 = Hub.ModifierOptions()
	local IlllIlIIllIlI = table.concat(_0x28d269f6, "|")
	if Hub.ModifierCatalogSignature ~= IlllIlIIllIlI and Hub.Widgets.Modifiers then
		Hub.ModifierCatalogSignature = IlllIlIIllIlI
		pcall(function()
			Hub.Widgets.Modifiers.Value = Hub.ModifierLabels()
			Hub.Widgets.Modifiers:Refresh(_0x28d269f6)
		end)
	end
end
function Hub.ModifierSelection(_gsdwfbjkfg)
	local ll1111IIIlI = {}
	for _opgwyxpxcunmt, _I11l11l in pairs(type(_gsdwfbjkfg) == "table" and _gsdwfbjkfg or {}) do
		local _gfsyec_vv = type(_opgwyxpxcunmt) == "string" and _I11l11l == true and _opgwyxpxcunmt or _I11l11l
		if _gfsyec_vv == "X2 Hp Mobs" then
			_gfsyec_vv = "Hp_Mobs"
		end
		if _gfsyec_vv == "X2 Speed Mobs" then
			_gfsyec_vv = "Speed_Mobs"
		end
		if type(_gfsyec_vv) == "string" then
			for IIIlI1IIll, llIIII1IIl in pairs(Hub.ModifierCatalog) do
				if
					(_gfsyec_vv == IIIlI1IIll or _gfsyec_vv == llIIII1IIl) and not table.find(ll1111IIIlI, IIIlI1IIll)
				then
					table.insert(ll1111IIIlI, IIIlI1IIll)
				end
			end
		end
	end
	table.sort(ll1111IIIlI)
	return ll1111IIIlI
end
function Hub.SetModifierSelection(_imryxgedbuoo)
	local I1llIII1l1II = Hub.ModifierSelection(_imryxgedbuoo)
	if table.concat(I1llIII1l1II, "|") == table.concat(Settings.Modifiers, "|") then
		return
	end
	Settings.Modifiers = I1llIII1l1II
	Hub.ModifierAppliedKey = nil
	Hub.Next.Modifiers = nil
	Hub.SaveSettings()
end
function Hub.ModifierLabels()
	Hub.ModifierOptions()
	local lIIllIl1lllI = {}
	for _0xafbb, II11lIIIIlI in ipairs(Settings.Modifiers) do
		table.insert(lIIllIl1lllI, Hub.ModifierCatalog[II11lIIIIlI] or II11lIIIIlI)
	end
	return lIIllIl1lllI
end
function Hub.ApplyModifiers()
	if not Hub.Elevator or not Hub.IsHost then
		return false
	end
	Hub.ModifierOptions()
	local _aixmkiketpf = Hub.ModifierSelection(Settings.Modifiers)
	local _sxxexghn = Hub.Elevator .. "/" .. table.concat(_aixmkiketpf, ",")
	if Hub.ModifierAppliedKey == _sxxexghn then
		return true
	end
	if os.clock() < (Hub.Next.Modifiers or 0) then
		return false
	end
	Hub.Next.Modifiers = os.clock() + 5
	local _zuatqo_mn = Hub.Elevator
	local _0xef2c, _youhmkwc = Hub.Invoke("ElevatorSetModifiers", _zuatqo_mn, _aixmkiketpf)
	if _0xef2c and _youhmkwc == true and Hub.Elevator == _zuatqo_mn then
		Hub.ModifierAppliedKey = _sxxexghn
		return true
	end
	Hub.SetStatus("Lobby", "Modifier selection not accepted; waiting before start")
	return false
end
function Hub.LobbyStep()
	Hub.RewardHoldStep()
	if game.PlaceId ~= Hub.LobbyId or not Settings.AutoLobby or Hub.Teleporting then
		Hub.CancelJoinWalk()
		Hub.JoinWalkExit = nil
		return
	end
	local _0x7d5a91 = Hub.RewardHoldRemaining()
	if _0x7d5a91 > 0 then
		Hub.CancelJoinWalk()
		Hub.JoinWalkExit = nil
		Hub.SetStatus("Lobby", "Reward hold: auto join in " .. _0x7d5a91 .. "s")
		Hub.UpdateMatchCounter()
		return
	end
	local _0x98dcc = Workspace:FindFirstChild("Elevators")
	if not _0x98dcc then
		return
	end
	if Hub.Elevator then
		Hub.CancelJoinWalk()
		Hub.JoinWalkExit = nil
		local _0x96d37931 = _0x98dcc:FindFirstChild(Hub.Elevator)
		if not _0x96d37931 then
			Hub.Elevator = nil
			return
		end
		if Settings.Players == 1 and (Hub.CircleOccupied(_0x96d37931, true) or not Hub.IsHost) then
			Hub.AvoidCircle(_0x96d37931)
			return
		end
		Hub.SetStatus(
			"Lobby",
			string.format(
				"%s | %s | %s/%s | %ss",
				Hub.Elevator,
				tostring(_0x96d37931:GetAttribute("Map")),
				tostring(_0x96d37931:GetAttribute("Players")),
				tostring(_0x96d37931:GetAttribute("MaxPlayers")),
				tostring(_0x96d37931:GetAttribute("Time"))
			)
		)
		if Hub.IsHost and not Hub.ApplyModifiers() then
			return
		end
		if
			Settings.StartNow
			and Hub.IsHost
			and not Hub.StartRequested
			and (tonumber(_0x96d37931:GetAttribute("Players")) or 0) >= Settings.Players
		then
			Hub.StartRequested = true
			local _aflwueycq, _l11I1II11 = Hub.Invoke("ElevatorStart", Hub.Elevator)
			if not _aflwueycq or _l11I1II11 ~= true then
				Hub.SetStatus("Lobby", "Start rejected; waiting for the elevator countdown")
			end
		end
		return
	end
	local _Il1I1ll = LocalPlayer.Character
	local l1IIlllll11 = _Il1I1ll and _Il1I1ll:FindFirstChild("HumanoidRootPart")
	if not l1IIlllll11 then
		Hub.SetStatus("Lobby", "Waiting for character")
		return
	end
	if Hub.LobbyAttempt and Settings.Players == 1 then
		local _IllIIl1I = _0x98dcc:FindFirstChild(Hub.LobbyAttempt.Id)
		if _IllIIl1I and Hub.CircleOccupied(_IllIIl1I, true) then
			Hub.AvoidCircle(_IllIIl1I)
			return
		end
	end
	if Hub.LobbyAttempt and os.clock() - Hub.LobbyAttempt.At < 15 then
		Hub.SetStatus("Lobby", "Waiting for ElevatorEntered confirmation")
		return
	end
	Hub.LobbyAttempt = nil
	if Hub.JoinWalkExit then
		if
			Settings.JoinMethod == "Walk"
			and not Hub.WalkToJoin(Hub.JoinWalkExit.Position, "Exit:" .. Hub.JoinWalkExit.Id)
		then
			Hub.SetStatus("Lobby", "Walking out of the occupied elevator")
			return
		end
		Hub.JoinWalkExit = nil
	end
	local lI1IIll1Il1l11, IIll1lI1I11l11
	if Settings.JoinMethod == "Walk" and Hub.JoinWalk then
		local I1l1l1III = _0x98dcc:FindFirstChild(Hub.JoinWalk.Target)
		if
			I1l1l1III
			and I1l1l1III:GetAttribute("Map") == Settings.Map
			and not Hub.CircleOccupied(I1l1l1III, false)
			and os.clock() >= ((Hub.CircleCooldowns or {})[I1l1l1III.Name] or 0)
		then
			lI1IIll1Il1l11 = I1l1l1III
		else
			Hub.CancelJoinWalk()
		end
	end
	local _1I111llll1I = lI1IIll1Il1l11 ~= nil
	for _0x8ce726a4, _0x7be3b8 in ipairs(_0x98dcc:GetChildren()) do
		if
			_0x7be3b8:GetAttribute("Map") == Settings.Map
			and not Hub.CircleOccupied(_0x7be3b8, false)
			and os.clock() >= ((Hub.CircleCooldowns or {})[_0x7be3b8.Name] or 0)
		then
			local _sphsmmmkyy = _0x7be3b8:FindFirstChild("Pad")
			local _1IIl111ll1lI = _sphsmmmkyy
				and (
					_sphsmmmkyy:IsA("Model") and _sphsmmmkyy:GetPivot().Position
					or _sphsmmmkyy:IsA("BasePart") and _sphsmmmkyy.Position
				)
			if _1IIl111ll1lI and not _1I111llll1I then
				local _hbqccuumjnyb = (_1IIl111ll1lI - l1IIlllll11.Position).Magnitude
				if not IIll1lI1I11l11 or _hbqccuumjnyb < IIll1lI1I11l11 then
					lI1IIll1Il1l11, IIll1lI1I11l11 = _0x7be3b8, _hbqccuumjnyb
				end
			end
		end
	end
	if not lI1IIll1Il1l11 then
		Hub.CancelJoinWalk()
		Hub.SetStatus("Lobby", "Waiting for an empty elevator: " .. Settings.Map)
		return
	end
	if Hub.CircleOccupied(lI1IIll1Il1l11, false) then
		return
	end
	local _0x5611afaa = lI1IIll1Il1l11:FindFirstChild("Pad")
	local _0x9cd196 = _0x5611afaa:IsA("Model") and _0x5611afaa:GetPivot().Position or _0x5611afaa.Position
	local IIl1I11lI1IIII = Settings.JoinMethod
	if IIl1I11lI1IIII == "Walk" then
		if not Hub.WalkToJoin(_0x9cd196, lI1IIll1Il1l11.Name) then
			Hub.SetStatus("Lobby", "Walking to " .. lI1IIll1Il1l11.Name)
			return
		end
	else
		Hub.CancelJoinWalk()
		_Il1I1ll:PivotTo(CFrame.new(_0x9cd196 + Vector3.new(0, 3, 0)))
	end
	Hub.LobbyAttempt = { At = os.clock(), Id = lI1IIll1Il1l11.Name }
	task.wait(0.8)
	if
		not Hub.Running
		or not Settings.AutoLobby
		or Settings.JoinMethod ~= IIl1I11lI1IIII
		or lI1IIll1Il1l11:GetAttribute("Map") ~= Settings.Map
		or LocalPlayer.Character ~= _Il1I1ll
	then
		return
	end
	if
		Settings.Players == 1
		and (Hub.CircleOccupied(lI1IIll1Il1l11, true) or Hub.Elevator and Hub.Elevator ~= lI1IIll1Il1l11.Name)
	then
		Hub.AvoidCircle(lI1IIll1Il1l11)
		return
	end
	if not Hub.Elevator then
		if Hub.CircleOccupied(lI1IIll1Il1l11, false) then
			Hub.AvoidCircle(lI1IIll1Il1l11)
			return
		end
		local _0x88e3, I1III11lII1111 = Hub.Invoke("ElevatorEnter", lI1IIll1Il1l11.Name)
		if not _0x88e3 or I1III11lII1111 ~= true then
			Hub.SetStatus("Lobby", "Enter rejected; checking elevator again in 15s")
		end
	end
end
function Hub.LeaveElevator()
	Hub.CancelJoinWalk()
	Hub.JoinWalkExit, Hub.LobbyAttempt = nil, nil
	if Hub.Elevator then
		Hub.Invoke("ElevatorLeave", Hub.Elevator)
	end
end
function Hub.QueueTeleport()
	Hub.CaptureLobbyMap()
	if not Settings.AutoExecute or Hub.Queued then
		return
	end
	local _0x7c5f = queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport
	if type(_0x7c5f) ~= "function" or not Hub.FS or not isfile(Hub.Folder .. "/Hub.lua") then
		Hub.SetStatus("Macro", "Auto Execute unavailable: queue_on_teleport + shared filesystem required")
		return
	end
	local ll111IlI11ll1l =
		'        if game.GameId ~= 10762636904 then return end\n        task.wait(3)\n        local players = game:GetService("Players")\n        local player = players.LocalPlayer or players.PlayerAdded:Wait()\n        local e = getgenv()\n        local key = tostring(game.JobId) .. "/" .. tostring(player.UserId)\n        if e.__CameraTDQueuedJob ~= key then\n            local enabled = true\n            local ok, raw = pcall(readfile, "CameraTD_Macros/Settings/" .. player.Name .. ".json")\n            if ok then\n                local good, config = pcall(function() return game:GetService("HttpService"):JSONDecode(raw) end)\n                if good and type(config) == "table" then enabled = config.AutoExecute ~= false end\n            end\n            if enabled then\n                local source = readfile("CameraTD_Macros/Hub.lua")\n                local chunk, reason = loadstring(source)\n                assert(chunk, reason)\n                e.__CameraTDQueuedJob = key\n                chunk()\n            end\n        end\n    '
	local _eccrawawhhf, _0x91e228 = pcall(_0x7c5f, ll111IlI11ll1l)
	Hub.Queued = _eccrawawhhf
	if not _eccrawawhhf then
		Hub.SetStatus("Macro", "Auto Execute queue failed: " .. tostring(_0x91e228))
	end
end
function Hub.PathTarget()
	local l1I1ll1II111l = Workspace:FindFirstChild("Game")
	if not l1I1ll1II111l then
		return nil
	end
	local _zmpbzwfquo = Hub.Auto
	if _zmpbzwfquo.Map ~= l1I1ll1II111l then
		for _0x1035e39, _0x8e37a in ipairs(_zmpbzwfquo.MapConnections or {}) do
			_0x8e37a:Disconnect()
		end
		_zmpbzwfquo.MapConnections = {}
		_zmpbzwfquo.Map = l1I1ll1II111l
		_zmpbzwfquo.SurfaceParts, _zmpbzwfquo.SurfaceRoot, _zmpbzwfquo.NodeLayout, _zmpbzwfquo.PathNodes =
			nil, nil, nil, nil
		_zmpbzwfquo.GridSerial = (_zmpbzwfquo.GridSerial or 0) + 1
		Hub.ClearAutoVisual()
		_zmpbzwfquo.GeometryAt = -math.huge
		_zmpbzwfquo.GeometryDirty = true
		_zmpbzwfquo.PlacePending = {}
		_zmpbzwfquo.UpgradePending = {}
		_zmpbzwfquo.Failures = {}
		_zmpbzwfquo.SlotCooldowns = {}
		_zmpbzwfquo.TowerCooldowns = {}
		local function I1IlIl111l1l1(_0x8feefdc6)
			local _IlIllIlIl1lI = _0x8feefdc6
			while _IlIllIlIl1lI and _IlIllIlIl1lI ~= l1I1ll1II111l do
				if _IlIllIlIl1lI.Name == "Waypoints" or _IlIllIlIl1lI.Name == "TowerArea" then
					_zmpbzwfquo.GeometryDirty = true
					_zmpbzwfquo.SurfaceDirty = true
					_zmpbzwfquo.GridSerial = (_zmpbzwfquo.GridSerial or 0) + 1
					return
				end
				_IlIllIlIl1lI = _IlIllIlIl1lI.Parent
			end
		end
		table.insert(_zmpbzwfquo.MapConnections, l1I1ll1II111l.DescendantAdded:Connect(I1IlIl111l1l1))
		table.insert(_zmpbzwfquo.MapConnections, l1I1ll1II111l.DescendantRemoving:Connect(I1IlIl111l1l1))
	end
	if os.clock() - (_zmpbzwfquo.GeometryAt or -math.huge) >= 5 or _zmpbzwfquo.GeometryDirty then
		_zmpbzwfquo.GeometryAt = os.clock()
		_zmpbzwfquo.GeometryDirty = false
		local _hlnkpgl_edi = l1I1ll1II111l:FindFirstChild("Waypoints")
		local _I11ll111l1I = _hlnkpgl_edi and _hlnkpgl_edi:GetChildren() or {}
		table.sort(_I11ll111l1I, function(_lymkz_a_c, _1IIlI1I1III1)
			return (tonumber(_lymkz_a_c.Name:match("%d+")) or 0) < (tonumber(_1IIlI1I1III1.Name:match("%d+")) or 0)
		end)
		if _I11ll111l1I[1] and not _I11ll111l1I[1]:IsA("BasePart") then
			_I11ll111l1I = _I11ll111l1I[1]:GetChildren()
		end
		local lI1l1ll1lI1l = {}
		for _0xf67fc92, _0x12d949b in ipairs(_I11ll111l1I) do
			if _0x12d949b:IsA("BasePart") then
				table.insert(lI1l1ll1lI1l, _0x12d949b)
			end
		end
		table.sort(lI1l1ll1lI1l, function(_rnnacxbbfgp, _l1l1llIl1)
			return (tonumber(_rnnacxbbfgp.Name:match("%d+")) or 0) < (tonumber(_l1l1llIl1.Name:match("%d+")) or 0)
		end)
		_zmpbzwfquo.Points = lI1l1ll1lI1l
		_zmpbzwfquo.Area = l1I1ll1II111l:FindFirstChild("TowerArea")
	end
	local _II11II1II1lI = _zmpbzwfquo.Points or {}
	if #_II11II1II1lI == 0 then
		return nil
	end
	local _0x3eef7f23 = 0
	for _0xff5ddeb6 = 2, #_II11II1II1lI do
		_0x3eef7f23 = _0x3eef7f23
			+ (_II11II1II1lI[_0xff5ddeb6].Position - _II11II1II1lI[_0xff5ddeb6 - 1].Position).Magnitude
	end
	local II111III1IIl = _0x3eef7f23 * Settings.PlacementRange / 100
	for lIlI1ll11Il1l = 2, #_II11II1II1lI do
		local _I1IlII1l1l, l111Il1I1Ill1 =
			_II11II1II1lI[lIlI1ll11Il1l - 1].Position, _II11II1II1lI[lIlI1ll11Il1l].Position
		local __elqhshrawbkq = (l111Il1I1Ill1 - _I1IlII1l1l).Magnitude
		if II111III1IIl <= __elqhshrawbkq then
			local _0x314b430 = Vector3.new(l111Il1I1Ill1.X - _I1IlII1l1l.X, 0, l111Il1I1Ill1.Z - _I1IlII1l1l.Z)
			local _awijweskhb = _0x314b430.Magnitude > 0 and _0x314b430 / _0x314b430.Magnitude or Vector3.new(1, 0, 0)
			return _I1IlII1l1l:Lerp(l111Il1I1Ill1, __elqhshrawbkq > 0 and II111III1IIl / __elqhshrawbkq or 0),
				_awijweskhb
		end
		II111III1IIl = II111III1IIl - __elqhshrawbkq
	end
	local _0x5adcb = _II11II1II1lI[math.max(1, #_II11II1II1lI - 1)].Position
	local Il11I1lIll = _II11II1II1lI[#_II11II1II1lI].Position
	local IIIIIllI = Vector3.new(Il11I1lIll.X - _0x5adcb.X, 0, Il11I1lIll.Z - _0x5adcb.Z)
	return Il11I1lIll, IIIIIllI.Magnitude > 0 and IIIIIllI / IIIIIllI.Magnitude or Vector3.new(1, 0, 0)
end
function Hub.SurfacePoint(_11lll111l1, I11II1lI1I1Il, l1l1llll)
	if not _11lll111l1.Parent or _11lll111l1.CFrame.UpVector.Y < 0.8 then
		return nil
	end
	local _11I11ll1II1I, _terdtptctbtw = _11lll111l1.CFrame, _11lll111l1.Size * 0.5
	local llIII1l1Il1lIl = _11I11ll1II1I.UpVector
	local IIIlll11 = _11I11ll1II1I:PointToWorldSpace(Vector3.new(0, _terdtptctbtw.Y, 0))
	local l1llll11ll11l = IIIlll11.Y
		- (llIII1l1Il1lIl.X * (I11II1lI1I1Il.X - IIIlll11.X) + llIII1l1Il1lIl.Z * (I11II1lI1I1Il.Z - IIIlll11.Z))
			/ llIII1l1Il1lIl.Y
	local Illl1l1I1 = _11I11ll1II1I:PointToObjectSpace(Vector3.new(I11II1lI1I1Il.X, l1llll11ll11l, I11II1lI1I1Il.Z))
	local l11l1lIllll111 = 1
	if _terdtptctbtw.X <= l11l1lIllll111 or _terdtptctbtw.Z <= l11l1lIllll111 then
		return nil
	end
	if
		not l1l1llll
		and (
			math.abs(Illl1l1I1.X) > _terdtptctbtw.X - l11l1lIllll111
			or math.abs(Illl1l1I1.Z) > _terdtptctbtw.Z - l11l1lIllll111
		)
	then
		return nil
	end
	return _11I11ll1II1I:PointToWorldSpace(
		Vector3.new(
			math.clamp(Illl1l1I1.X, -_terdtptctbtw.X + l11l1lIllll111, _terdtptctbtw.X - l11l1lIllll111),
			_terdtptctbtw.Y,
			math.clamp(Illl1l1I1.Z, -_terdtptctbtw.Z + l11l1lIllll111, _terdtptctbtw.Z - l11l1lIllll111)
		)
	)
end
function Hub.SearchTarget()
	local _0x7113, I1llIIllI1 = Hub.PathTarget()
	if not _0x7113 then
		return nil
	end
	local _swdvvha = Hub.Auto
	local IIlIl1I1l = _swdvvha.Map and _swdvvha.Map:FindFirstChild("TowerArea")
	if IIlIl1I1l ~= _swdvvha.SurfaceRoot or _swdvvha.SurfaceDirty or not _swdvvha.SurfaceParts then
		_swdvvha.SurfaceRoot, _swdvvha.SurfaceDirty, _swdvvha.SurfaceParts = IIlIl1I1l, false, {}
		if IIlIl1I1l then
			if IIlIl1I1l:IsA("BasePart") then
				_swdvvha.SurfaceParts[#_swdvvha.SurfaceParts + 1] = IIlIl1I1l
			end
			for I1lllll1llIl, _zmztqcitkge in ipairs(IIlIl1I1l:GetDescendants()) do
				if _zmztqcitkge:IsA("BasePart") then
					_swdvvha.SurfaceParts[#_swdvvha.SurfaceParts + 1] = _zmztqcitkge
				end
			end
		end
	end
	local _1l11lll, _0xef963
	for _0x2cb6, _xlvlmcr in ipairs(_swdvvha.SurfaceParts) do
		local ll1lllIlIlllI = Hub.SurfacePoint(_xlvlmcr, _0x7113, true)
		if ll1lllIlIlllI then
			local _i__lfill = (ll1lllIlIlllI.X - _0x7113.X) ^ 2 + (ll1lllIlIlllI.Z - _0x7113.Z) ^ 2
			if not _0xef963 or _i__lfill < _0xef963 then
				_1l11lll, _0xef963 = ll1lllIlIlllI, _i__lfill
			end
		end
	end
	return _1l11lll, I1llIIllI1, _swdvvha.Map
end
function Hub.ClearAutoVisual()
	if Hub.Ring then
		Hub.Ring:Destroy()
		Hub.Ring = nil
	end
	if Hub.Auto then
		Hub.Auto.VisualNodes = nil
	end
end
function Hub.PlacementNodes()
	local _mjqegyk = Hub.Auto
	local _oslnxmfuqh_, _0x601e, _0x1d67 = Hub.SearchTarget()
	if not _oslnxmfuqh_ then
		return nil
	end
	local _fcygmdonffzgk = {}
	for _0xff18b5, _0xb20fbd57 in ipairs(_mjqegyk.Points or {}) do
		_fcygmdonffzgk[#_fcygmdonffzgk + 1] = _0xb20fbd57.Position
	end
	local _usbjfdlrk = _mjqegyk.GridSerial
	local _IIIlIIl111I1 = _mjqegyk.NodeLayout
	local I1I1ll1lIII1 = _IIIlIIl111I1
		and _IIIlIIl111I1.Map == _0x1d67
		and _IIIlIIl111I1.Center == _oslnxmfuqh_
		and _IIIlIIl111I1.Direction == _0x601e
		and #_IIIlIIl111I1.Points == #_fcygmdonffzgk
		and #_IIIlIIl111I1.Floors == #(_mjqegyk.SurfaceParts or {})
	if I1I1ll1lIII1 then
		for _1I1III1, _0xf0dad in ipairs(_fcygmdonffzgk) do
			if _IIIlIIl111I1.Points[_1I1III1] ~= _0xf0dad then
				I1I1ll1lIII1 = false
				break
			end
		end
	end
	if I1I1ll1lIII1 then
		for _nxugfgyrywm, ll11l1Illl11l in ipairs(_mjqegyk.SurfaceParts or {}) do
			local _pjrhqgy = _IIIlIIl111I1.Floors[_nxugfgyrywm]
			if
				_pjrhqgy.Part ~= ll11l1Illl11l
				or _pjrhqgy.CFrame ~= ll11l1Illl11l.CFrame
				or _pjrhqgy.Size ~= ll11l1Illl11l.Size
			then
				I1I1ll1lIII1 = false
				break
			end
		end
	end
	if I1I1ll1lIII1 then
		return _mjqegyk.PathNodes
	end
	_mjqegyk.NodeBuildSerial = (_mjqegyk.NodeBuildSerial or 0) + 1
	local I1Ill1IIIIIlI, lI11l1ll11lIl, _0x7d40 = _mjqegyk.NodeBuildSerial, os.clock(), 0
	local IlIl11II1ll1I = { Map = _0x1d67, Center = _oslnxmfuqh_, Direction = _0x601e, Points = {}, Floors = {} }
	for I1lII11l1I, I1IlIIlII1Il1 in ipairs(_fcygmdonffzgk) do
		IlIl11II1ll1I.Points[I1lII11l1I] = I1IlIIlII1Il1
	end
	for _nkfpozcwrlg, _1l1lIlI11 in ipairs(_mjqegyk.SurfaceParts or {}) do
		IlIl11II1ll1I.Floors[_nkfpozcwrlg] = { Part = _1l1lIlI11, CFrame = _1l1lIlI11.CFrame, Size = _1l1lIlI11.Size }
	end
	local function _0xd92a1b()
		_0x7d40 = _0x7d40 + 1
		if _0x7d40 % 16 == 0 and os.clock() - lI11l1ll11lIl >= 0.001 then
			task.wait()
			lI11l1ll11lIl = os.clock()
			if
				not Hub.Running
				or _mjqegyk.Map ~= _0x1d67
				or _mjqegyk.NodeBuildSerial ~= I1Ill1IIIIIlI
				or not Hub.Active()
				or _mjqegyk.GridSerial ~= _usbjfdlrk
			then
				return false
			end
		end
		return true
	end
	local lll1III11Il1, _0xa271 = {}, Vector3.new(-_0x601e.Z, 0, _0x601e.X)
	for _0x74fa = -4, 4 do
		for _lockbhv = -4, 4 do
			if _0x74fa * _0x74fa + _lockbhv * _lockbhv <= 16 then
				local _0x529f, _ll1lIlI = _oslnxmfuqh_ + _0x601e * _0x74fa * 4.5 + _0xa271 * _lockbhv * 4.5
				for _0x97055d3, II11lI11l11IIl in ipairs(IlIl11II1ll1I.Floors) do
					if not _0xd92a1b() then
						return nil
					end
					_ll1lIlI = Hub.SurfacePoint(II11lI11l11IIl.Part, _0x529f, false)
					if _ll1lIlI then
						break
					end
				end
				if _ll1lIlI then
					local _0x03ad079d = math.huge
					for _xrhcvuuplhouc = 2, #IlIl11II1ll1I.Points do
						if not _0xd92a1b() then
							return nil
						end
						local _lII1III1lI1, _0xb866a =
							IlIl11II1ll1I.Points[_xrhcvuuplhouc - 1], IlIl11II1ll1I.Points[_xrhcvuuplhouc]
						local _0x6f52, _l1lll11I1111, _0x821689c, _0xfc62a7 =
							_0xb866a.X - _lII1III1lI1.X,
							_0xb866a.Z - _lII1III1lI1.Z,
							_ll1lIlI.X - _lII1III1lI1.X,
							_ll1lIlI.Z - _lII1III1lI1.Z
						local _0x8201 = _0x6f52 * _0x6f52 + _l1lll11I1111 * _l1lll11I1111
						local _0x1ecde = _0x8201 > 0
								and math.clamp((_0x821689c * _0x6f52 + _0xfc62a7 * _l1lll11I1111) / _0x8201, 0, 1)
							or 0
						_0x03ad079d = math.min(
							_0x03ad079d,
							(_0x821689c - _0x6f52 * _0x1ecde) ^ 2 + (_0xfc62a7 - _l1lll11I1111 * _0x1ecde) ^ 2
						)
					end
					if _0x03ad079d >= 3.5 ^ 2 then
						lll1III11Il1[#lll1III11Il1 + 1] = {
							Position = _ll1lIlI,
							PathDistance = _0x03ad079d,
							CenterDistance = _0x74fa * _0x74fa + _lockbhv * _lockbhv,
						}
					end
				end
			end
		end
	end
	table.sort(lll1III11Il1, function(IlI1Il1II111, _lIllII1lllI)
		if IlI1Il1II111.PathDistance ~= _lIllII1lllI.PathDistance then
			return IlI1Il1II111.PathDistance < _lIllII1lllI.PathDistance
		end
		return IlI1Il1II111.CenterDistance < _lIllII1lllI.CenterDistance
	end)
	_mjqegyk.NodeLayout, _mjqegyk.PathNodes, _mjqegyk.NodeCursor = IlIl11II1ll1I, lll1III11Il1, 0
	return lll1III11Il1
end
function Hub.PlaceCandidate()
	local _1lllII1lIIIII = Hub.Auto
	local _II1l1ll = Hub.PlacementNodes()
	if not _II1l1ll or #_II1l1ll == 0 then
		return nil
	end
	local _hshxkzqr, _0xb8de975 = _1lllII1lIIIII.Map, _1lllII1lIIIII.GridSerial
	local _stbajibrzk = {}
	local _zg_tnl_plnqp, _l1ll1III1I = 0, os.clock()
	local function Ill11l1l()
		_zg_tnl_plnqp = _zg_tnl_plnqp + 1
		if _zg_tnl_plnqp % 16 == 0 and os.clock() - _l1ll1III1I >= 0.001 then
			task.wait()
			_l1ll1III1I = os.clock()
		end
		return Hub.Running
			and Settings.AutoPlace
			and not Hub.Playing
			and not Hub.Recording
			and Hub.Active()
			and _1lllII1lIIIII.Map == _hshxkzqr
			and _1lllII1lIIIII.PathNodes == _II1l1ll
			and _1lllII1lIIIII.GridSerial == _0xb8de975
	end
	for _0x573bf, _0x699d39 in pairs(Hub.Towers) do
		local _0x34ab1d = Hub.Position(_0x699d39)
		if _0x34ab1d then
			_stbajibrzk[#_stbajibrzk + 1] = _0x34ab1d
		end
		if not Ill11l1l() then
			return nil
		end
	end
	for _ucutijgqf, _IIl1lII1Illll in pairs(_1lllII1lIIIII.PlacePending) do
		local _0xb237 = _IIl1lII1Illll.Action.CFrame
		_stbajibrzk[#_stbajibrzk + 1] = Vector3.new(_0xb237[1], _0xb237[2], _0xb237[3])
	end
	for _0x80d4d, _Illl1II1 in ipairs(_II1l1ll) do
		local _0xff891f2b = true
		for lll1lI1Ill1, _0xb80f8 in ipairs(_stbajibrzk) do
			if not Ill11l1l() then
				return nil
			end
			if (_0xb80f8.X - _Illl1II1.Position.X) ^ 2 + (_0xb80f8.Z - _Illl1II1.Position.Z) ^ 2 < 4.5 ^ 2 then
				_0xff891f2b = false
				break
			end
		end
		if _0xff891f2b and Ill11l1l() then
			return CFrame.new(_Illl1II1.Position)
		end
	end
	return nil
end
Hub.Auto = {
	PlacePending = {},
	UpgradePending = {},
	SlotCooldowns = {},
	TowerCooldowns = {},
	Failures = {},
	NextAt = 0,
	PlaceTurn = true,
}
function Hub.Auto.Busy()
	return next(Hub.Auto.PlacePending) ~= nil or next(Hub.Auto.UpgradePending) ~= nil
end
function Hub.Auto.Budget()
	local _zbntckkgllfn = 0
	for l1lIII1lll, l1l1ll11I in pairs(Hub.Auto.PlacePending) do
		_zbntckkgllfn = _zbntckkgllfn + (l1l1ll11I.Cost or Hub.Cash())
	end
	for _0x2ca5f47d, _dskybcrjqkoyj in pairs(Hub.Auto.UpgradePending) do
		_zbntckkgllfn = _zbntckkgllfn + (_dskybcrjqkoyj.Cost or Hub.Cash())
	end
	return math.max(0, Hub.Cash() - _zbntckkgllfn)
end
function Hub.Auto.Poll()
	local _vohwmamvspd = Hub.Auto
	local _0x96faba9a = os.clock()
	for lI1IIIIlIl1III, lI1l1I1llll in pairs(_vohwmamvspd.PlacePending) do
		local _vkmkhkuzrhltr, IlIl11l1 = Hub.FindPlacement(lI1l1I1llll.Action, lI1l1I1llll.Before)
		if _vkmkhkuzrhltr and _vkmkhkuzrhltr.UnitId == lI1IIIIlIl1III then
			_vohwmamvspd.PlacePending[lI1IIIIlIl1III] = nil
			_vohwmamvspd.SlotCooldowns[lI1IIIIlIl1III] = _0x96faba9a + Hub.AutoInterval()
			Hub.SetStatus("Auto", "Placed " .. _vkmkhkuzrhltr.Name .. " | confirmed")
		elseif (IlIl11l1 or _0x96faba9a - lI1l1I1llll.At >= 10) and not lI1l1I1llll.Warned then
			lI1l1I1llll.Warned = true
			Hub.SetStatus(
				"Auto",
				IlIl11l1
					or "Placement unconfirmed: "
						.. lI1l1I1llll.Action.Name
						.. " | this unit is locked pending late confirmation"
			)
		end
	end
	for _qwyaglxhqysyn, _Illl1I11I1I1 in pairs(_vohwmamvspd.UpgradePending) do
		local _pwqdfnod = Hub.Towers[_qwyaglxhqysyn]
		if not _pwqdfnod or (tonumber(_pwqdfnod.Level) or 1) > _Illl1I11I1I1.Level then
			_vohwmamvspd.UpgradePending[_qwyaglxhqysyn] = nil
			_vohwmamvspd.TowerCooldowns[_qwyaglxhqysyn] = _0x96faba9a + Hub.AutoInterval()
			_vohwmamvspd.Failures[_qwyaglxhqysyn] = nil
			if _pwqdfnod then
				Hub.SetStatus("Auto", "Upgraded " .. _pwqdfnod.Name .. " | level " .. _pwqdfnod.Level)
			end
		elseif _0x96faba9a - _Illl1I11I1I1.At >= 10 then
			_vohwmamvspd.UpgradePending[_qwyaglxhqysyn] = nil
			_vohwmamvspd.TowerCooldowns[_qwyaglxhqysyn] = _0x96faba9a + 15
			_vohwmamvspd.Failures[_qwyaglxhqysyn] = { Wave = Hub.Wave(), Cash = Hub.Cash(), Level = _pwqdfnod.Level }
			Hub.SetStatus(
				"Auto",
				"Upgrade unconfirmed: " .. _pwqdfnod.Name .. " | paused until wave/cash/level changes"
			)
		end
	end
end
function Hub.Auto.UpgradeStep()
	if not Settings.AutoUpgrade then
		return false
	end
	local _ceogttwfwjtc = Hub.Auto
	local lI1II1II11Il1I = _ceogttwfwjtc.Budget()
	local _Il1ll1I1III1I = {}
	for IllI1II1lI, _i_vvukn_rxuf in ipairs(Hub.Owned()) do
		local _0x30c4 = _i_vvukn_rxuf.Id
		local _vfvsuxqgtml = _ceogttwfwjtc.Failures[_0x30c4]
		local _rcihref = Hub.UpgradeCost(_i_vvukn_rxuf)
		local _tpaxxeslfw = not _vfvsuxqgtml
			or _i_vvukn_rxuf.Level ~= _vfvsuxqgtml.Level
			or Hub.Wave() ~= _vfvsuxqgtml.Wave
			or Hub.Cash() > _vfvsuxqgtml.Cash + 100
		if
			_tpaxxeslfw
			and not _ceogttwfwjtc.UpgradePending[_0x30c4]
			and os.clock() >= (_ceogttwfwjtc.TowerCooldowns[_0x30c4] or 0)
			and (
				_rcihref and _rcihref > 0 and _rcihref <= lI1II1II11Il1I
				or not _rcihref and lI1II1II11Il1I > 0 and not _ceogttwfwjtc.Busy()
			)
		then
			table.insert(_Il1ll1I1III1I, { Tower = _i_vvukn_rxuf, Price = _rcihref })
		end
	end
	table.sort(_Il1ll1I1III1I, function(_ywhtmcpnlac, _lllIl1II)
		local _lI1IllIll11I, _1lI1l1I = _ywhtmcpnlac.Price or math.huge, _lllIl1II.Price or math.huge
		if _lI1IllIll11I == _1lI1l1I then
			return tostring(_ywhtmcpnlac.Tower.Id) < tostring(_lllIl1II.Tower.Id)
		end
		return _lI1IllIll11I < _1lI1l1I
	end)
	local _0x95a0d1e = _Il1ll1I1III1I[1]
	if not _0x95a0d1e then
		return false
	end
	local _0xeb2fea7e = _0x95a0d1e.Tower
	local _0xfa86 = { At = os.clock(), Level = tonumber(_0xeb2fea7e.Level) or 1, Cost = _0x95a0d1e.Price }
	_ceogttwfwjtc.UpgradePending[_0xeb2fea7e.Id] = _0xfa86
	local lIll1ll111Ill, _hkdbafs = Hub.Fire("TowerUpgrade", { Id = _0xeb2fea7e.Id })
	if not lIll1ll111Ill then
		_ceogttwfwjtc.UpgradePending[_0xeb2fea7e.Id] = nil
		_ceogttwfwjtc.TowerCooldowns[_0xeb2fea7e.Id] = os.clock() + 2
		Hub.SetStatus("Auto", tostring(_hkdbafs))
	else
		Hub.SetStatus("Auto", "Upgrading " .. _0xeb2fea7e.Name .. " | waiting for level confirmation")
	end
	return true
end
function Hub.Auto.PlaceStep()
	if not Settings.AutoPlace then
		return false
	end
	local _1l1111lI1lIll = Hub.Auto
	local _0x8d14 = Hub.Equipped()
	local _xmjevabmpyr = _1l1111lI1lIll.Budget()
	if #_0x8d14 == 0 then
		Hub.SetStatus("Auto", "Waiting for equipped loadout from local replica")
		return false
	end
	local l1111lI11l1 = Hub.GUI("Stats/OtherUI/Towers")
	if l1111lI11l1 then
		local _l1IIlI11I11, _0x1d238032 = l1111lI11l1.Text:match("(%d+)%s*/%s*(%d+)")
		local _0x32c56 = 0
		for _sditnyywwwfqq in pairs(_1l1111lI1lIll.PlacePending) do
			_0x32c56 = _0x32c56 + 1
		end
		if _l1IIlI11I11 and tonumber(_l1IIlI11I11) + _0x32c56 >= tonumber(_0x1d238032) then
			Hub.SetStatus("Auto", "Tower limit reached / reserved")
			return false
		end
	end
	local _0x0d06e3, IIlll11I1l
	local ll111I1IIl1, _0x548e, I11II1I11I11l = 0, 0, math.huge
	for _1IIlIIIll1II1 = 1, #_0x8d14 do
		_1l1111lI1lIll.SlotIndex = (_1l1111lI1lIll.SlotIndex or 0) % #_0x8d14 + 1
		local _0xc34a4 = _0x8d14[_1l1111lI1lIll.SlotIndex]
		local _0x38d5c4ad = Hub.UnitCost(_0xc34a4.Name, _0xc34a4)
		if not _0x38d5c4ad or _0x38d5c4ad <= 0 then
			ll111I1IIl1 = ll111I1IIl1 + 1
		end
		if _1l1111lI1lIll.PlacePending[_0xc34a4.Id] then
			_0x548e = _0x548e + 1
		end
		if _0x38d5c4ad and _0x38d5c4ad > 0 then
			I11II1I11I11l = math.min(I11II1I11I11l, _0x38d5c4ad)
		end
		if
			not _1l1111lI1lIll.PlacePending[_0xc34a4.Id]
			and os.clock() >= (_1l1111lI1lIll.SlotCooldowns[_0xc34a4.Id] or 0)
			and _0x38d5c4ad
			and _0x38d5c4ad > 0
			and _0x38d5c4ad <= _xmjevabmpyr
		then
			_0x0d06e3, IIlll11I1l = _0xc34a4, _0x38d5c4ad
			break
		end
	end
	if not _0x0d06e3 then
		local _ngbeky_
		if _0x548e == #_0x8d14 then
			_ngbeky_ = "Waiting for TowerAdd confirmation | " .. _0x548e .. " slot(s) pending"
		elseif ll111I1IIl1 == #_0x8d14 then
			_ngbeky_ = "Cannot read equipped slot prices | cash " .. Hub.Cash()
		elseif I11II1I11I11l > _xmjevabmpyr then
			_ngbeky_ = "Waiting for money | available " .. _xmjevabmpyr .. " / cheapest " .. I11II1I11I11l
		else
			_ngbeky_ = "Waiting for slot cooldown / pending confirmation | available " .. _xmjevabmpyr
		end
		Hub.SetStatus("Auto", _ngbeky_)
		return false
	end
	local _Il1IIIIll11I = Hub.PlaceCandidate()
	if not _Il1IIIIll11I then
		Hub.SetStatus("Auto", "Searching for clear ground beside the path")
		return false
	end
	if
		not Hub.Running
		or not Settings.AutoPlace
		or Hub.Playing
		or Hub.Recording
		or not Hub.Active()
		or Settings.AutoPlayback and not Hub.PlaybackCompleted
		or IIlll11I1l > _1l1111lI1lIll.Budget()
	then
		return false
	end
	local _0x8419 = false
	for _0x24f6, _0x5b4a477 in ipairs(Hub.Equipped()) do
		if _0x5b4a477.Id == _0x0d06e3.Id and _0x5b4a477.Name == _0x0d06e3.Name then
			_0x8419 = true
			break
		end
	end
	if not _0x8419 then
		return false
	end
	local _hpnok_pr = {}
	for _0x00947, _ll1IlI1l1I in ipairs(Hub.Owned()) do
		_hpnok_pr[_ll1IlI1l1I.Id] = true
	end
	Hub.Candidate = 0
	local _I11llIIl = { Name = _0x0d06e3.Name, UnitId = _0x0d06e3.Id, CFrame = { _Il1IIIIll11I:GetComponents() } }
	_1l1111lI1lIll.PlacePending[_0x0d06e3.Id] =
		{ At = os.clock(), Before = _hpnok_pr, Action = _I11llIIl, Cost = IIlll11I1l }
	local _dc_kauolfivi, _0xfcac = Hub.Fire(
		"TowerAdd",
		{ Name = _0x0d06e3.Name, UnitId = _0x0d06e3.Id, Pos = _Il1IIIIll11I.Position, CFrame = _Il1IIIIll11I }
	)
	if not _dc_kauolfivi then
		_1l1111lI1lIll.PlacePending[_0x0d06e3.Id] = nil
		_1l1111lI1lIll.SlotCooldowns[_0x0d06e3.Id] = os.clock() + 2
		Hub.SetStatus("Auto", tostring(_0xfcac))
	else
		Hub.SetStatus("Auto", "Placing " .. _0x0d06e3.Name .. " | waiting for tower confirmation")
	end
	return true
end
function Hub.AutoStep()
	local _1l1l1l1 = Hub.Auto
	_1l1l1l1.Poll()
	if not Settings.AutoPlace and not Settings.AutoUpgrade then
		Hub.SetStatus("Auto", _1l1l1l1.Busy() and "Disabled | resolving outstanding requests" or "Disabled")
		return
	end
	if Hub.Playing or Hub.Recording then
		Hub.SetStatus("Auto", "Paused: macro recording / playback")
		return
	end
	if Settings.AutoPlayback and not Hub.PlaybackCompleted then
		Hub.SetStatus("Auto", Hub.PlaybackFailure and "Paused: macro playback failed" or "Waiting for macro completion")
		return
	end
	if not Hub.Active() then
		Hub.SetStatus("Auto", "Waiting for a match")
		return
	end
	Hub.PathTarget()
	if Settings.AutoPlace and #Hub.Equipped() == 0 and os.clock() >= (_1l1l1l1.HydrateAt or 0) then
		_1l1l1l1.HydrateAttempts = (_1l1l1l1.HydrateAttempts or 0) + 1
		_1l1l1l1.HydrateAt = os.clock() + (_1l1l1l1.HydrateAttempts <= 3 and 10 or 30)
		Hub.Hydrate()
	end
	if os.clock() < _1l1l1l1.NextAt then
		return
	end
	local _wumfwtrw_zv_ = false
	if _1l1l1l1.PlaceTurn then
		_wumfwtrw_zv_ = _1l1l1l1.PlaceStep()
		if not _wumfwtrw_zv_ then
			_wumfwtrw_zv_ = _1l1l1l1.UpgradeStep()
		end
	else
		_wumfwtrw_zv_ = _1l1l1l1.UpgradeStep()
		if not _wumfwtrw_zv_ then
			_wumfwtrw_zv_ = _1l1l1l1.PlaceStep()
		end
	end
	if _wumfwtrw_zv_ then
		_1l1l1l1.PlaceTurn = not _1l1l1l1.PlaceTurn
	end
	_1l1l1l1.NextAt = os.clock() + Hub.AutoInterval()
end
Hub.Skip = { NextAt = 0, LastWave = nil }
function Hub.IsAutoSkipStopped(_ywgxgltbs)
	local ll11lIIIl = Settings.StopAutoSkipAt
	if Hub.Skip.StopText ~= ll11lIIIl then
		Hub.Skip.StopText, Hub.Skip.StopWaves = ll11lIIIl, {}
		for _0x32fd in tostring(ll11lIIIl):gmatch("[^,%s;]+") do
			if _0x32fd:match("^%d+$") then
				local _miwlnojl = tonumber(_0x32fd)
				if _miwlnojl and _miwlnojl >= 1 then
					Hub.Skip.StopWaves[_miwlnojl] = true
				end
			end
		end
	end
	return Hub.Skip.StopWaves[_ywgxgltbs] == true
end
function Hub.SkipStep()
	if not Settings.AutoSkip then
		return
	end
	if not Hub.Active() then
		return
	end
	local _svkwraxypwii = Hub.GUI("Stats/Wave")
	local _rwkfoooelg = _svkwraxypwii and _svkwraxypwii.Text:lower():match("^%s*intermission") ~= nil
	local l1Il1l11ll1ll = Hub.Wave()
	if Hub.Skip.LastWave ~= l1Il1l11ll1ll or Hub.Skip.LastIntermission ~= _rwkfoooelg then
		Hub.Skip.LastWave = l1Il1l11ll1ll
		Hub.Skip.LastIntermission = _rwkfoooelg
		Hub.Skip.NextAt = 0
	end
	if not _rwkfoooelg and Hub.IsAutoSkipStopped(l1Il1l11ll1ll) then
		return
	end
	local _0x6678f641 = Hub.GUI("Stats/WaveSkipGui")
	local _0xdcd848e = Hub.GUI("Stats/WaveSkipGui/Title")
	if not Hub.Visible(_0x6678f641) then
		return
	end
	local _vqhpesigmiwsy = _0xdcd848e and _0xdcd848e.Text or ""
	local I1IllIIl111, l1Il1l1IIlII = _vqhpesigmiwsy:match("(%d+)%s*/%s*(%d+)")
	if I1IllIIl111 and tonumber(l1Il1l1IIlII) > 0 and tonumber(I1IllIIl111) >= tonumber(l1Il1l1IIlII) then
		return
	end
	if os.clock() < Hub.Skip.NextAt then
		return
	end
	Hub.Skip.NextAt = os.clock() + 2
	Hub.SendSkip("AutoSkip")
end
function Hub.Visual()
	local _uesflrrorr = Hub.Auto
	if not Settings.ShowRange or not Hub.Active() then
		Hub.ClearAutoVisual()
		return
	end
	if os.clock() - (_uesflrrorr.LastVisualAt or -math.huge) < 0.5 then
		return
	end
	_uesflrrorr.LastVisualAt = os.clock()
	local _va_hngillofs = Hub.PlacementNodes()
	if not _va_hngillofs then
		Hub.ClearAutoVisual()
		return
	end
	if Hub.Ring and _uesflrrorr.VisualNodes == _va_hngillofs then
		return
	end
	Hub.ClearAutoVisual()
	local _0xec17e = Instance.new("Model")
	_0xec17e.Name = "CameraTDAutoPlayPlacementNodes"
	Hub.Ring, _uesflrrorr.VisualNodes = _0xec17e, _va_hngillofs
	_0xec17e.Parent = Workspace
	for _0xc1307e, _umcmwjnyrj in ipairs(_va_hngillofs) do
		if _0xc1307e % 12 == 0 then
			task.wait()
		end
		if
			not Hub.Running
			or not Settings.ShowRange
			or not Hub.Active()
			or Hub.Ring ~= _0xec17e
			or _uesflrrorr.PathNodes ~= _va_hngillofs
		then
			if Hub.Ring == _0xec17e then
				Hub.ClearAutoVisual()
			end
			return
		end
		local _1lIl1I1llI = Instance.new("Part")
		_1lIl1I1llI.Name, _1lIl1I1llI.Shape = "PlacementNode", Enum.PartType.Cylinder
		_1lIl1I1llI.Size = Vector3.new(0.06, 2.4, 2.4)
		_1lIl1I1llI.CFrame = CFrame.new(_umcmwjnyrj.Position + Vector3.new(0, 0.08, 0))
			* CFrame.Angles(0, 0, math.pi * 0.5)
		_1lIl1I1llI.Anchored, _1lIl1I1llI.CanCollide, _1lIl1I1llI.CanTouch, _1lIl1I1llI.CanQuery =
			true, false, false, false
		_1lIl1I1llI.CastShadow = false
		_1lIl1I1llI.Material = Enum.Material.Neon
		_1lIl1I1llI.Color, _1lIl1I1llI.Transparency = Color3.fromRGB(70, 230, 100), 0.35
		_1lIl1I1llI.Parent = _0xec17e
	end
end
Hub.VisualOriginal = setmetatable({}, { __mode = "k" })
function Hub.CombatVisualScope(_lll1l111I1I)
	local _0xf81fe90e, _0xed92 = false, false
	local l1IlI11II1I11 = _lll1l111I1I
	while l1IlI11II1I11 and l1IlI11II1I11 ~= Workspace do
		local _lI1lIIlIIII = l1IlI11II1I11.Name
		if _lI1lIIlIIII == "AnimSaves" or _lI1lIIlIIII == "PlacingTowers" then
			return false, false
		end
		if _lI1lIIlIIII == "Enemies" or _lI1lIIlIIII == "Towers" or _lI1lIIlIIII == "Units" then
			_0xf81fe90e = true
		end
		if
			_lI1lIIlIIII == "Effects"
			or _lI1lIIlIIII == "VFX"
			or _lI1lIIlIIII == "Projectiles"
			or _lI1lIIlIIII == "SpawnEffects"
			or _lI1lIIlIIII == "RangeCircles"
		then
			_0xf81fe90e, _0xed92 = true, true
		end
		l1IlI11II1I11 = l1IlI11II1I11.Parent
	end
	return _0xf81fe90e and l1IlI11II1I11 == Workspace, _0xed92
end
function Hub.VisualSet(_0x75b3, _I1III1l, IlIlIlIl)
	local _lllI11Ill1II = Hub.VisualOriginal[_0x75b3]
	if not _lllI11Ill1II then
		_lllI11Ill1II = {}
		Hub.VisualOriginal[_0x75b3] = _lllI11Ill1II
	end
	pcall(function()
		if _lllI11Ill1II[_I1III1l] == nil then
			local _0x102b965c = Hub.FPSOriginal[_0x75b3]
			if _0x102b965c and _0x102b965c[_I1III1l] ~= nil then
				_lllI11Ill1II[_I1III1l] = _0x102b965c[_I1III1l]
			else
				_lllI11Ill1II[_I1III1l] = _0x75b3[_I1III1l]
			end
		end
		_0x75b3[_I1III1l] = IlIlIlIl
	end)
end
function Hub.CombatVisualObject(_0x8fa9e113)
	if not Hub.Running or not Settings.RemoveVisuals then
		return
	end
	local _I1I111I, Il1I1ll1lIlI = Hub.CombatVisualScope(_0x8fa9e113)
	if not _I1I111I then
		return
	end
	local _srfbrjaznmclb = Settings.VisualMethod == "Full (For Afk)"
	if _0x8fa9e113:IsA("BasePart") then
		if _srfbrjaznmclb or Il1I1ll1lIlI then
			Hub.VisualSet(_0x8fa9e113, "LocalTransparencyModifier", 1)
		end
	elseif _0x8fa9e113:IsA("Decal") or _0x8fa9e113:IsA("Texture") then
		if _srfbrjaznmclb or Il1I1ll1lIlI then
			Hub.VisualSet(_0x8fa9e113, "Transparency", 1)
		end
	elseif _0x8fa9e113:IsA("BillboardGui") or _0x8fa9e113:IsA("SurfaceGui") then
		if _srfbrjaznmclb or Il1I1ll1lIlI then
			Hub.VisualSet(_0x8fa9e113, "Enabled", false)
		end
	elseif
		_0x8fa9e113:IsA("ParticleEmitter")
		or _0x8fa9e113:IsA("Trail")
		or _0x8fa9e113:IsA("Beam")
		or _0x8fa9e113:IsA("Smoke")
		or _0x8fa9e113:IsA("Fire")
		or _0x8fa9e113:IsA("Sparkles")
		or _0x8fa9e113:IsA("Light")
		or _0x8fa9e113:IsA("Highlight")
	then
		Hub.VisualSet(_0x8fa9e113, "Enabled", false)
	elseif _0x8fa9e113:IsA("Sound") then
		Hub.VisualSet(_0x8fa9e113, "Volume", 0)
	end
end
function Hub.RestoreCombatVisuals()
	for _marraxew, _0x8992552 in pairs(Hub.VisualOriginal) do
		for _l1II1Il, _0x892ce in pairs(_0x8992552) do
			pcall(function()
				if
					Hub.Running
					and Settings.FPSBoost
					and Hub.FPSOriginal[_marraxew]
					and Hub.FPSOriginal[_marraxew][_l1II1Il] ~= nil
				then
					if _l1II1Il == "Enabled" then
						_marraxew[_l1II1Il] = false
					elseif _l1II1Il == "Transparency" then
						_marraxew[_l1II1Il] = 1
					else
						_marraxew[_l1II1Il] = _0x892ce
					end
				else
					_marraxew[_l1II1Il] = _0x892ce
				end
			end)
		end
	end
	Hub.VisualOriginal = setmetatable({}, { __mode = "k" })
end
function Hub.SetRemoveVisuals(_wnbxiwygoige)
	Hub.VisualGeneration = (Hub.VisualGeneration or 0) + 1
	local _0x20ce = Hub.VisualGeneration
	if Hub.VisualConnection then
		Hub.VisualConnection:Disconnect()
		Hub.VisualConnection = nil
	end
	Hub.RestoreCombatVisuals()
	if not _wnbxiwygoige or not Hub.Running then
		return
	end
	if Settings.VisualMethod ~= "Full (For Afk)" then
		Settings.VisualMethod = "Normal"
	end
	local _0xeae9d, _xkaiynuvaczfk, _oumbarz = {}, setmetatable({}, { __mode = "k" }), false
	local function _bftelgxogg(_11I1IIl)
		if
			not (
				_11I1IIl:IsA("BasePart")
				or _11I1IIl:IsA("Decal")
				or _11I1IIl:IsA("Texture")
				or _11I1IIl:IsA("LayerCollector")
				or _11I1IIl:IsA("ParticleEmitter")
				or _11I1IIl:IsA("Trail")
				or _11I1IIl:IsA("Beam")
				or _11I1IIl:IsA("Smoke")
				or _11I1IIl:IsA("Fire")
				or _11I1IIl:IsA("Sparkles")
				or _11I1IIl:IsA("Light")
				or _11I1IIl:IsA("Highlight")
				or _11I1IIl:IsA("Sound")
			) or _xkaiynuvaczfk[_11I1IIl]
		then
			return
		end
		_xkaiynuvaczfk[_11I1IIl] = true
		_0xeae9d[#_0xeae9d + 1] = _11I1IIl
		if _oumbarz then
			return
		end
		_oumbarz = true
		task.defer(function()
			local _bhumepjwnm, _lI1I111II1II = 1, os.clock()
			while
				Hub.Running
				and Settings.RemoveVisuals
				and _0x20ce == Hub.VisualGeneration
				and _bhumepjwnm <= #_0xeae9d
			do
				local _khdvbnwlib = _0xeae9d[_bhumepjwnm]
				_0xeae9d[_bhumepjwnm] = false
				_bhumepjwnm = _bhumepjwnm + 1
				_xkaiynuvaczfk[_khdvbnwlib] = nil
				if _khdvbnwlib.Parent then
					Hub.CombatVisualObject(_khdvbnwlib)
				end
				if os.clock() - _lI1I111II1II >= 0.002 then
					task.wait()
					_lI1I111II1II = os.clock()
				end
			end
			_0xeae9d = {}
			_oumbarz = false
		end)
	end
	Hub.VisualConnection = Workspace.DescendantAdded:Connect(_bftelgxogg)
	task.spawn(function()
		local I1llIlIl1Illl, _bxrckjhb, _dxidxnvrv = { Workspace }, 1, os.clock()
		while
			Hub.Running
			and Settings.RemoveVisuals
			and _0x20ce == Hub.VisualGeneration
			and _bxrckjhb <= #I1llIlIl1Illl
		do
			local _0xe9094a7 = I1llIlIl1Illl[_bxrckjhb]
			I1llIlIl1Illl[_bxrckjhb] = false
			_bxrckjhb = _bxrckjhb + 1
			for _0xf8e5ce, _dqwurtjqqti in ipairs(_0xe9094a7:GetChildren()) do
				if _dqwurtjqqti.Name ~= "AnimSaves" and _dqwurtjqqti.Name ~= "PlacingTowers" then
					_bftelgxogg(_dqwurtjqqti)
					I1llIlIl1Illl[#I1llIlIl1Illl + 1] = _dqwurtjqqti
				end
				if os.clock() - _dxidxnvrv >= 0.002 then
					task.wait()
					_dxidxnvrv = os.clock()
				end
				if _0x20ce ~= Hub.VisualGeneration or not Hub.Running or not Settings.RemoveVisuals then
					return
				end
			end
		end
	end)
end
function Hub.FPSSet(_ntcggqh, _1IIIl111IIIII, _twjqhpo)
	Hub.FPSOriginal[_ntcggqh] = Hub.FPSOriginal[_ntcggqh] or {}
	if Hub.FPSOriginal[_ntcggqh][_1IIIl111IIIII] == nil then
		local _wsnjcovcunzli, lIlllI1lll1l = pcall(function()
			return _ntcggqh[_1IIIl111IIIII]
		end)
		if _wsnjcovcunzli then
			local _0x7b5162a5 = Hub.VisualOriginal[_ntcggqh]
			if _0x7b5162a5 and _0x7b5162a5[_1IIIl111IIIII] ~= nil then
				lIlllI1lll1l = _0x7b5162a5[_1IIIl111IIIII]
			end
			Hub.FPSOriginal[_ntcggqh][_1IIIl111IIIII] = lIlllI1lll1l
		end
	end
	pcall(function()
		_ntcggqh[_1IIIl111IIIII] = _twjqhpo
	end)
end
function Hub.FPSObject(_xyfqlfhruufm)
	if
		_xyfqlfhruufm:IsA("ParticleEmitter")
		or _xyfqlfhruufm:IsA("Trail")
		or _xyfqlfhruufm:IsA("Beam")
		or _xyfqlfhruufm:IsA("Smoke")
		or _xyfqlfhruufm:IsA("Fire")
		or _xyfqlfhruufm:IsA("Sparkles")
		or _xyfqlfhruufm:IsA("PostEffect")
	then
		Hub.FPSSet(_xyfqlfhruufm, "Enabled", false)
	elseif _xyfqlfhruufm:IsA("BasePart") then
		Hub.FPSSet(_xyfqlfhruufm, "CastShadow", false)
		Hub.FPSSet(_xyfqlfhruufm, "Material", Enum.Material.SmoothPlastic)
	elseif _xyfqlfhruufm:IsA("Decal") or _xyfqlfhruufm:IsA("Texture") then
		Hub.FPSSet(_xyfqlfhruufm, "Transparency", 1)
	end
end
function Hub.QueueFPSObject(_imcawexzwv)
	if not Hub.Running or not Settings.FPSBoost then
		return
	end
	local _pffg_lzsgk = Hub.FPSQueue
	if _pffg_lzsgk then
		_pffg_lzsgk[#_pffg_lzsgk + 1] = _imcawexzwv
		return
	end
	_pffg_lzsgk = { _imcawexzwv }
	Hub.FPSQueue = _pffg_lzsgk
	task.defer(function()
		local lII1l1IIl11I, IIlll1I1Il1I = 1, os.clock()
		while Hub.Running and Settings.FPSBoost and Hub.FPSQueue == _pffg_lzsgk and lII1l1IIl11I <= #_pffg_lzsgk do
			local _0xb5f5fa2 = _pffg_lzsgk[lII1l1IIl11I]
			if _0xb5f5fa2.Parent then
				pcall(Hub.FPSObject, _0xb5f5fa2)
			end
			lII1l1IIl11I = lII1l1IIl11I + 1
			if lII1l1IIl11I % 16 == 0 and os.clock() - IIlll1I1Il1I >= 0.002 then
				task.wait()
				IIlll1I1Il1I = os.clock()
			end
		end
		if Hub.FPSQueue == _pffg_lzsgk then
			Hub.FPSQueue = nil
		end
	end)
end
function Hub.FPS(_0xcd795)
	Hub.SetStatus(
		"Performance",
		_0xcd795 and "Disabling effects, shadows and post-processing" or "Original effects and shadows restored"
	)
	if _0xcd795 then
		Hub.FPSSet(Lighting, "GlobalShadows", false)
		task.spawn(function()
			local _0x00b33498 = Workspace:GetDescendants()
			local I1lIII1l1lllll = os.clock()
			for _1l1l1I11I, _w_sprhaxo_x in ipairs(_0x00b33498) do
				if not Hub.Running or not Settings.FPSBoost then
					return
				end
				Hub.FPSObject(_w_sprhaxo_x)
				if _1l1l1I11I % 16 == 0 and os.clock() - I1lIII1l1lllll >= 0.002 then
					task.wait()
					I1lIII1l1lllll = os.clock()
				end
			end
			for Ill1IlIIl11lI1, l11lll1l in ipairs(Lighting:GetDescendants()) do
				Hub.FPSObject(l11lll1l)
			end
		end)
	else
		Hub.FPSQueue = nil
		for _0x8aa59d, _fvjynkwscw in pairs(Hub.FPSOriginal) do
			for _0x46d3, _pifexgtif in pairs(_fvjynkwscw) do
				pcall(function()
					_0x8aa59d[_0x46d3] = _pifexgtif
				end)
			end
		end
		Hub.FPSOriginal = setmetatable({}, { __mode = "k" })
		if Hub.Running and Settings.RemoveVisuals then
			for _nuefbysnqwmxj in pairs(Hub.VisualOriginal) do
				Hub.CombatVisualObject(_nuefbysnqwmxj)
			end
		end
	end
end
function Hub.ValidWebhook(Il1lI1IIl)
	if type(Il1lI1IIl) ~= "string" then
		return false
	end
	return Il1lI1IIl:match("^https://discord%.com/api/webhooks/%d+/[%w_%-]+$") ~= nil
		or Il1lI1IIl:match("^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$") ~= nil
end
function Hub.RequestFunction()
	for _11l1lllI1I1, IIIIIIIll11l11 in pairs({ http_request, request, syn and syn.request, fluxus and fluxus.request }) do
		if type(IIIIIIIll11l11) == "function" then
			return IIIIIIIll11l11
		end
	end
end
function Hub.SummonRarities(_csv_yefgbffy)
	_csv_yefgbffy = _csv_yefgbffy or Settings.SummonCrate or "Basic Crate"
	local _lIllIlII, llIIl1Il11111 = Hub.Invoke("GetSummonSet")
	local l1II1Il1Il = _lIllIlII and type(llIIl1Il11111) == "table" and llIIl1Il11111[_csv_yefgbffy]
	if type(l1II1Il1Il) == "table" then
		local _syhwluspjsf, _vwmsjeicbid = {}, {}
		for _1IlI1ll1I, _yjyieszghx_n in pairs(l1II1Il1Il) do
			if type(_1IlI1ll1I) == "string" and type(_yjyieszghx_n) == "string" then
				if _syhwluspjsf[_yjyieszghx_n] and _syhwluspjsf[_yjyieszghx_n] ~= _1IlI1ll1I then
					_vwmsjeicbid[_yjyieszghx_n] = true
				end
				_syhwluspjsf[_yjyieszghx_n] = _1IlI1ll1I
			end
		end
		for Il11I11lIIlIl in pairs(_vwmsjeicbid) do
			_syhwluspjsf[Il11I11lIIlIl] = nil
		end
		return _syhwluspjsf
	end
	local _II11lI1I1lII = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), "Main/Main/Summon/SummonFrame/List/Title")
	if
		_II11lI1I1lII and _II11lI1I1lII.Text ~= _csv_yefgbffy
		or not _II11lI1I1lII and _csv_yefgbffy ~= "Basic Crate"
	then
		return {}
	end
	local _0xfd651 = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), "Main/Main/Summon/SummonFrame/List/Units")
	local _1IIlII1lll, _fgioshik = {}, {}
	if _0xfd651 then
		for Il11II11I1, _0x4c7adbc in ipairs(_0xfd651:GetChildren()) do
			if _0x4c7adbc.Name ~= "UnitHolder" and _0x4c7adbc.Name ~= "Template" then
				local _mgcytavuf = Hub.Path(_0x4c7adbc, "UnitFrame/UnitName")
				local _0x831d = Hub.Path(_0x4c7adbc, "UnitFrame/UnitChance")
				local _zehys_rtgvu = _mgcytavuf and tostring(_mgcytavuf.Text):gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
				if _zehys_rtgvu and _zehys_rtgvu ~= "" and _0x831d and tostring(_0x831d.Text):match("%d") then
					if _1IIlII1lll[_zehys_rtgvu] and _1IIlII1lll[_zehys_rtgvu] ~= _0x4c7adbc.Name then
						_fgioshik[_zehys_rtgvu] = true
					end
					_1IIlII1lll[_zehys_rtgvu] = _0x4c7adbc.Name
				end
			end
		end
	end
	for _l1llIIl in pairs(_fgioshik) do
		_1IIlII1lll[_l1llIIl] = nil
	end
	return _1IIlII1lll
end
function Hub.ResolveSummonRarities(I1l11I11, IlIIII1l, _1I1l11111I1)
	local _0x306ce1ff =
		{ Basic = true, Uncommon = true, Rare = true, Epic = true, Legendary = true, Mythic = true, Godly = true }
	local IllIlI1II1Il, _0x6cfb7 = {}, {}
	local function _pl_zb_vte(IIIl1III1, _i_mbepr)
		if type(IIIl1III1) ~= "string" or not _0x306ce1ff[_i_mbepr] then
			return
		end
		if IllIlI1II1Il[IIIl1III1] and IllIlI1II1Il[IIIl1III1] ~= _i_mbepr then
			_0x6cfb7[IIIl1III1] = true
		end
		IllIlI1II1Il[IIIl1III1] = _i_mbepr
	end
	for _0xd89fa, _l1lI111ll in pairs(_1I1l11111I1 or {}) do
		_pl_zb_vte(_0xd89fa, _l1lI111ll)
	end
	for I11I11llIl, _0xe3f33 in ipairs(I1l11I11) do
		if type(_0xe3f33) == "table" then
			_pl_zb_vte(_0xe3f33.Name, _0xe3f33.Rarity)
		end
	end
	local _0x3ad415c5 = false
	for IlIl1lI1l, l1IIlI1IIl1 in ipairs(I1l11I11) do
		if not IllIlI1II1Il[l1IIlI1IIl1.Name] or _0x6cfb7[l1IIlI1IIl1.Name] then
			_0x3ad415c5 = true
		end
	end
	if _0x3ad415c5 then
		for IIl1II1lIIlI1, _0x426c in pairs(Hub.SummonRarities(IlIIII1l)) do
			_pl_zb_vte(IIl1II1lIIlI1, _0x426c)
		end
		for I1lll111l = 1, 8 do
			local _11l1I1IIl1 = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), "Main/SummonedFrame")
			local _sicndbqwpyp = {}
			local llIIll111III1I = _11l1I1IIl1 ~= nil
			for _0xa07fa4, _0xd667 in ipairs(I1l11I11) do
				local _0xbf8f = _11l1I1IIl1 and _11l1I1IIl1:FindFirstChild("Card_" .. _0xa07fa4)
				local _0x694b = _0xbf8f and Hub.Path(_0xbf8f, "Holder/UnitName")
				local _pzosywqpe_km = _0xbf8f and Hub.Path(_0xbf8f, "Holder/RarityFrame/Rarity")
				if
					not _0x694b
					or _0x694b.Text ~= _0xd667.Name
					or not _pzosywqpe_km
					or not _0x306ce1ff[_pzosywqpe_km.Text]
				then
					llIIll111III1I = false
					break
				end
				_sicndbqwpyp[#_sicndbqwpyp + 1] = { Name = _0x694b.Text, Rarity = _pzosywqpe_km.Text }
			end
			if llIIll111III1I then
				local _puhcbsodoyn, _qpmbrhxl = {}, {}
				for IIIIIIl1, _0x3e02 in ipairs(_sicndbqwpyp) do
					if _puhcbsodoyn[_0x3e02.Name] and _puhcbsodoyn[_0x3e02.Name] ~= _0x3e02.Rarity then
						_qpmbrhxl[_0x3e02.Name] = true
					end
					_puhcbsodoyn[_0x3e02.Name] = _0x3e02.Rarity
				end
				for _yesrm_euvego, __pjczginlwkm in pairs(_puhcbsodoyn) do
					if not _qpmbrhxl[_yesrm_euvego] then
						IllIlI1II1Il[_yesrm_euvego] = __pjczginlwkm
						_0x6cfb7[_yesrm_euvego] = nil
					end
				end
				break
			end
			local _0x4104f7 = true
			for _fepnvmetppz, _lII111IIl in ipairs(I1l11I11) do
				if not IllIlI1II1Il[_lII111IIl.Name] or _0x6cfb7[_lII111IIl.Name] then
					_0x4104f7 = false
					break
				end
			end
			if _0x4104f7 or not Hub.Running then
				break
			end
			task.wait(0.05)
		end
	end
	for _vhybnutsgz in pairs(_0x6cfb7) do
		IllIlI1II1Il[_vhybnutsgz] = nil
	end
	return IllIlI1II1Il
end
function Hub.SummonText(_lI1I1lI)
	return tostring(_lI1I1lI or ""):gsub("<[^>]+>", ""):gsub("@", "＠"):gsub("([\\`*_~|])", "\\%1"):sub(1, 180)
end
function Hub.SummonCoinCost(lII1lII11ll1I, IlllllIl1I1)
	if IlllllIl1I1 ~= 1 and IlllllIl1I1 ~= 10 then
		return nil
	end
	local _0x6cd63 = Hub.Path(LocalPlayer:FindFirstChild("PlayerGui"), "Main/Main/Summon/SummonFrame")
	local function lIIIl1l1IlII1I(_0x3f4dcfa)
		local _itwvgpjmbxfj = _0x3f4dcfa
				and tostring(_0x3f4dcfa.Text):gsub("<[^>]+>", ""):gsub(",", ""):gsub("%$", ""):match("^%s*(.-)%s*$")
			or ""
		if _itwvgpjmbxfj:match("^%d+$") then
			return tonumber(_itwvgpjmbxfj)
		end
	end
	local _ecxgdtexrqsq = Hub.Path(_0x6cd63, "List/Title")
	if _ecxgdtexrqsq and _ecxgdtexrqsq.Text == lII1lII11ll1I then
		local _y_yzcsmlxkul =
			lIIIl1l1IlII1I(Hub.Path(_0x6cd63, "Buttons/Summon" .. IlllllIl1I1 .. "Button/CurrencyFrame/AmountLabel"))
		if _y_yzcsmlxkul ~= nil then
			return _y_yzcsmlxkul
		end
	end
	local _0x333cbd = lIIIl1l1IlII1I(Hub.Path(_0x6cd63, "Crates/List/Crates/" .. lII1lII11ll1I .. "/Price/Price"))
	if IlllllIl1I1 == 1 then
		return _0x333cbd
	end
	local _0x10472 = Hub.Path(_0x6cd63, "Buttons/Summon10Button/10%Off")
	local _1l1l1ll1Ill = _0x10472 and tonumber(tostring(_0x10472.Text):match("^(%d+)%% OFF!$"))
	if _0x333cbd and _1l1l1ll1Ill and _1l1l1ll1Ill >= 0 and _1l1l1ll1Ill <= 100 then
		local _bzfztbqkw_u = _0x333cbd * IlllllIl1I1 * (100 - _1l1l1ll1Ill) / 100
		if _bzfztbqkw_u % 1 == 0 then
			return _bzfztbqkw_u
		end
	end
end
function Hub.StartSummonSpend()
	Hub.SummonSpend = { Total = 0, Unpriced = 0 }
	return Hub.SummonSpend
end
function Hub.TrackSummonSpend(IIIlIlI1lIl, _gw_iykmg_z, l1I11llI1ll1l, _yowzys_)
	if
		type(_gw_iykmg_z) == "number"
		and _gw_iykmg_z == _gw_iykmg_z
		and _gw_iykmg_z >= 0
		and _gw_iykmg_z < math.huge
		and #_yowzys_ == l1I11llI1ll1l
	then
		IIIlIlI1lIl.Total = IIIlIlI1lIl.Total + _gw_iykmg_z
	else
		IIIlIlI1lIl.Unpriced = IIIlIlI1lIl.Unpriced + 1
	end
	return { Total = IIIlIlI1lIl.Total, Unpriced = IIIlIlI1lIl.Unpriced }
end
function Hub.SummonSpendText(Ill1lIIlIl)
	Ill1lIIlIl = Ill1lIIlIl or { Total = 0, Unpriced = 1 }
	local _0x83e40c = string.format("%.0f", Ill1lIIlIl.Total):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	if Ill1lIIlIl.Unpriced > 0 then
		return _0x83e40c .. "+ (" .. Ill1lIIlIl.Unpriced .. " unpriced batches)"
	end
	return _0x83e40c
end
function Hub.SendSummonWebhook(_0x1d7d6, IlIlIlIIII11, _pmfc_xgqudd, _0x9ae812, _uwzhfrxdrdxb)
	if not Settings.WebhookEnabled or not Settings.WebhookSummon then
		return false, "Summon webhook disabled"
	end
	if type(_0x1d7d6) ~= "table" or #_0x1d7d6 == 0 or #_0x1d7d6 > 100 then
		return false, "No confirmed summon results"
	end
	local _0x44d2, _tqjmnqjxn_fd, llIlI11lIlI, _0xb2c43a = {}, {}, {}, {}
	for l1lIIlIl111l1, _ufeokvsowjw in ipairs(_0x1d7d6) do
		if type(_ufeokvsowjw) ~= "table" or type(_ufeokvsowjw.Name) ~= "string" or _ufeokvsowjw.Name == "" then
			return false, "Invalid summon result"
		end
		local I11lIllI1I1 = _pmfc_xgqudd[_ufeokvsowjw.Name] or "Unknown"
		local _0xcc95 = I11lIllI1I1 .. "\000" .. _ufeokvsowjw.Name .. "\000" .. tostring(_ufeokvsowjw.AutoSell == true)
		if not llIlI11lIlI[_0xcc95] then
			llIlI11lIlI[_0xcc95] = 0
			_0xb2c43a[#_0xb2c43a + 1] =
				{ Key = _0xcc95, Name = _ufeokvsowjw.Name, Rarity = I11lIllI1I1, Sold = _ufeokvsowjw.AutoSell == true }
		end
		llIlI11lIlI[_0xcc95] = llIlI11lIlI[_0xcc95] + 1
	end
	for _gwftmsde, _bivtgero in ipairs(_0xb2c43a) do
		local Ill1l1llIIl1 = Hub.SummonText(_bivtgero.Name)
		local _II1I1Illll = llIlI11lIlI[_bivtgero.Key]
		_0x44d2[#_0x44d2 + 1] = "**"
			.. Hub.SummonText(_bivtgero.Rarity)
			.. "** · "
			.. Ill1l1llIIl1
			.. " ×"
			.. _II1I1Illll
			.. (_bivtgero.Sold and " (Auto-sold)" or "")
		if _bivtgero.Rarity == "Godly" then
			_tqjmnqjxn_fd[#_tqjmnqjxn_fd + 1] = Ill1l1llIIl1 .. (_II1I1Illll > 1 and " x" .. _II1I1Illll or "")
		end
	end
	local _0x7d93f, _0xea26245e
	if #_tqjmnqjxn_fd > 0 then
		_0x7d93f = "DAMN You Lucky Bastard. You Got " .. table.concat(_tqjmnqjxn_fd, ", ") .. "!"
		local _0x075a88 = tostring(Settings.WebhookUserID or ""):match("^%s*(%d+)%s*$")
		if _0x075a88 and #_0x075a88 >= 15 and #_0x075a88 <= 22 then
			_0xea26245e = _0x075a88
			_0x7d93f = "<@" .. _0x075a88 .. "> " .. _0x7d93f
		end
	end
	return Hub.SendDiscord(
		Settings.WebhookURL,
		"Cameraman TD | Summon Results",
		"**Crate:** "
			.. Hub.SummonText(_0x9ae812 or "Basic Crate")
			.. "\n**Summoned:** "
			.. #_0x1d7d6
			.. " / "
			.. tostring(IlIlIlIIII11),
		#_tqjmnqjxn_fd > 0 and 16766720 or 5793266,
		{
			{ name = "Units", value = table.concat(_0x44d2, "\n"):sub(1, 1024), inline = false },
			{ name = "Coin Spent", value = Hub.SummonSpendText(_uwzhfrxdrdxb), inline = true },
		},
		nil,
		{ Content = _0x7d93f, UserID = _0xea26245e }
	)
end
function Hub.SummonOnce(_0xeda3839)
	local _Il1I1I1 = Settings.SummonCrate or "Basic Crate"
	if not table.find({ "Basic Crate", "Mythic Crate" }, _Il1I1I1) then
		return false, "Invalid summon crate"
	end
	local _sqzxdjbyws = Hub.SummonSpend or Hub.StartSummonSpend()
	local _0xfcd1223 = Hub.SummonCoinCost(_Il1I1I1, _0xeda3839)
	local _0x6fc4 = Hub.SummonRarities(_Il1I1I1)
	local _iptpxczxnwajq, _0x841b16b = Hub.Invoke("SummonTowers", _Il1I1I1, _0xeda3839)
	if not Hub.Running then
		return false, "Hub stopped"
	end
	if not _iptpxczxnwajq then
		return false, "Summon call failed: " .. tostring(_0x841b16b)
	end
	if type(_0x841b16b) ~= "table" or #_0x841b16b == 0 then
		return false, "Summon not confirmed; check coins / inventory space"
	end
	local _oeqyxrfok = Hub.TrackSummonSpend(_sqzxdjbyws, _0xfcd1223, _0xeda3839, _0x841b16b)
	if Settings.WebhookEnabled and Settings.WebhookSummon then
		_0x6fc4 = Hub.ResolveSummonRarities(_0x841b16b, _Il1I1I1, _0x6fc4)
		local _0x0f47abc8, _pqseede = Hub.SendSummonWebhook(_0x841b16b, _0xeda3839, _0x6fc4, _Il1I1I1, _oeqyxrfok)
		Hub.WebhookStatus(_0x0f47abc8, _pqseede)
	end
	return true, "Summon x" .. #_0x841b16b .. " confirmed"
end
function Hub.SendDiscord(_0x19bf5b87, _0x374d, _0x04e1, lll1111IIl1llI, _0xc581205d, l1llI1lII1lI, _0xe0521)
	_0x19bf5b87 = tostring(_0x19bf5b87 or ""):match("^%s*(.-)%s*$")
	if not Hub.ValidWebhook(_0x19bf5b87) then
		return false, "Enter a valid Discord webhook URL"
	end
	local _gblvcwje = Hub.RequestFunction()
	if not _gblvcwje then
		return false, "Executor HTTP request unavailable"
	end
	local _powkranvo_y = {
		title = _0x374d,
		description = _0x04e1,
		color = lll1111IIl1llI or 5793266,
		fields = _0xc581205d,
		footer = { text = "Made By krendel" },
	}
	if DateTime then
		_powkranvo_y.timestamp = DateTime.now():ToIsoDate()
	end
	if l1llI1lII1lI then
		_powkranvo_y.image = { url = l1llI1lII1lI }
	end
	local _kxkphdlihcl = { username = "Camera TD Hub", allowed_mentions = { parse = {} }, embeds = { _powkranvo_y } }
	if type(_0xe0521) == "table" then
		_kxkphdlihcl.content = _0xe0521.Content and tostring(_0xe0521.Content):sub(1, 2000) or nil
		local _1l1II1Ill = _0xe0521.UserID
		if type(_1l1II1Ill) == "string" and _1l1II1Ill:match("^%d+$") and #_1l1II1Ill >= 15 and #_1l1II1Ill <= 22 then
			_kxkphdlihcl.allowed_mentions.users = { _1l1II1Ill }
		end
	end
	local II1lIlII, llIl11IIII11 = pcall(HttpService.JSONEncode, HttpService, _kxkphdlihcl)
	if not II1lIlII then
		return false, "Could not encode webhook payload"
	end
	for l1lIl1ll11 = 1, 2 do
		local _II11IlI1IIlI1, lI11lI1llII1I = pcall(
			_gblvcwje,
			{
				Url = _0x19bf5b87,
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = llIl11IIII11,
			}
		)
		if not _II11IlI1IIlI1 then
			return false, "HTTP request failed (executor/network)"
		end
		local _zrtlcmt = type(lI11lI1llII1I) == "table" and tonumber(lI11lI1llII1I.StatusCode or lI11lI1llII1I.Status)
		if not _zrtlcmt then
			return false, "HTTP response has no status; delivery unconfirmed"
		end
		if _zrtlcmt >= 200 and _zrtlcmt < 300 and lI11lI1llII1I.Success ~= false then
			return true, "HTTP " .. _zrtlcmt
		end
		if _zrtlcmt == 429 and l1lIl1ll11 == 1 then
			local _0xf27e42, llllIll1IlIIIl = pcall(HttpService.JSONDecode, HttpService, lI11lI1llII1I.Body or "")
			local I11111ll11 = _0xf27e42 and type(llllIll1IlIIIl) == "table" and tonumber(llllIll1IlIIIl.retry_after)
			if not I11111ll11 or I11111ll11 > 5 then
				return false, "Discord rate limited (HTTP 429)"
			end
			task.wait(math.max(0.1, I11111ll11))
			if not Hub.Running then
				return false, "Hub stopped"
			end
		else
			return false, "Discord returned HTTP " .. _zrtlcmt
		end
	end
	return false, "Discord rate limited (HTTP 429)"
end
function Hub.SendWebhook(IIIIllIl1Il1I1, _0x150b2f, _ftgsexicjw, _0xefc617, _0xdc843)
	if not Settings.WebhookEnabled then
		return false, "Webhook is disabled"
	end
	return Hub.SendDiscord(Settings.WebhookURL, IIIIllIl1Il1I1, _0x150b2f, _ftgsexicjw, _0xefc617, _0xdc843)
end
function Hub.WebhookStatus(_gyexwsiwvnnx, _jsmjkcknd)
	Hub.WebhookLastStatus = { Success = _gyexwsiwvnnx, Reason = _jsmjkcknd, At = os.clock() }
	Hub.SetStatus("Webhook", (_gyexwsiwvnnx and "Sent: " or "Failed: ") .. tostring(_jsmjkcknd))
	if not _gyexwsiwvnnx then
		warn("[Camera TD Hub] Webhook: " .. tostring(_jsmjkcknd))
	end
end
function Hub.AccountCoins()
	return Hub.InventoryData and tonumber(Hub.InventoryData.Money) or nil
end
function Hub.AccountCandy()
	local _yqfyvlhaeavxr = Hub.InventoryData and tonumber(Hub.InventoryData.Candy)
	if _yqfyvlhaeavxr ~= nil then
		return _yqfyvlhaeavxr
	end
	local lIIlll11 = Hub.CrateHUD()
	return lIIlll11
end
function Hub.AccountTotalsField()
	local _0xcc65de, _0x26627b2f = Hub.AccountCoins(), Hub.AccountCandy()
	return {
		name = "Account Totals",
		value = string.format(
			"💵 Total Coins: %s\n🍬 Total Candy: %s",
			_0xcc65de ~= nil and tostring(_0xcc65de) or "Unavailable",
			_0x26627b2f ~= nil and tostring(_0x26627b2f) or "Unavailable"
		),
		inline = false,
	}
end
function Hub.SoloGuard()
	if not Settings.AutoLobby or Settings.Players ~= 1 then
		Hub.SoloReturning = nil
		return
	end
	if game.PlaceId ~= Hub.MatchId or not Settings.AutoLobby or Settings.Players ~= 1 or not Players.GetPlayers then
		return
	end
	local lIl1lI1l11lII = Players:GetPlayers()
	if #lIl1lI1l11lII <= 1 and not Hub.SoloReturning then
		return
	end
	if not Hub.SoloReturning then
		Hub.SoloReturning = true
		Hub.SoloReturnStartedAt = os.clock()
		if Hub.Playing then
			Hub.StopPlayback("Solo queue violation; returning to lobby")
		end
		if Hub.Recording then
			Hub.StopRecord()
		end
		Hub.Notify("Players = 1 but this match has " .. #lIl1lI1l11lII .. " players; returning to lobby")
		local _0x8ce1e1 = #lIl1lI1l11lII
		Hub.SoloWebhookPending = true
		task.spawn(function()
			local _11IllllI1111, _0x1ba93 = Hub.SendWebhook(
				"Camera TD Solo Queue Alert",
				"Players was set to 1, but another player entered the match. Returning this account to lobby.",
				16753920,
				{
					{ name = "Player", value = "||" .. LocalPlayer.Name .. "||", inline = true },
					{ name = "Match Players", value = tostring(_0x8ce1e1), inline = true },
					{ name = "Return Lobby", value = tostring(Hub.LobbyId), inline = false },
				}
			)
			Hub.SoloWebhookPending = false
			Hub.WebhookStatus(_11IllllI1111, _0x1ba93)
		end)
	end
	if Hub.SoloWebhookPending and os.clock() - Hub.SoloReturnStartedAt < 8 then
		return
	end
	if os.clock() < (Hub.Next.SoloReturn or 0) then
		return
	end
	Hub.Next.SoloReturn = os.clock() + 15
	Hub.QueueTeleport()
	local _guzurllkih_ = pcall(function()
		game:GetService("TeleportService"):Teleport(Hub.LobbyId, LocalPlayer)
	end)
	Hub.SetStatus(
		"Match",
		_guzurllkih_ and "Solo guard: returning to lobby" or "Solo guard: teleport failed; retrying in 15s"
	)
end

-- Мёртвая катка: сервер не запускает волну. Признаки на клиенте — счётчик
-- "Wave 0", в Game/Enemies пусто, у Game/Base Health == MaxHealth (никто не
-- доходил). В нормальной катке это состояние живёт секунды, тут — вечно.
-- Держим таймер и уходим в лобби, иначе аккаунт висит в пустом матче.
function Hub.BaseHealth()
	local base = Hub.Path(Workspace, "Game/Base")
	if not base then
		return nil, nil
	end
	return tonumber(base:GetAttribute("Health")), tonumber(base:GetAttribute("MaxHealth"))
end
function Hub.MobCount()
	local folder = Hub.Path(Workspace, "Game/Enemies")
	if not folder then
		return nil
	end
	local count = 0
	for _, child in ipairs(folder:GetChildren()) do
		if child:IsA("Model") or child:IsA("BasePart") then
			count = count + 1
		end
	end
	return count
end
function Hub.DeadMatchState()
	local waveUI = Hub.GUI("Stats/Wave")
	if not waveUI then
		return nil
	end
	local text = tostring(waveUI.Text or "")
	local wave = tonumber(text:match("[Ww]ave%s*(%d+)"))
	local hp, maxhp = Hub.BaseHealth()
	local mobs = Hub.MobCount()
	local full = hp == nil or maxhp == nil or hp >= maxhp
	return {
		Text = text,
		Wave = wave,
		Health = hp,
		MaxHealth = maxhp,
		Mobs = mobs,
		Stuck = wave == 0 and mobs == 0 and full,
	}
end
function Hub.DeadMatchTimeout()
	return math.clamp(math.floor(tonumber(Settings.DeadMatchTimeout) or 60), 20, 300)
end
function Hub.LeaveDeadMatch(now, state)
	Hub.Next.DeadMatch = now + 15
	if Hub.Playing then
		Hub.StopPlayback("Dead match; returning to lobby")
	end
	if Hub.Recording then
		Hub.StopRecord()
	end
	local attempt = (state.Leaving or 0) + 1
	state.Leaving = attempt
	if attempt == 1 then
		Hub.Notify(
			string.format(
				"Dead match: wave 0, no units, base %s/%s for %ds. Leaving to lobby.",
				tostring(state.Health or "?"),
				tostring(state.MaxHealth or "?"),
				Hub.DeadMatchTimeout()
			)
		)
	end
	Hub.SetStatus("Match", "Dead match detected; leaving to lobby (attempt " .. attempt .. ")")
	Hub.QueueTeleport()
	-- OnLeave сюда не годится: он не выводит в лобби, а перекидывает в новый
	-- сервер того же плейса (проверено — JobId сменился, PlaceId тот же).
	-- Нужен прямой Teleport в лобби, как в SoloGuard.
	local ok = pcall(function()
		game:GetService("TeleportService"):Teleport(Hub.LobbyId, LocalPlayer)
	end)
	if not ok then
		Hub.SetStatus("Match", "Dead match: teleport failed; retrying in 15s")
	end
end
function Hub.DeadMatchStep(now)
	if Settings.DeadMatchGuard ~= true then
		Hub.DeadMatch = nil
		return
	end
	if game.PlaceId ~= Hub.MatchId or Hub.FinalSeen or Hub.SoloReturning then
		Hub.DeadMatch = nil
		return
	end
	local state = Hub.DeadMatchState()
	if not state then
		Hub.DeadMatch = nil
		return
	end
	local low = state.Text:lower()
	-- голосование за сложность и перерыв до первой волны — это ещё не баг
	if low:find("voting", 1, true) or low:find("intermission", 1, true) then
		Hub.DeadMatch = nil
		return
	end
	if not state.Stuck then
		Hub.DeadMatch = nil
		return
	end
	local tracked = Hub.DeadMatch
	if not tracked then
		tracked = { Since = now }
		Hub.DeadMatch = tracked
	end
	tracked.Health, tracked.MaxHealth, tracked.Mobs = state.Health, state.MaxHealth, state.Mobs
	local waited = now - tracked.Since
	if waited < Hub.DeadMatchTimeout() then
		Hub.SetStatus(
			"Match",
			string.format(
				"Wave 0 / 0 units / base %s: dead-match check %ds/%ds",
				tostring(state.Health or "?"),
				math.floor(waited),
				Hub.DeadMatchTimeout()
			)
		)
		return
	end
	if now < (Hub.Next.DeadMatch or 0) then
		return
	end
	Hub.LeaveDeadMatch(now, tracked)
end

function Hub.ResultRewards()
	local _0x734b27 = { Exp = 0, Crates = 0 }
	local _I1I111llII = Hub.GUI("FinalUI/Content/Stats")
	if not _I1I111llII or not Hub.Visible(_I1I111llII) then
		return _0x734b27
	end
	local function _II1I11IlI1(_0xce20198)
		if not _0xce20198 or not Hub.Visible(_0xce20198) then
			return nil
		end
		local _eyikxg_ = tostring(_0xce20198.Text or ""):gsub(",", ""):gsub("%s", "")
		return tonumber(_eyikxg_:match("%d+%.?%d*"))
	end
	for lIl11llI1I1Il, _ezzubzz_ in ipairs(_I1I111llII:GetChildren()) do
		if Hub.Visible(_ezzubzz_) then
			local _0xe13f4d = _ezzubzz_:FindFirstChild("Holder")
			local Ill1I1IIl = _II1I11IlI1(Hub.Path(_0xe13f4d or _ezzubzz_, "Template/CoinAmount"))
			if _ezzubzz_.Name:match("^FrameMoney") or _ezzubzz_.Name:match("^FrameCoins") then
				if Ill1I1IIl ~= nil then
					_0x734b27.Coins = (_0x734b27.Coins or 0) + Ill1I1IIl
				end
			elseif _ezzubzz_.Name:match("^FrameCandy") then
				if Ill1I1IIl ~= nil then
					_0x734b27.Candy = (_0x734b27.Candy or 0) + Ill1I1IIl
				end
			end
			local _vtrckb__m_ll = Hub.Path(_0xe13f4d or _ezzubzz_, "MainShadow")
			for _0x78c4af4f, _mwphbmhhiis in ipairs(_vtrckb__m_ll and _vtrckb__m_ll:GetChildren() or {}) do
				if Hub.Visible(_mwphbmhhiis) then
					local __knrlra = _II1I11IlI1(_mwphbmhhiis:FindFirstChild("CoinAmount"))
					local _0xe09775de = _mwphbmhhiis:FindFirstChild("Mode")
					local _0xe98c429 = _0xe09775de and tostring(_0xe09775de.Text):lower() or ""
					if __knrlra and _mwphbmhhiis.Name:lower():find("crate", 1, true) then
						_0x734b27.Crates = _0x734b27.Crates + __knrlra
					elseif __knrlra and _0xe98c429:find("(exp)", 1, true) then
						_0x734b27.Exp = _0x734b27.Exp + __knrlra
					end
				end
			end
		end
	end
	return _0x734b27
end
function Hub.ResultCoins()
	return Hub.ResultRewards().Coins
end
function Hub.MatchReport()
	local function _0x01a40b88(_0xd9c3e84, _0x65a30259)
		local llII111IlII111 = Hub.GUI("FinalUI/Content/" .. _0xd9c3e84)
		return llII111IlII111 and llII111IlII111.Text ~= "" and llII111IlII111.Text or _0x65a30259
	end
	local _0x3b9a4b = _0x01a40b88("Content", "Match ended")
	local _1I1lIIIII1 = _0x3b9a4b:lower():find("won", 1, true) and "Victory"
		or _0x3b9a4b:lower():find("lost", 1, true) and "Defeat"
		or _0x3b9a4b
	local _gxbwokzwwyh = ""
	if Hub.ReportStartedAt then
		local _1I1l111II11 = math.floor(math.max(0, (Hub.ReportEndedAt or os.clock()) - Hub.ReportStartedAt) + 0.5)
		_gxbwokzwwyh = string.format("%02d:%02d", math.floor(_1I1l111II11 / 60), _1I1l111II11 % 60)
	end
	local I1ll1llI = Hub.Path(Workspace, "Game/Base")
	local _gaalywtimfrgd = I1ll1llI and (I1ll1llI:GetAttribute("Health") or I1ll1llI:GetAttribute("HP"))
	local _0x26ee401 = Hub.ResultRewards()
	return {
		Title = "Camera TD Match Report",
		Description = string.format(
			"**Stage:** %s\n**Mode:** %s\n**Result:** %s",
			_0x01a40b88("Map", Settings.Map):gsub("^Map:%s*", ""),
			_0x01a40b88("Mode", Settings.Difficulty):gsub("^Mode:%s*", ""),
			_1I1lIIIII1
		),
		Color = _1I1lIIIII1 == "Victory" and 65280 or _1I1lIIIII1 == "Defeat" and 16711680 or 16776960,
		Fields = {
			{
				name = "Player Info",
				value = string.format(
					"👤 Name: ||%s||\n❤️ Base HP: %s",
					LocalPlayer.Name,
					tostring(_gaalywtimfrgd or "Unavailable")
				),
				inline = false,
			},
			{
				name = "Clear Time",
				value = "⏱️ " .. (_gxbwokzwwyh ~= "" and _gxbwokzwwyh or "Unavailable"),
				inline = true,
			},
			{
				name = "Match Rewards",
				value = string.format(
					"💵 Coins: %s\n⭐ EXP: %s\n📦 Crates: %s\n🍬 Candy: %s",
					tostring(_0x26ee401.Coins or "Unavailable"),
					tostring(_0x26ee401.Exp),
					tostring(_0x26ee401.Crates),
					tostring(_0x26ee401.Candy or "Unavailable")
				),
				inline = false,
			},
			Hub.AccountTotalsField(),
		},
	}
end
Hub.ReportRuntime = {}
function Hub.WebhookStep(_0x1e95, _ppxwxspyztym)
	local _I11lll11IlIl = Hub.ReportRuntime
	if not _0x1e95 and _ppxwxspyztym and Hub.Wave() > 0 and not Hub.ReportStartedAt then
		Hub.ReportStartedAt = os.clock()
	end
	if not _0x1e95 then
		return true
	end
	if not _I11lll11IlIl.Final then
		_I11lll11IlIl.Final = true
		_I11lll11IlIl.At = os.clock()
		Hub.ReportEndedAt = os.clock()
	end
	if not Settings.WebhookEnabled or not Settings.WebhookMatchEnd then
		return true
	end
	local _0x7d512ea = tostring(game.JobId)
		.. "/"
		.. LocalPlayer.UserId
		.. "/"
		.. tostring(Hub.CurrentMap())
		.. "/"
		.. tostring(
			Hub.RoundId
				or (Environment.__CameraTDRoundCounters or {})[tostring(game.PlaceId) .. "/" .. tostring(game.JobId)]
				or 0
		)
		.. "/"
		.. Settings.WebhookURL
	Environment.__CameraTDMatchReports = Environment.__CameraTDMatchReports or {}
	if Environment.__CameraTDMatchReports[_0x7d512ea] and not _I11lll11IlIl.Pending then
		return true
	end
	if not _I11lll11IlIl.Requested then
		if os.clock() - _I11lll11IlIl.At < 0.75 then
			return false
		end
		local _cypyzplovrwbw = Hub.ResultRewards()
		local _0x3160854 = table.concat(
			{
				tostring(_cypyzplovrwbw.Coins),
				tostring(_cypyzplovrwbw.Candy),
				tostring(_cypyzplovrwbw.Exp),
				tostring(_cypyzplovrwbw.Crates),
			},
			"/"
		)
		if _0x3160854 ~= _I11lll11IlIl.RewardSignature then
			_I11lll11IlIl.RewardSignature, _I11lll11IlIl.RewardChangedAt = _0x3160854, os.clock()
		end
		if os.clock() - _I11lll11IlIl.At < 3 then
			if _cypyzplovrwbw.Coins == nil or os.clock() - _I11lll11IlIl.RewardChangedAt < 0.35 then
				return false
			end
		end
		local _II1IllIl = Hub.MatchReport()
		_I11lll11IlIl.Requested = true
		_I11lll11IlIl.Pending = true
		_I11lll11IlIl.SendAt = os.clock()
		Environment.__CameraTDMatchReports[_0x7d512ea] = true
		task.spawn(function()
			local _IIlI1IIlI1I1, _llI11lIIIIl = Hub.SendWebhook(
				_II1IllIl.Title,
				_II1IllIl.Description,
				_II1IllIl.Color,
				_II1IllIl.Fields,
				nil
			)
			_I11lll11IlIl.Pending = false
			_I11lll11IlIl.Sent = _IIlI1IIlI1I1
			Hub.WebhookStatus(_IIlI1IIlI1I1, _llI11lIIIIl)
		end)
	end
	return not _I11lll11IlIl.Pending or os.clock() - _I11lll11IlIl.SendAt >= 8
end
Hub.Close = { Enabled = false, Hitboxes = {}, SendSerial = 0, ClickSerial = 0, LastClickAt = -10 }
function Hub.CloseRefresh()
	local _pmsetjcoihf = Hub.Close
	_pmsetjcoihf.TowerRoot, _pmsetjcoihf.PathRoot =
		Hub.Path(Workspace, "Game/Towers"), Hub.Path(Workspace, "Game/Paths")
	local I1ll1ll11 = Hub.Path(Workspace, "Game/PlacingTowers")
	_pmsetjcoihf.Preview, _pmsetjcoihf.Hitboxes = nil, {}
	if I1ll1ll11 then
		for _vcawqhhdcqz, _knq_zczaxcl in ipairs(I1ll1ll11:GetChildren()) do
			local _l1ll1I1l1 = _knq_zczaxcl:FindFirstChild("SpawningHitbox", true)
			if _l1ll1I1l1 then
				_pmsetjcoihf.Hitboxes[_l1ll1I1l1] = true
				_pmsetjcoihf.Preview = _knq_zczaxcl
			end
		end
	end
end
function Hub.CloseFilter(_0x638d)
	local _0xd896c, _cbgzhxg = Hub.Close, {}
	for _1llI1l1ll1l, _ghhaxddzvjkpo in ipairs(_0x638d) do
		if
			not (
				typeof(_ghhaxddzvjkpo) == "Instance"
				and (
					_0xd896c.TowerRoot and _ghhaxddzvjkpo:IsDescendantOf(_0xd896c.TowerRoot)
					or _0xd896c.PathRoot and _ghhaxddzvjkpo:IsDescendantOf(_0xd896c.PathRoot)
				)
			)
		then
			table.insert(_cbgzhxg, _ghhaxddzvjkpo)
		end
	end
	return _cbgzhxg
end
function Hub.CloseClick()
	local IllI1llllll111 = Hub.Close
	if
		not Hub.Running
		or Hub.Playing
		or not IllI1llllll111.Enabled
		or game.PlaceId ~= Hub.MatchId
		or Hub.SoloReturning
		or Hub.Final()
		or os.clock() - IllI1llllll111.LastClickAt < 0.5
	then
		return
	end
	Hub.CloseRefresh()
	local _uwmgvucgv = IllI1llllll111.Preview
	if not _uwmgvucgv or not _uwmgvucgv:IsA("Model") then
		return
	end
	IllI1llllll111.LastClickAt = os.clock()
	IllI1llllll111.ClickSerial = IllI1llllll111.ClickSerial + 1
	local ll1lII1l111I, _1111lIl1I = IllI1llllll111.ClickSerial, IllI1llllll111.SendSerial
	local lIl1lI11l1, _11I1lllII1II = _uwmgvucgv:GetPivot(), _uwmgvucgv.Name
	local _ieyeblahblqfb = Hub.Units and Hub.Units[_11I1lllII1II]
	if _ieyeblahblqfb and type(_ieyeblahblqfb.Name) == "string" then
		_11I1lllII1II = _ieyeblahblqfb.Name
	end
	local _pbp_xobjc = IllI1llllll111.LastSend
	if
		_pbp_xobjc
		and os.clock() - _pbp_xobjc.At < 0.1
		and _pbp_xobjc.Name == _11I1lllII1II
		and typeof(_pbp_xobjc.Pos) == "Vector3"
		and (_pbp_xobjc.Pos - lIl1lI11l1.Position).Magnitude < 0.1
	then
		return
	end
	task.delay(0.15, function()
		if
			not Hub.Running
			or Hub.Playing
			or not IllI1llllll111.Enabled
			or game.PlaceId ~= Hub.MatchId
			or Hub.SoloReturning
			or Hub.Final()
			or IllI1llllll111.ClickSerial ~= ll1lII1l111I
			or IllI1llllll111.SendSerial ~= _1111lIl1I
		then
			return
		end
		Hub.CloseRefresh()
		if IllI1llllll111.Preview ~= _uwmgvucgv then
			return
		end
		local _0x8f16
		for Ill1l1I111l, _ybcyfnoy_vf in ipairs(Hub.Equipped()) do
			if _ybcyfnoy_vf.Name == _11I1lllII1II then
				_0x8f16 = _ybcyfnoy_vf
				break
			end
		end
		if not _0x8f16 then
			Hub.Notify("Cannot resolve equipped unit: " .. _11I1lllII1II)
			return
		end
		IllI1llllll111.FallbackThread = coroutine.running()
		Hub.Fire(
			"TowerAdd",
			{ Name = _11I1lllII1II, UnitId = _0x8f16.Id, Pos = lIl1lI11l1.Position, CFrame = lIl1lI11l1 }
		)
		IllI1llllll111.FallbackThread = nil
	end)
end
function Hub.SetClosePlacement(_1II1IlI1ll)
	local _tl_jzbcw = Hub.Close
	_tl_jzbcw.Enabled = false
	_tl_jzbcw.ClickSerial = _tl_jzbcw.ClickSerial + 1
	if not _1II1IlI1ll or game.PlaceId ~= Hub.MatchId then
		return
	end
	if
		type(hookmetamethod) ~= "function"
		or type(getnamecallmethod) ~= "function"
		or type(getcallingscript) ~= "function"
	then
		Hub.Notify("Close + Path requires executor hook and caller support")
		return
	end
	if Environment.CameraTDCloseTest and Environment.CameraTDCloseTest.Stop then
		pcall(Environment.CameraTDCloseTest.Stop)
	end
	Hub.Hydrate()
	Hub.CloseRefresh()
	_tl_jzbcw.Add, _tl_jzbcw.UI = Hub.Remote("TowerAdd"), Hub.Path(TweenService, "ModuleLoader/Client/UI")
	if not _tl_jzbcw.Add or not _tl_jzbcw.UI then
		Hub.Notify("Close + Path: game placement UI unavailable")
		return
	end
	Hub.InstallRecorderHook()
	local llI1lllIl1llI = Environment.__CameraTDHubPlacementRouter
	if llI1lllIl1llI and llI1lllIl1llI.Version ~= 3 then
		llI1lllIl1llI.Hub = nil
		llI1lllIl1llI = nil
	end
	if not llI1lllIl1llI then
		llI1lllIl1llI = { Version = 3 }
		Environment.__CameraTDHubPlacementRouter = llI1lllIl1llI
		local IlIl11IIIl111
		local _0x63b2188 = function(self, ...)
			local _0xe56f = llI1lllIl1llI.Hub
			if not _0xe56f or not _0xe56f.Running or not _0xe56f.Close.Enabled then
				return IlIl11IIIl111(self, ...)
			end
			local _0xae26 = _0xe56f.Close
			if self ~= _0xae26.Add and self ~= Workspace then
				return IlIl11IIIl111(self, ...)
			end
			local _tgmesmwe_myv
			do
				local _0xb24d = getnamecallmethod()
				if self == _0xae26.Add and _0xb24d == "FireServer" then
					local lIlllIllI1l1I = ...
					if type(lIlllIllI1l1I) == "table" then
						local _vdrgkpx = _0xae26.FallbackSend
						if
							_0xae26.FallbackThread ~= coroutine.running()
							and _vdrgkpx
							and _vdrgkpx.Click == _0xae26.ClickSerial
							and os.clock() - _vdrgkpx.At < 0.5
							and lIlllIllI1l1I.Name == _vdrgkpx.Name
							and lIlllIllI1l1I.UnitId == _vdrgkpx.UnitId
							and typeof(lIlllIllI1l1I.Pos) == "Vector3"
							and typeof(_vdrgkpx.Pos) == "Vector3"
							and (lIlllIllI1l1I.Pos - _vdrgkpx.Pos).Magnitude < 0.1
						then
							_0xae26.SuppressedEchoes = (_0xae26.SuppressedEchoes or 0) + 1
							return
						end
						_0xae26.LastSend = {
							At = os.clock(),
							Name = lIlllIllI1l1I.Name,
							UnitId = lIlllIllI1l1I.UnitId,
							Pos = lIlllIllI1l1I.Pos,
						}
						if _0xae26.FallbackThread == coroutine.running() then
							_0xae26.FallbackSend = {
								At = os.clock(),
								Click = _0xae26.ClickSerial,
								Name = lIlllIllI1l1I.Name,
								UnitId = lIlllIllI1l1I.UnitId,
								Pos = lIlllIllI1l1I.Pos,
							}
						end
					end
					_0xae26.SendSerial = _0xae26.SendSerial + 1
				elseif self == Workspace and _0xb24d == "GetPartsInPart" and _0xae26.Hitboxes[...] then
					_tgmesmwe_myv = getcallingscript() == _0xae26.UI
						and not (type(checkcaller) == "function" and checkcaller())
				end
			end
			if not _tgmesmwe_myv then
				return IlIl11IIIl111(self, ...)
			end
			local _0x06baae = table.pack(IlIl11IIIl111(self, ...))
			if _tgmesmwe_myv and type(_0x06baae[1]) == "table" then
				_0x06baae[1] = _0xe56f.CloseFilter(_0x06baae[1])
			end
			return table.unpack(_0x06baae, 1, _0x06baae.n)
		end
		local llllll1I111lI, _wks_dv_hectg_ = pcall(
			hookmetamethod,
			game,
			"__namecall",
			type(newcclosure) == "function" and newcclosure(_0x63b2188) or _0x63b2188
		)
		if not llllll1I111lI then
			Environment.__CameraTDHubPlacementRouter = nil
			Hub.Notify("Close + Path hook unavailable")
			return
		end
		IlIl11IIIl111 = _wks_dv_hectg_
	end
	llI1lllIl1llI.Hub = Hub
	if not _tl_jzbcw.InputBound then
		_tl_jzbcw.InputBound = true
		Hub.Connect(game:GetService("UserInputService").InputBegan, function(Il1IlI1IIlIlll, _0x6d8e)
			if not _0x6d8e and Il1IlI1IIlIlll.UserInputType == Enum.UserInputType.MouseButton1 then
				Hub.CloseClick()
			end
		end)
	end
	_tl_jzbcw.Enabled = true
end
-- ==== Расстановка: снятие клиентских запретов ====
-- Все проверки места живут в общем модуле TowerPlacement: клиент зовёт его из
-- GameUI.GetPlacementStatus, сервер — из своего обработчика TowerAdd. Подмена
-- функций в этом модуле снимает клиентские запреты целиком (наложение, путь,
-- край площадки, лимиты), но последнее слово всё равно за сервером: он строит
-- футпринты башен сам и режет наложение и расстановку вне TowerArea.
Hub.Placement = { Active = false, Original = nil, LimitBackup = {}, MaxOriginal = nil }

function Hub.TowerPlacement()
	local _0xmod = Hub.Path(TweenService, "ModuleLoader/Shared/TowerPlacement")
	if not _0xmod or not _0xmod:IsA("ModuleScript") then
		return nil
	end
	local _0xok, _0xtp = pcall(require, _0xmod)
	if not _0xok or type(_0xtp) ~= "table" then
		return nil
	end
	-- Настоящий лимит запоминаем один раз: иначе после "Ignore Tower Limits"
	-- некуда возвращаться, и 999 остаётся навсегда.
	if Hub.Placement.MaxOriginal == nil then
		Hub.Placement.MaxOriginal = tonumber(_0xtp.MaxTowers)
	end
	return _0xtp
end

-- Оригиналы нужны и после подмены: по ним считается законное место для плотной
-- упаковки, иначе мы бы стреляли вслепую и жгли запросы в отказ.
function Hub.PlacementRules()
	local _0xtp = Hub.TowerPlacement()
	if not _0xtp then
		return nil
	end
	local _0xorig = Hub.Placement.Original
	return {
		Module = _0xtp,
		OnMap = _0xorig and _0xorig.OnMap or _0xtp.CanPlaceOnMap,
		At = _0xorig and _0xorig.At or _0xtp.CanPlaceAt,
		Indicator = _0xtp.GetIndicator,
	}
end

function Hub.SetPlacementUnlock(_0xon)
	local _0xtp = Hub.TowerPlacement()
	if not _0xtp then
		Hub.Notify("Placement module unavailable")
		return false
	end
	if _0xon then
		if not Hub.Placement.Original then
			Hub.Placement.Original = {
				OnMap = _0xtp.CanPlaceOnMap,
				At = _0xtp.CanPlaceAt,
				Max = _0xtp.MaxTowers,
			}
		end
		_0xtp.CanPlaceOnMap = function()
			return true
		end
		_0xtp.CanPlaceAt = function()
			return true
		end
		_0xtp.MaxTowers = 999
		Hub.Placement.Active = true
	else
		local _0xorig = Hub.Placement.Original
		if _0xorig then
			_0xtp.CanPlaceOnMap = _0xorig.OnMap
			_0xtp.CanPlaceAt = _0xorig.At
		end
		Hub.Placement.Original = nil
		Hub.Placement.Active = false
		_0xtp.MaxTowers = Hub.Placement.MaxOriginal or _0xtp.MaxTowers
	end
	return true
end

-- Лимиты живут не в TowerPlacement, а в Config.Towers[...].PlacementLimit плюс
-- общий MaxTowers. Оба поля читает клиентский GetPlacementStatus, поэтому
-- правим их в загруженном модуле конфига и возвращаем как было при выключении.
function Hub.SetPlacementLimits(_0xon)
	local _0xtp = Hub.TowerPlacement()
	if not _0xtp then
		return false
	end
	if type(Hub.Config) ~= "table" then
		local _0xcm = Hub.Path(TweenService, "ModuleLoader/Configs/Config")
		if _0xcm and _0xcm:IsA("ModuleScript") then
			local _0xok, _0xc = pcall(require, _0xcm)
			if _0xok then
				Hub.Config = _0xc
			end
		end
	end
	if type(Hub.Config) ~= "table" or type(Hub.Config.Towers) ~= "table" then
		return false
	end
	local _0xbackup = Hub.Placement.LimitBackup
	if _0xon then
		_0xtp.MaxTowers = 999
		for _0xname, _0xcfg in pairs(Hub.Config.Towers) do
			if type(_0xcfg) == "table" then
				if _0xbackup[_0xname] == nil then
					_0xbackup[_0xname] = _0xcfg.PlacementLimit or false
				end
				_0xcfg.PlacementLimit = 999
			end
		end
	else
		for _0xname, _0xwas in pairs(_0xbackup) do
			local _0xcfg = Hub.Config.Towers[_0xname]
			if type(_0xcfg) == "table" then
				_0xcfg.PlacementLimit = _0xwas or nil
			end
		end
		Hub.Placement.LimitBackup = {}
		if not Hub.Placement.Active then
			_0xtp.MaxTowers = Hub.Placement.MaxOriginal or _0xtp.MaxTowers
		end
	end
	return true
end

-- Точка под курсором на полу карты. Игровые башни и враги из луча выкинуты,
-- иначе курсор цепляется за них вместо земли.
function Hub.MouseGround()
	local _0xcam = workspace.CurrentCamera
	if not _0xcam then
		return nil
	end
	local _0xloc = game:GetService("UserInputService"):GetMouseLocation()
	local _0xray = _0xcam:ViewportPointToRay(_0xloc.X, _0xloc.Y)
	local _0xparams = RaycastParams.new()
	_0xparams.FilterType = Enum.RaycastFilterType.Exclude
	local _0xskip = { LocalPlayer.Character }
	local _0xgame = Hub.Path(Workspace, "Game")
	if _0xgame then
		for _, _0xname in ipairs({ "Towers", "Enemies", "Units", "PlacingTowers", "RangeCircles", "ItemsToFind" }) do
			local _0xchild = _0xgame:FindFirstChild(_0xname)
			if _0xchild then
				table.insert(_0xskip, _0xchild)
			end
		end
	end
	_0xparams.FilterDescendantsInstances = _0xskip
	local _0xhit = Workspace:Raycast(_0xray.Origin, _0xray.Direction * 4000, _0xparams)
	if not _0xhit then
		return nil
	end
	return _0xhit.Position
end

-- Высота, на которой игра держит CFrame башни. Берём у уже стоящей своей башни:
-- это заведомо рабочее значение для текущей карты, без догадок про GroundOffset.
function Hub.PlacementY(_0xcfg)
	local _0xown = Hub.Owned()
	if _0xown[1] then
		local _0xmodel = Hub.Path(Workspace, "Game/Towers/" .. tostring(_0xown[1].Id))
		if _0xmodel and _0xmodel:IsA("Model") then
			return _0xmodel:GetPivot().Position.Y
		end
		local _0xpos = Hub.Position(_0xown[1])
		if _0xpos then
			return _0xpos.Y
		end
	end
	local _0xta = Hub.Path(Workspace, "Game/TowerArea")
	local _0xpart = _0xta and _0xta:FindFirstChildOfClass("BasePart")
	local _0xtp = Hub.TowerPlacement()
	if _0xpart then
		local _0xg = _0xtp and _0xcfg and _0xtp.GetGroundOffset(_0xcfg) or 0
		return _0xpart.Position.Y + _0xpart.Size.Y / 2 + _0xg
	end
	return nil
end

function Hub.PlaceUnitAt(_0xunit, _0xpos)
	if type(_0xunit) ~= "table" or typeof(_0xpos) ~= "Vector3" then
		return false, "no unit or position"
	end
	local _0xgame = Hub.Path(Workspace, "Game")
	local _0xbefore = _0xgame and #_0xgame.Towers:GetChildren() or 0
	local _0xok, _0xerr = Hub.Fire(
		"TowerAdd",
		{ Name = _0xunit.Name, UnitId = _0xunit.Id, Pos = _0xpos, CFrame = CFrame.new(_0xpos) }
	)
	if not _0xok then
		return false, _0xerr
	end
	for _0x = 1, 12 do
		task.wait(0.1)
		if _0xgame and #_0xgame.Towers:GetChildren() > _0xbefore then
			return true
		end
	end
	return false, "server rejected the spot"
end

function Hub.PlacementUnitNames()
	local _0xout = {}
	for _, _0xu in ipairs(Hub.Equipped()) do
		_0xout[#_0xout + 1] = tostring(_0xu.Name)
	end
	if #_0xout == 0 then
		_0xout[1] = "No troop equipped"
	end
	return _0xout
end

function Hub.PlacementUnit()
	local _0xeq = Hub.Equipped()
	if #_0xeq == 0 then
		return nil
	end
	for _, _0xu in ipairs(_0xeq) do
		if _0xu.Name == Settings.PlacementUnit then
			return _0xu
		end
	end
	return _0xeq[1]
end

-- Одна башня под курсором, без клиентских проверок вообще.
function Hub.PlaceAtCursor()
	local _0xunit = Hub.PlacementUnit()
	if not _0xunit then
		Hub.Notify("No equipped troop to place")
		return
	end
	local _0xhit = Hub.MouseGround()
	if not _0xhit then
		Hub.Notify("Cursor is not over the map")
		return
	end
	local _0xy = Hub.PlacementY(Hub.ConfigUnit(_0xunit.Name)) or _0xhit.Y
	local _0xpos = Vector3.new(_0xhit.X, _0xy, _0xhit.Z)
	local _0xok, _0xerr = Hub.PlaceUnitAt(_0xunit, _0xpos)
	Hub.SetStatus(
		"Placement",
		(_0xok and "Placed " or "Refused ")
			.. _0xunit.Name
			.. " at "
			.. string.format("%.1f/%.1f", _0xpos.X, _0xpos.Z)
			.. (_0xok and "" or " (" .. tostring(_0xerr) .. ")")
	)
end

-- Плотная упаковка: шаг решётки равен футпринту юнита плюс зазор. Сервер режет
-- строгое наложение, поэтому это и есть предел "друг в друга": башни встают
-- вплотную, но не пересекаясь.
function Hub.DensePack()
	local _0xunit = Hub.PlacementUnit()
	if not _0xunit then
		Hub.Notify("No equipped troop to place")
		return
	end
	local _0xrules = Hub.PlacementRules()
	local _0xcfg = Hub.ConfigUnit(_0xunit.Name)
	local _0xgame = Hub.Path(Workspace, "Game")
	if not _0xrules or type(_0xcfg) ~= "table" or not _0xgame then
		Hub.Notify("Placement module unavailable")
		return
	end
	if type(Hub.Config) ~= "table" or type(Hub.Config.Towers) ~= "table" then
		Hub.Notify("Tower config unavailable")
		return
	end
	local _0xhit = Hub.MouseGround()
	if not _0xhit then
		Hub.Notify("Cursor is not over the map")
		return
	end
	local _0xy = Hub.PlacementY(_0xcfg) or _0xhit.Y
	local _0xcenter = Vector3.new(_0xhit.X, _0xy, _0xhit.Z)

	local _0x_, _0xsize = _0xrules.Indicator(_0xcfg, CFrame.new())
	local _0xsx, _0xsz = _0xsize.X + 0.06, _0xsize.Z + 0.06
	local _0xcost = Hub.UnitCost(_0xunit.Name, _0xunit) or 0
	local _0xwant = math.max(1, tonumber(Settings.PackCount) or 10)
	local _0xplaced, _0xrefused = 0, 0

	for _0xring = 0, 8 do
		for _0xix = -_0xring, _0xring do
			for _0xiz = -_0xring, _0xring do
				if math.max(math.abs(_0xix), math.abs(_0xiz)) == _0xring then
					if _0xplaced >= _0xwant then
						Hub.SetStatus("Placement", string.format("Packed %d, refused %d", _0xplaced, _0xrefused))
						return
					end
					if _0xcost > 0 and Hub.MacroCash() < _0xcost then
						Hub.SetStatus(
							"Placement",
							string.format("Packed %d, refused %d (out of money)", _0xplaced, _0xrefused)
						)
						return
					end
					local _0xpos = _0xcenter + Vector3.new(_0xix * _0xsx, 0, _0xiz * _0xsz)
					local _0xcf = CFrame.new(_0xpos)
					local _0xlegal = _0xrules.OnMap(_0xgame, _0xcfg, _0xcf)
						and (
							_0xrules.At(Hub.Config.Towers, Hub.Towers, _0xunit.Name, _0xcf, nil)
							or Settings.AllowOverlap == true
						)
					if _0xlegal then
						if Hub.PlaceUnitAt(_0xunit, _0xpos) then
							_0xplaced = _0xplaced + 1
						else
							_0xrefused = _0xrefused + 1
						end
					else
						_0xrefused = _0xrefused + 1
					end
				end
			end
		end
	end
	Hub.SetStatus("Placement", string.format("Packed %d, refused %d (area full)", _0xplaced, _0xrefused))
end

Hub.HiddenNameOriginal = setmetatable({}, { __mode = "k" })
Hub.NameConnections = {}
function Hub.RestoreHiddenName()
	for _rvwdwfhi, _axskiup in pairs(Hub.HiddenNameOriginal) do
		pcall(function()
			for _dcicwrdhl, _cyhifbidpssz in pairs(_axskiup) do
				_rvwdwfhi[_dcicwrdhl] = _cyhifbidpssz
			end
		end)
	end
	Hub.HiddenNameOriginal = setmetatable({}, { __mode = "k" })
end
function Hub.HideOwnNameObject(_0x4fe08dc0)
	if not Hub.Running or not Settings.HideName then
		return
	end
	if _0x4fe08dc0:IsA("Humanoid") then
		if not Hub.HiddenNameOriginal[_0x4fe08dc0] then
			Hub.HiddenNameOriginal[_0x4fe08dc0] =
				{ DisplayName = _0x4fe08dc0.DisplayName, NameDisplayDistance = _0x4fe08dc0.NameDisplayDistance }
		end
		_0x4fe08dc0.NameDisplayDistance = 0
		_0x4fe08dc0.DisplayName = ""
	elseif
		(_0x4fe08dc0:IsA("TextLabel") or _0x4fe08dc0:IsA("TextButton"))
		and _0x4fe08dc0:FindFirstAncestorWhichIsA("BillboardGui")
	then
		local _0xf947e1 = _0x4fe08dc0.Text
		if
			_0xf947e1:find(LocalPlayer.Name, 1, true)
			or LocalPlayer.DisplayName ~= "" and _0xf947e1:find(LocalPlayer.DisplayName, 1, true)
		then
			if not Hub.HiddenNameOriginal[_0x4fe08dc0] then
				Hub.HiddenNameOriginal[_0x4fe08dc0] = {
					Visible = _0x4fe08dc0.Visible,
					TextTransparency = _0x4fe08dc0.TextTransparency,
					TextStrokeTransparency = _0x4fe08dc0.TextStrokeTransparency,
				}
			end
			_0x4fe08dc0.Visible = false
			_0x4fe08dc0.TextTransparency, _0x4fe08dc0.TextStrokeTransparency = 1, 1
		end
	end
end
function Hub.IsOwnNameText(l1l1IIllIIIll)
	local lI11ll111lI11 = tostring(l1l1IIllIIIll or ""):match("^%s*(.-)%s*$")
	return lI11ll111lI11 == LocalPlayer.Name
		or type(LocalPlayer.DisplayName) == "string" and LocalPlayer.DisplayName ~= "" and lI11ll111lI11 == LocalPlayer.DisplayName
		or lI11ll111lI11 == "@" .. LocalPlayer.Name
end
function Hub.WatchOwnNameLabel(_0xd90a17a)
	if not (_0xd90a17a:IsA("TextLabel") or _0xd90a17a:IsA("TextButton")) or Hub.NameWatched[_0xd90a17a] then
		return
	end
	local _0xe3e6c = _0xd90a17a.Name:lower()
	if
		_0xe3e6c ~= "ownername"
		and not _0xe3e6c:find("playername", 1, true)
		and not _0xe3e6c:find("displayname", 1, true)
		and not Hub.IsOwnNameText(_0xd90a17a.Text)
	then
		return
	end
	Hub.NameWatched[_0xd90a17a] = true
	local function _0xc0c63a2c()
		if not Hub.Running or not Settings.HideName then
			return
		end
		local lIlllll1Il = Hub.HiddenNameOriginal[_0xd90a17a]
		if Hub.IsOwnNameText(_0xd90a17a.Text) then
			if not lIlllll1Il then
				lIlllll1Il = {
					Visible = _0xd90a17a.Visible,
					TextTransparency = _0xd90a17a.TextTransparency,
					TextStrokeTransparency = _0xd90a17a.TextStrokeTransparency,
				}
				Hub.HiddenNameOriginal[_0xd90a17a] = lIlllll1Il
			end
			_0xd90a17a.Visible = false
			_0xd90a17a.TextTransparency, _0xd90a17a.TextStrokeTransparency = 1, 1
		elseif lIlllll1Il then
			_0xd90a17a.Visible = lIlllll1Il.Visible
			_0xd90a17a.TextTransparency, _0xd90a17a.TextStrokeTransparency =
				lIlllll1Il.TextTransparency, lIlllll1Il.TextStrokeTransparency
			Hub.HiddenNameOriginal[_0xd90a17a] = nil
		end
	end
	table.insert(Hub.NameConnections, _0xd90a17a:GetPropertyChangedSignal("Text"):Connect(_0xc0c63a2c))
	_0xc0c63a2c()
end
function Hub.BindHiddenNameCharacter(_0x44663)
	for _xzhtaqmbtfg, _0xc6d456e in ipairs(Hub.NameConnections) do
		_0xc6d456e:Disconnect()
	end
	Hub.NameConnections = {}
	Hub.NameWatched = setmetatable({}, { __mode = "k" })
	Hub.RestoreHiddenName()
	if not Settings.HideName then
		return
	end
	if _0x44663 then
		for _0xd45f02a, _0x8a77 in ipairs(_0x44663:GetDescendants()) do
			Hub.HideOwnNameObject(_0x8a77)
		end
		table.insert(
			Hub.NameConnections,
			_0x44663.DescendantAdded:Connect(function(_0xc6fe6ba)
				if Hub.Running and Settings.HideName and LocalPlayer.Character == _0x44663 then
					Hub.HideOwnNameObject(_0xc6fe6ba)
				end
			end)
		)
	end
	local function _npwhshnwj(__get_oyeaaina)
		if not __get_oyeaaina then
			return
		end
		for _0x5d5586b, _iplsh_dfauwmo in ipairs(__get_oyeaaina:GetDescendants()) do
			Hub.WatchOwnNameLabel(_iplsh_dfauwmo)
		end
		table.insert(
			Hub.NameConnections,
			__get_oyeaaina.DescendantAdded:Connect(function(_0x9202d67)
				if Hub.Running and Settings.HideName then
					Hub.WatchOwnNameLabel(_0x9202d67)
				end
			end)
		)
	end
	_npwhshnwj(LocalPlayer:FindFirstChild("PlayerGui"))
	pcall(function()
		_npwhshnwj(game:GetService("CoreGui"))
	end)
end
function Hub.SetHideName(_rwacpur)
	Settings.HideName = _rwacpur == true
	Hub.BindHiddenNameCharacter(Settings.HideName and LocalPlayer.Character or nil)
end
function Hub.StartRejoin()
	if Hub.Rejoin then
		return
	end
	if Environment.CameraTDRejoinTest and Environment.CameraTDRejoinTest.Stop then
		pcall(Environment.CameraTDRejoinTest.Stop)
	end
	local _0x6ea63968 = { Active = true, Armed = true, Attempts = 0, Connections = {}, At = os.clock(), Sequence = 0 }
	Hub.Rejoin = _0x6ea63968
	local llII1l111lI = game:GetService("Players")
	local _0xd45d525 = llII1l111lI.LocalPlayer
	local _jvwyua_n = game:GetService("TeleportService")
	local lIl1l11I11I = game:GetService("HttpService")
	local _cokjcccf = game:GetService("CoreGui")
	local _hnjeiahikwc = 132929771812494
	local l1lIl11Illl = { 3, 10, 20 }
	function _0x6ea63968.Log(_0x2ebc46, lIII1I1I)
		_0x6ea63968.LastEvent = { Type = _0x2ebc46, Data = lIII1I1I, At = os.clock() }
	end
	function _0x6ea63968.Status(_tcvahwmo)
		_0x6ea63968.Message = _tcvahwmo
	end
	function _0x6ea63968.Connect(_0x47db9, _bbujfcgeh)
		table.insert(
			_0x6ea63968.Connections,
			_0x47db9:Connect(function(...)
				if _0x6ea63968.Active then
					_bbujfcgeh(...)
				end
			end)
		)
	end
	local function l1I1IIIII(_hslmyjywodxrh)
		while _hslmyjywodxrh do
			if _hslmyjywodxrh:IsA("GuiObject") and not _hslmyjywodxrh.Visible then
				return false
			end
			if _hslmyjywodxrh:IsA("ScreenGui") and not _hslmyjywodxrh.Enabled then
				return false
			end
			_hslmyjywodxrh = _hslmyjywodxrh.Parent
		end
		return true
	end
	function _0x6ea63968.ReadPrompt()
		local _0x2ec5 = _cokjcccf:FindFirstChild("RobloxPromptGui")
		local ll1ll11II = _0x2ec5 and _0x2ec5:FindFirstChild("promptOverlay")
		local _0xb966 = ll1ll11II and ll1ll11II:FindFirstChild("ErrorPrompt")
		_0xb966 = _0xb966 or _0x2ec5 and _0x2ec5:FindFirstChild("ErrorPrompt", true)
		_0xb966 = _0xb966 or ll1ll11II or _0x2ec5
		if not _0xb966 or not l1I1IIIII(_0xb966) then
			return nil
		end
		local _0xb76a246 = {}
		for _0xba52191a, _0xa5ec0 in ipairs(_0xb966:GetDescendants()) do
			if _0xa5ec0:IsA("TextLabel") and l1I1IIIII(_0xa5ec0) and _0xa5ec0.Text ~= "" then
				table.insert(_0xb76a246, _0xa5ec0.Text)
			end
		end
		return #_0xb76a246 > 0 and table.concat(_0xb76a246, " | ") or nil
	end
	function _0x6ea63968.ConnectionError(_0x78fdb7)
		if type(_0x78fdb7) ~= "string" then
			return false
		end
		local llI1IIIIlIllll = _0x78fdb7:lower()
		if llI1IIIIlIllll:match("error%s*code%s*:%s*%d+") then
			return true
		end
		return llI1IIIIlIllll:find("disconnect", 1, true) ~= nil
			or llI1IIIIlIllll:find("reconnect", 1, true) ~= nil
			or llI1IIIIlIllll:find("lost connection", 1, true) ~= nil
			or llI1IIIIlIllll:find("connection lost", 1, true) ~= nil
			or llI1IIIIlIllll:find("internet connection", 1, true) ~= nil
			or llI1IIIIlIllll:find("connection timed out", 1, true) ~= nil
	end
	function _0x6ea63968.Reset()
		_0x6ea63968.Prompt, _0x6ea63968.Attempts, _0x6ea63968.NextAt, _0x6ea63968.InFlight = nil, 0, nil, nil
	end
	function _0x6ea63968.Step(lIIIll1Il1Il)
		if Hub.Recovery and Hub.Recovery.Busy() then
			return
		end
		if not _0x6ea63968.Active or not _0x6ea63968.Armed then
			return
		end
		local _llIIII11IlII = os.clock()
		if _0x6ea63968.InFlight then
			if _llIIII11IlII - _0x6ea63968.InFlight < 45 then
				return
			end
			_0x6ea63968.InFlight = nil
			_0x6ea63968.Log("teleport_unconfirmed", { attempt = _0x6ea63968.Attempts })
		end
		if not lIIIll1Il1Il then
			if _0x6ea63968.Prompt then
				_0x6ea63968.Reset()
				_0x6ea63968.Log("prompt_closed", {})
			end
			_0x6ea63968.Status("Monitoring connection")
			return
		end
		if not _0x6ea63968.ConnectionError(lIIIll1Il1Il) then
			if _0x6ea63968.Prompt then
				_0x6ea63968.Reset()
			end
			_0x6ea63968.Status("Prompt detected; no reconnect required")
			return
		end
		if not _0x6ea63968.Prompt then
			_0x6ea63968.Prompt = lIIIll1Il1Il
			_0x6ea63968.Attempts = 0
			_0x6ea63968.NextAt = _llIIII11IlII + l1lIl11Illl[1]
			_0x6ea63968.Log("disconnect_detected", { prompt = lIIIll1Il1Il })
		end
		if _0x6ea63968.Attempts >= #l1lIl11Illl then
			_0x6ea63968.Status("Retry limit reached. See test log.")
			return
		end
		if _llIIII11IlII < _0x6ea63968.NextAt then
			_0x6ea63968.Status(
				"Lobby retry "
					.. _0x6ea63968.Attempts + 1
					.. "/3 in "
					.. math.ceil(_0x6ea63968.NextAt - _llIIII11IlII)
					.. "s"
			)
			return
		end
		_0x6ea63968.Attempts = _0x6ea63968.Attempts + 1
		_0x6ea63968.NextAt = _llIIII11IlII + (l1lIl11Illl[_0x6ea63968.Attempts + 1] or 30)
		_0x6ea63968.Log("rejoin_attempt", { attempt = _0x6ea63968.Attempts, placeId = _hnjeiahikwc })
		local _n_mkbsqf = Environment.CameraTDHub
		if _n_mkbsqf and _n_mkbsqf.Running and _n_mkbsqf.QueueTeleport then
			pcall(_n_mkbsqf.QueueTeleport)
		end
		local l1IIll1IlI1I, _xdfi_xa = pcall(function()
			_jvwyua_n:Teleport(_hnjeiahikwc, _0xd45d525)
		end)
		if not l1IIll1IlI1I then
			_0x6ea63968.Log("teleport_call_error", { attempt = _0x6ea63968.Attempts, error = tostring(_xdfi_xa) })
			_0x6ea63968.Status("Teleport call failed; waiting for next retry")
		else
			_0x6ea63968.Status("Lobby request sent; awaiting teleport")
		end
	end
	function _0x6ea63968.Stop()
		if not _0x6ea63968.Active then
			return
		end
		_0x6ea63968.Active, _0x6ea63968.Armed = false, false
		for _0x3d40c4eb, l111ll1Ill in ipairs(_0x6ea63968.Connections) do
			l111ll1Ill:Disconnect()
		end
		_0x6ea63968.Log("stopped", { attempts = _0x6ea63968.Attempts })
	end
	_0x6ea63968.Connect(_jvwyua_n.TeleportInitFailed, function(I1lllI1II11IIl, _lII1ll1lI1I, _nqyhpwhbojhu, _0xf020)
		if I1lllI1II11IIl ~= _0xd45d525 or _0xf020 ~= _hnjeiahikwc or _0x6ea63968.Attempts == 0 then
			return
		end
		_0x6ea63968.InFlight = nil
		_0x6ea63968.Log(
			"teleport_init_failed",
			{ result = tostring(_lII1ll1lI1I), message = tostring(_nqyhpwhbojhu), attempt = _0x6ea63968.Attempts }
		)
	end)
	_0x6ea63968.Connect(_0xd45d525.OnTeleport, function(lllIIllI)
		if _0x6ea63968.Attempts == 0 then
			return
		end
		_0x6ea63968.Log("teleport_state", { state = tostring(lllIIllI) })
		if lllIIllI == Enum.TeleportState.Started or lllIIllI == Enum.TeleportState.InProgress then
			_0x6ea63968.InFlight = _0x6ea63968.InFlight or os.clock()
			_0x6ea63968.Status("Teleporting to lobby")
		elseif lllIIllI == Enum.TeleportState.Failed then
			_0x6ea63968.InFlight = nil
		end
	end)
	task.spawn(function()
		while Hub.Running and _0x6ea63968.Active do
			local _xvjfbxcir, llIIIlIIll = pcall(_0x6ea63968.ReadPrompt)
			if _xvjfbxcir then
				local lI1l11III, _0x70c119 = pcall(_0x6ea63968.Step, llIIIlIIll)
				if not lI1l11III then
					_0x6ea63968.Log("monitor_error", { error = tostring(_0x70c119) })
				end
			else
				_0x6ea63968.Log("prompt_read_error", { error = tostring(llIIIlIIll) })
			end
			task.wait(1)
		end
	end)
end
function Hub.Destroy()
	Hub.SetGameNotificationsHidden(false)
	if Hub.BlackScreenController then
		Hub.BlackScreenController.Destroy()
	end
	if Hub.HideUserController then
		Hub.HideUserController.Destroy()
	end
	if not Hub.Running then
		return
	end
	if Hub.Recording then
		Hub.StopRecord()
	end
	Hub.CancelJoinWalk()
	Hub.JoinWalkExit = nil
	Hub.SetHideName(false)
	if Hub.Rejoin then
		Hub.Rejoin.Stop()
	end
	Hub.SetRemoveVisuals(false)
	Hub.Running = false
	if Hub.Close then
		Hub.Close.Enabled = false
		Hub.Close.ClickSerial = Hub.Close.ClickSerial + 1
	end
	Hub.Serial = Hub.Serial + 1
	Hub.Playing = false
	for _0x9c2ca6, _uowuygkspprmc in ipairs(Hub.Connections) do
		_uowuygkspprmc:Disconnect()
	end
	if Hub.Auto then
		for _0xf1c4685, Il1Il111lI1l in ipairs(Hub.Auto.MapConnections or {}) do
			Il1Il111lI1l:Disconnect()
		end
	end
	Hub.FPS(false)
	Hub.ClearAutoVisual()
	local _1I1l1IIll = Environment.__CameraTDRecorderRouter
	if _1I1l1IIll and _1I1l1IIll.Hub == Hub then
		_1I1l1IIll.Hub = nil
	end
	if Hub.Window then
		pcall(function()
			Hub.Window:Destroy()
		end)
	end
end
_1llIII1lll.SetupReady = os.clock()
Hub.BindRemotes()
do
	local IlIlll11 = Hub.Read(Hub.File(Settings.Profile))
	if Hub.ValidProfile(IlIlll11) then
		Hub.LoadedProfile = IlIlll11
		Hub.LearnProfileCosts(IlIlll11)
	end
end
Hub.LoadTimes = { StartedAt = os.clock() }
_1llIII1lll.ProfileReady = os.clock()
-- WindUI fetches its six icon packs from raw.githubusercontent.com while its
-- own chunk is executing: lucide, solar, craft, geist, sfsymbols, gravity.
-- That is a blocking game:HttpGet per pack, ~1.3 MB total, on every single
-- execute -- measured 15-25 s of the startup, and the biggest part of it.
-- So: rewrite those six calls to go through a disk cache in
-- CameraTD_Macros/Icons before the chunk ever runs. The replacement is
-- self-contained (no globals of ours), so it cannot break if the sandbox
-- hides our names. If WindUI ever changes shape the substitution simply
-- finds nothing and we fall back to the old behaviour.
Hub.IconCacheDir = Hub.Folder .. "/Icons"
function Hub.PatchWindUI(src)
	if type(src) ~= "string" then
		return src
	end
	if src:find("CTDICONCACHE", 1, true) then
		return src
	end
	local dir = Hub.IconCacheDir .. "/"
	local n = 0
	local out = src:gsub('Get"(https://raw%.githubusercontent%.com/Footagesus/Icons/[^"]+)"', function(url)
		local pack = url:match("/([%w_]+)/dist/Icons%.lua$")
		if not pack then
			return 'Get"' .. url .. '"'
		end
		n = n + 1
		local path = dir .. pack .. ".lua"
		return string.format(
			'(function() --[[CTDICONCACHE]] local p=%q '
				.. 'local ok,raw=pcall(function() if type(isfile)=="function" and isfile(p) then return readfile(p) end end) '
				.. 'if ok and type(raw)=="string" and #raw>512 then return raw end '
				.. 'local b=game:HttpGet(%q) '
				.. 'if type(b)=="string" and #b>512 and type(writefile)=="function" then '
				.. "pcall(function() if type(isfolder)=='function' and not isfolder(%q) then makefolder(%q) end end) "
				.. "pcall(writefile,p,b) end return b end)()",
			path,
			url,
			dir,
			dir
		)
	end)
	if n == 0 then
		Hub.LoadTimes.IconsPatched = 0
		return src
	end
	Hub.LoadTimes.IconsPatched = n
	return out
end
function Hub.LoadWindUI()
	local _0x5b2e2c90 = Hub.Folder .. "/WindUI.lua"
	local _0xf393 = "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"
	local function _1IIIIll11(_I11I1ll11ll1)
		if type(writefile) == "function" then
			pcall(writefile, _0x5b2e2c90, "-- CameraWindUICache " .. os.time() .. "\n" .. _I11I1ll11ll1)
		end
	end
	local function IlIIIlI1IIlII(_I1lIlII1l)
		if type(_I1lIlII1l) ~= "string" or _I1lIlII1l == "" then
			return
		end
		local _0xe23b605 = loadstring(Hub.PatchWindUI(_I1lIlII1l))
		if not _0xe23b605 then
			return
		end
		local I1llI1I1IlI, lllIl1IlllI = pcall(_0xe23b605)
		if I1llI1I1IlI and type(lllIl1IlllI) == "table" and type(lllIl1IlllI.CreateWindow) == "function" then
			return lllIl1IlllI
		end
	end
	if type(readfile) == "function" then
		local _0x4fbb, _0x25ae8 = pcall(readfile, _0x5b2e2c90)
		if _0x4fbb then
			local lII1l1lIIlI = IlIIIlI1IIlII(_0x25ae8)
			if lII1l1lIIlI then
				Hub.LoadTimes.WindUI = "Cache"
				local _11lI111 = tonumber(_0x25ae8:match("^%-%- CameraWindUICache (%d+)")) or 0
				if os.time() - _11lI111 >= 86400 then
					task.delay(15, function()
						if not Hub.Running then
							return
						end
						local _0x3fa916, _0xd79a = pcall(game.HttpGet, game, _0xf393)
						if _0x3fa916 and type(_0xd79a) == "string" and #_0xd79a > 100000 and Hub.Running then
							_1IIIIll11(_0xd79a)
						end
					end)
				end
				return lII1l1lIIlI
			end
		end
	end
	local _0xfea39 = game:HttpGet(_0xf393)
	local _hnkunddalzl = IlIIIlI1IIlII(_0xfea39)
	if not _hnkunddalzl then
		error("WindUI source could not initialize", 0)
	end
	_1IIIIll11(_0xfea39)
	Hub.LoadTimes.WindUI = "Network"
	return _hnkunddalzl
end
local l11ll111l1, _0x6b12 = pcall(function()
	_1llIII1lll.WindUIStart = os.clock()
	local _sut_xbvcoa = Hub.LoadWindUI()
	_1llIII1lll.WindUIReady = os.clock()
	Hub.UI = _sut_xbvcoa
	local _0x6195 = {
		Title = "Camera TD Hub",
		Author = Attribution.Author,
		Folder = "CameraTDHub",
		Icon = "camera",
		Theme = "Dark",
		Size = UDim2.fromOffset(620, 480),
		Transparent = true,
		HideSearchBar = true,
		NewElements = true,
		ToggleKey = Enum.KeyCode.RightShift,
		OpenButton = { Title = Attribution.OpenButton, Enabled = true, Draggable = true, OnlyMobile = false },
	}
	Hub.AssertBrand(_0x6195)
	local IlllIIl1 = _sut_xbvcoa:CreateWindow(_0x6195)
	Hub.Window = IlllIIl1
	_1llIII1lll.WindowCreated = os.clock()
	-- перевод: оборачиваем фабрики виджетов один раз, поэтому все подписи ниже
	-- проходят через L() без правок в местах вызова. Values (элементы
	-- выпадающих списков) НЕ трогаем: по ним сравнивается состояние.
	do
		local fields = { "Title", "Desc", "Placeholder" }
		local function translateArgs(a)
			if type(a) ~= "table" then
				return a
			end
			for _, f in ipairs(fields) do
				local v = a[f]
				if type(v) == "string" then
					a[f] = L(v)
				end
			end
			return a
		end
		local function wrapTab(t)
			if type(t) ~= "table" then
				return t
			end
			for _, m in ipairs({ "Toggle", "Input", "Dropdown", "Section", "Button", "Paragraph", "Slider", "Keybind" }) do
				local orig = t[m]
				if type(orig) == "function" then
					pcall(function()
						rawset(t, m, function(self, a, ...)
							return orig(self, translateArgs(a), ...)
						end)
					end)
				end
			end
			return t
		end
		local origTab = IlllIIl1.Tab
		if type(origTab) == "function" then
			pcall(function()
				rawset(IlllIIl1, "Tab", function(self, a, ...)
					return wrapTab(origTab(self, translateArgs(a), ...))
				end)
			end)
		end
	end
	local _aftbnmtqhqz = IlllIIl1:Tab({ Title = "Lobby", Icon = "door-open" })
	local _0xEVENTTAB = IlllIIl1:Tab({ Title = "Event", Icon = "gift" })
	local _0xVALUES = IlllIIl1:Tab({ Title = "Values", Icon = "tag" })
	local _olaavxnfnlzmg = IlllIIl1:Tab({ Title = "Match", Icon = "map" })
	local _0x01626fe9 = IlllIIl1:Tab({ Title = "Auto Play", Icon = "play" })
	local _fycyufto = IlllIIl1:Tab({ Title = "Macros", Icon = "clapperboard" })
	local _11l1lI111 = IlllIIl1:Tab({ Title = "Webhook", Icon = "webhook" })
	local lII11l1lI = IlllIIl1:Tab({ Title = "Misc", Icon = "settings" })
	do
		local _0x94c4da = IlllIIl1:Tab({ Title = "Info", Icon = "info" })
		_0x94c4da:Section({ Title = "Camera TD Hub" })
		_0x94c4da:Paragraph({
			Title = "krendel",
			Desc = "RightShift toggles the menu",
		})
	end
	do
		local l1IIll1I1lIl11 = type(getgenv) == "function" and getgenv() or _G
		local _IlIlI1lI
		local _0x102ffb = Hub.BlackScreenPersistence
		local _bimxqub = _0x102ffb and _0x102ffb.Get() == true or false
		local function _ol_jjehphewqs(l1ll1111IllIll)
			if _0x102ffb and not _IlIlI1lI.Cleaning and _0x102ffb.Get() ~= l1ll1111IllIll then
				_0x102ffb.Set(l1ll1111IllIll)
			end
		end
		local _0x71bec434 = l1IIll1I1lIl11.__krendelBlackScreen
		if _0x71bec434 and type(_0x71bec434.Destroy) == "function" and _0x71bec434.Destroy() == false then
			return
		end
		_IlIlI1lI = { Alive = true, Enabled = false, Connections = {} }
		l1IIll1I1lIl11.__krendelBlackScreen = _IlIlI1lI
		Hub.BlackScreenController = _IlIlI1lI
		local _0x49f38, _llllI1l1lI11
		local _egweq_wtpexy
		local function _0x5ea4d(_0x7b5a)
			pcall(function()
				_sut_xbvcoa:Notify({ Title = "Black Screen", Content = _0x7b5a, Duration = 5 })
			end)
		end
		local function _rgl_ipguvcol(llIllIl1)
			if not _0x49f38 or _llllI1l1lI11 then
				return
			end
			_llllI1l1lI11 = true
			pcall(function()
				_0x49f38:Set(llIllIl1)
			end)
			_llllI1l1lI11 = false
		end
		local function _rambbdifzb()
			for _1I11ll1Illl, l111ll1ll1 in ipairs(_IlIlI1lI.Connections) do
				pcall(l111ll1ll1.Disconnect, l111ll1ll1)
			end
			_IlIlI1lI.Connections = {}
			local _ftorehlr = _IlIlI1lI.Gui
			_IlIlI1lI.Gui = nil
			if _ftorehlr then
				pcall(_ftorehlr.Destroy, _ftorehlr)
			end
		end
		function _IlIlI1lI.Set(_pvdpgnbr)
			_pvdpgnbr = _pvdpgnbr == true
			if _pvdpgnbr and not _IlIlI1lI.Alive then
				return false
			end
			if not _pvdpgnbr then
				if _IlIlI1lI.RenderDisabled then
					local _ilteksyoni = pcall(_egweq_wtpexy.Set3dRenderingEnabled, _egweq_wtpexy, true)
					if not _ilteksyoni then
						_0x5ea4d("Could not restore 3D rendering. Press Disable Black Screen to retry.")
						return false
					end
					_IlIlI1lI.RenderDisabled = nil
				end
				_IlIlI1lI.Enabled = false
				_ol_jjehphewqs(false)
				_rambbdifzb()
				_rgl_ipguvcol(false)
				return true
			end
			if _IlIlI1lI.Enabled and _IlIlI1lI.Gui and _IlIlI1lI.Gui.Parent then
				return true
			end
			local _anxserkfuh_s
			local _0x8e349, _0x8609871 = pcall(function()
				_anxserkfuh_s = Instance.new("ScreenGui")
				_anxserkfuh_s.Name = "krendelBlackScreen_cameraman"
				_anxserkfuh_s.Enabled = false
				_anxserkfuh_s.IgnoreGuiInset = true
				_anxserkfuh_s.ResetOnSpawn = false
				_anxserkfuh_s.DisplayOrder = 2147483647
				_anxserkfuh_s.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				local _II1111IIl = Instance.new("Frame")
				_II1111IIl.Name = "Background"
				_II1111IIl.Size = UDim2.fromScale(1, 1)
				_II1111IIl.BackgroundColor3 = Color3.new(0, 0, 0)
				_II1111IIl.BorderSizePixel = 0
				_II1111IIl.Active = true
				_II1111IIl.ZIndex = 1
				_II1111IIl.Parent = _anxserkfuh_s
				local _jifbfzybc = Instance.new("TextButton")
				_jifbfzybc.Name = "DisableBlackScreen"
				_jifbfzybc.AnchorPoint = Vector2.new(0.5, 0.5)
				_jifbfzybc.Position = UDim2.fromScale(0.5, 0.5)
				_jifbfzybc.Size = UDim2.fromOffset(230, 52)
				_jifbfzybc.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
				_jifbfzybc.BorderSizePixel = 0
				_jifbfzybc.Text = "Disable Black Screen"
				_jifbfzybc.TextColor3 = Color3.fromRGB(245, 245, 245)
				_jifbfzybc.TextSize = 17
				_jifbfzybc.Font = Enum.Font.GothamSemibold
				_jifbfzybc.ZIndex = 2
				_jifbfzybc.Parent = _II1111IIl
				local _euwlpsstib = Instance.new("UICorner")
				_euwlpsstib.CornerRadius = UDim.new(0, 10)
				_euwlpsstib.Parent = _jifbfzybc
				local I111IIl1111I = {}
				if type(gethui) == "function" then
					local Ill1ll1I1, _pzgcxzsuxxlop = pcall(gethui)
					if Ill1ll1I1 and _pzgcxzsuxxlop then
						I111IIl1111I[#I111IIl1111I + 1] = _pzgcxzsuxxlop
					end
				end
				local _0xa4a46, _ilmibyy = pcall(game.GetService, game, "CoreGui")
				if _0xa4a46 and _ilmibyy then
					I111IIl1111I[#I111IIl1111I + 1] = _ilmibyy
				end
				local _widcwxjba = game:GetService("Players").LocalPlayer
				local _0xee550a = _widcwxjba and _widcwxjba:FindFirstChildOfClass("PlayerGui")
				if _0xee550a then
					I111IIl1111I[#I111IIl1111I + 1] = _0xee550a
				end
				local _0x83942e8 = false
				for _0x6ad4b16, _br_bwxcvw in ipairs(I111IIl1111I) do
					if
						pcall(function()
							_anxserkfuh_s.Parent = _br_bwxcvw
						end) and _anxserkfuh_s.Parent == _br_bwxcvw
					then
						_0x83942e8 = true
						break
					end
				end
				assert(_0x83942e8, "Overlay unavailable on this executor")
				_IlIlI1lI.Gui = _anxserkfuh_s
				_IlIlI1lI.Connections[#_IlIlI1lI.Connections + 1] = _jifbfzybc.Activated:Connect(function()
					_IlIlI1lI.Set(false)
				end)
				if _anxserkfuh_s.Destroying then
					_IlIlI1lI.Connections[#_IlIlI1lI.Connections + 1] = _anxserkfuh_s.Destroying:Connect(function()
						_IlIlI1lI.Gui = nil
						_IlIlI1lI.Set(false)
					end)
				end
				_anxserkfuh_s.Enabled = true
			end)
			if not _0x8e349 then
				if _anxserkfuh_s then
					pcall(_anxserkfuh_s.Destroy, _anxserkfuh_s)
				end
				_rambbdifzb()
				_IlIlI1lI.Enabled = false
				_rgl_ipguvcol(false)
				_0x5ea4d(tostring(_0x8609871))
				return false
			end
			local _pmdajqnzhzzt = pcall(function()
				_egweq_wtpexy = game:GetService("RunService")
				_egweq_wtpexy:Set3dRenderingEnabled(false)
			end)
			_IlIlI1lI.RenderDisabled = _pmdajqnzhzzt or nil
			_IlIlI1lI.Enabled = true
			_ol_jjehphewqs(true)
			if not _pmdajqnzhzzt then
				_0x5ea4d("Black overlay enabled; this executor cannot disable 3D rendering.")
			end
			return true
		end
		function _IlIlI1lI.Destroy()
			_IlIlI1lI.Cleaning = true
			if not _IlIlI1lI.Set(false) then
				_IlIlI1lI.Cleaning = false
				return false
			end
			_IlIlI1lI.Alive = false
			if l1IIll1I1lIl11.__krendelBlackScreen == _IlIlI1lI then
				l1IIll1I1lIl11.__krendelBlackScreen = nil
			end
			return true
		end
		lII11l1lI:Section({ Title = "Language" })
		lII11l1lI:Dropdown({
			Title = "Language",
			Desc = "Saves your choice. Re-execute the hub so every label is rebuilt in that language.",
			Values = { "English", "Русский", "Українська" },
			Value = Hub.LangNames[Hub.Lang] or "English",
			Multi = false,
			Callback = function(_0xLangPick)
				local map = { English = "en", ["Русский"] = "ru", ["Українська"] = "uk" }
				local code = map[tostring(_0xLangPick)]
				if code then
					Hub.SetLanguage(code)
				end
			end,
		})
		lII11l1lI:Section({ Title = "Display" })
		_0x49f38 = lII11l1lI:Toggle({
			Title = "Black Screen",
			Desc = "Black overlay with a visible Disable button. Turns off 3D rendering when supported.",
			Value = _bimxqub,
			Callback = function(_0x18da75ce)
				if not _llllI1l1lI11 then
					_IlIlI1lI.Set(_0x18da75ce)
				end
			end,
		})
		if _bimxqub then
			_IlIlI1lI.Set(true)
		end
	end
	_aftbnmtqhqz:Section({ Title = "Play" })
	_aftbnmtqhqz:Dropdown({
		Title = "Players",
		Desc = "Minimum number of players required to start the match.",
		Values = { "1 Player", "2 Players", "3 Players", "4 Players", "5 Players" },
		Value = tostring(Settings.Players) .. (Settings.Players == 1 and " Player" or " Players"),
		Multi = false,
		Callback = function(_0x6fd089ca)
			Settings.Players = math.clamp(tonumber(tostring(_0x6fd089ca):match("%d+")) or 1, 1, 5)
			Hub.SaveSettings()
		end,
	})
	Hub.Widgets.Maps = _aftbnmtqhqz:Dropdown({
		Title = "Map",
		Values = Hub.Maps(),
		Value = Settings.Map,
		Multi = false,
		SearchBarEnabled = true,
		Callback = function(_0x83d027f0)
			Settings.Map = tostring(_0x83d027f0)
			Hub.CancelJoinWalk()
			Hub.JoinWalkExit = nil
			if Hub.Elevator then
				Hub.LeaveElevator()
			end
			Hub.LobbyAttempt = nil
			Hub.SaveSettings()
		end,
	})
	Hub.Widgets.Modifiers = _aftbnmtqhqz:Dropdown({
		Title = "Modifier",
		Values = Hub.ModifierOptions(),
		Value = Hub.ModifierLabels(),
		Multi = true,
		AllowNone = true,
		Callback = Hub.SetModifierSelection,
	})
	_aftbnmtqhqz:Dropdown({
		Title = "Method",
		Desc = "Movement used to reach the elevator.",
		Values = { "Walk", "TP" },
		Value = Settings.JoinMethod,
		Multi = false,
		Callback = Hub.SetJoinMethod,
	})
	_aftbnmtqhqz:Toggle({
		Title = "Auto Join & Start",
		Value = Settings.AutoLobby,
		Callback = function(lI1IllI1lI)
			Settings.AutoLobby = lI1IllI1lI == true
			Settings.StartNow = true
			if not Settings.AutoLobby then
				Hub.LeaveElevator()
			end
			Hub.SaveSettings()
		end,
	})
	_aftbnmtqhqz:Toggle({
		Title = "Leave Dead Match",
		Desc = "Leaves to the lobby when a match stays on wave 0 with no units and a full base.",
		Value = Settings.DeadMatchGuard,
		Callback = function(_0xdead1)
			Settings.DeadMatchGuard = _0xdead1 == true
			Hub.DeadMatch = nil
			Hub.SaveSettings()
		end,
	})
	_aftbnmtqhqz:Slider({
		Title = "Dead Match Timeout",
		Desc = "How long wave 0 has to last before the hub gives up on the match.",
		Step = 5,
		Value = { Min = 20, Max = 300, Default = Settings.DeadMatchTimeout },
		Callback = function(_0xdead2)
			Settings.DeadMatchTimeout = math.clamp(math.floor(tonumber(_0xdead2) or 60), 20, 300)
			Hub.SaveSettings()
		end,
	})
	_aftbnmtqhqz:Section({ Title = "Auto Summon" })
	_aftbnmtqhqz:Dropdown({
		Title = "Crate",
		Values = { "Basic Crate", "Mythic Crate" },
		Value = Settings.SummonCrate,
		Callback = function(llI11ll1ll1)
			if llI11ll1ll1 == "Basic Crate" or llI11ll1ll1 == "Mythic Crate" then
				Settings.SummonCrate = llI11ll1ll1
				Hub.SaveSettings()
			end
		end,
	})
	_aftbnmtqhqz:Dropdown({
		Title = "Amount",
		Values = { "x1", "x10" },
		Value = "x" .. Settings.SummonAmount,
		Multi = false,
		Callback = function(_0xc91768)
			Settings.SummonAmount = _0xc91768 == "x10" and 10 or 1
			Hub.SaveSettings()
		end,
	})
	_aftbnmtqhqz:Slider({
		Title = "Summon Delay",
		Step = 0.1,
		Value = { Min = 0.1, Max = 10, Default = Settings.SummonDelay },
		Callback = function(I1l11l11Ill)
			Settings.SummonDelay = math.clamp(tonumber(I1l11l11Ill) or 1, 0.1, 10)
			Hub.SaveSettings()
		end,
	})
	_aftbnmtqhqz:Toggle({
		Title = "Auto Summon",
		Value = Settings.AutoSummon,
		Callback = function(I1l111I1l)
			local _0x2934 = I1l111I1l == true
			if _0x2934 and not Settings.AutoSummon then
				Hub.StartSummonSpend()
			end
			Settings.AutoSummon = _0x2934
			Hub.SaveSettings()
		end,
	})
	_aftbnmtqhqz:Section({ Title = "Auto Sell Unit In Inventory" })
	Hub.Widgets.InventorySell = _aftbnmtqhqz:Paragraph({
		Title = "Inventory Sell State",
		Desc = "Select a unit, then choose an action. Equipped/locked copies are skipped.",
	})
	local IIIIlIIIl1, l1111lI11 = Hub.InventorySellOptions()
	Hub.InventorySellLabels = l1111lI11
	Hub.Widgets.InventorySellSelect = _aftbnmtqhqz:Dropdown({
		Title = "Select Inventory Unit",
		Values = IIIIlIIIl1,
		Value = "(select a unit)",
		Multi = false,
		Callback = function(_cuhgwrnnvij)
			if Hub.InventorySellRefreshing then
				return
			end
			Hub.InventorySellName = Hub.InventorySellLabels[_cuhgwrnnvij]
			if Hub.Widgets.InventorySellSelected then
				Hub.Widgets.InventorySellSelected:SetDesc(Hub.InventorySellName or "None")
			end
		end,
	})
	Hub.Widgets.InventorySellSelected = _aftbnmtqhqz:Paragraph({ Title = "Selected Unit", Desc = "None" })
	for lIIllI1I11Il11, _0x665f2c58 in ipairs({ { "Sell All", "All" }, { "Sell Half", "Half" }, {
		"Keep One",
		"KeepOne",
	} }) do
		local _xitwwtunrx = _0x665f2c58[2]
		_aftbnmtqhqz:Button({
			Title = _0x665f2c58[1],
			Callback = function()
				Hub.SellInventoryUnits(_xitwwtunrx)
			end,
		})
	end
	Hub.RefreshInventorySell()
	_aftbnmtqhqz:Section({ Title = "Event" })
	_aftbnmtqhqz:Paragraph({
		Title = "Event Crate & Missions",
		Desc = "Moved to the Event tab: crate buy/open, event missions, event pass tiers.",
	})
	_0xEVENTTAB:Section({ Title = "Turkey Event" })
	Hub.Widgets.EventState = _0xEVENTTAB:Paragraph({
		Title = "Event State",
		Desc = "Waiting for event data",
	})
	_0xEVENTTAB:Button({
		Title = "Refresh Event Snapshot",
		Icon = "refresh-cw",
		Callback = function()
			Hub.EventVisual()
			Hub.SetStatus("Event", Hub.EventSummary())
		end,
	})
	_0xEVENTTAB:Section({ Title = "Event Crate" })
	_0xEVENTTAB:Dropdown({
		Title = "Buy Amount",
		Values = { "x1", "x3", "x10" },
		Value = "x" .. Settings.BuyCrateAmount,
		Multi = false,
		Callback = function(_0x39ea96)
			local _0x64d1 = tonumber(tostring(_0x39ea96):match("%d+"))
			Settings.BuyCrateAmount = (_0x64d1 == 3 or _0x64d1 == 10) and _0x64d1 or 1
			Hub.SaveSettings()
		end,
	})
	_0xEVENTTAB:Toggle({
		Title = "Auto Buy Turkey Crate",
		Desc = "Buy " .. Hub.Event.CrateName .. " with " .. Hub.Event.CurrencyName .. " when affordable.",
		Value = Settings.AutoBuyCrate,
		Callback = function(_0x5c9f)
			Settings.AutoBuyCrate = _0x5c9f == true
			Hub.SaveSettings()
		end,
	})
	Hub.Widgets.CrateSelect = _0xEVENTTAB:Dropdown({
		Title = "Open Crate",
		Values = Hub.CrateOptions(),
		Value = Settings.OpenCrateName,
		Multi = false,
		Callback = function(_0x967ee25)
			Settings.OpenCrateName = tostring(_0x967ee25)
			Hub.SaveSettings()
		end,
	})
	_0xEVENTTAB:Button({
		Title = "Refresh Crate List",
		Icon = "refresh-cw",
		Callback = function()
			Hub.Widgets.CrateSelect:Refresh(Hub.CrateOptions())
		end,
	})
	_0xEVENTTAB:Dropdown({
		Title = "Open Amount",
		Values = { "x1", "x10" },
		Value = "x" .. Settings.OpenCrateAmount,
		Multi = false,
		Callback = function(_ll1I111llllIl)
			Settings.OpenCrateAmount = _ll1I111llllIl == "x10" and 10 or 1
			Hub.SaveSettings()
		end,
	})
	_0xEVENTTAB:Slider({
		Title = "Crate Delay",
		Step = 0.1,
		Value = { Min = 1, Max = 10, Default = Settings.CrateDelay },
		Callback = function(_hkzo_dcrmn)
			Settings.CrateDelay = math.clamp(tonumber(_hkzo_dcrmn) or 2, 1, 10)
			Hub.SaveSettings()
		end,
	})
	_0xEVENTTAB:Toggle({
		Title = "Auto Open Crate",
		Desc = "Open owned crates. Needs inventory space.",
		Value = Settings.AutoOpenCrate,
		Callback = function(_0xa3716c5c)
			Settings.AutoOpenCrate = _0xa3716c5c == true
			Hub.SaveSettings()
		end,
	})
	_0xEVENTTAB:Section({ Title = "Event Pass & Missions" })
	_0xEVENTTAB:Toggle({
		Title = "Auto Claim Event Tiers",
		Desc = "Claim Event Pass tiers the moment the game unlocks them.",
		Value = Settings.AutoClaimBattlepass,
		Callback = function(_aez__ebri_)
			Settings.AutoClaimBattlepass = _aez__ebri_ == true
			Hub.Next.EventTier = nil
			Hub.SaveSettings()
		end,
	})
	_0xEVENTTAB:Toggle({
		Title = "Auto Claim Turkey Missions",
		Desc = "Claim completed event missions the moment they finish.",
		Value = Settings.AutoClaimPassQuest,
		Callback = function(_yqkiylqoksjsp)
			Settings.AutoClaimPassQuest = _yqkiylqoksjsp == true
			Hub.Next.PassQuest = nil
			Hub.EventClaimTried = {}
			Hub.SaveSettings()
		end,
	})
	_0xEVENTTAB:Button({
		Title = "Claim Ready Missions Now",
		Icon = "check",
		Callback = function()
			Hub.Next.PassQuest = nil
			Hub.EventClaimTried = {}
			Hub.PassQuestStep(true)
		end,
	})
	_0xEVENTTAB:Button({
		Title = "Claim Ready Tiers Now",
		Icon = "check",
		Callback = function()
			Hub.Next.EventTier = nil
			Hub.BattlepassStep(true)
		end,
	})
	Hub.Widgets.EventMissions = _0xEVENTTAB:Paragraph({
		Title = "Tracked Missions",
		Desc = "Waiting for the game to push mission data.",
	})
	Hub.EventVisual()
	_0xVALUES:Section({ Title = "Market Values" })
	Hub.Widgets.ValuesState = _0xVALUES:Paragraph({
		Title = "Price List",
		Desc = "Waiting for the value list...",
	})
	Hub.Widgets.ValuesLookup = _0xVALUES:Paragraph({
		Title = "Lookup",
		Desc = "Open a trade or your inventory to see prices.",
	})
	_0xVALUES:Button({
		Title = "Refresh Price List",
		Icon = "refresh-cw",
		Callback = function()
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.refresh(true)
				Hub.SetStatus("Values", "Refreshing price list...")
			else
				Hub.SetStatus("Values", "Value engine is not ready yet.")
			end
		end,
	})
	_0xVALUES:Toggle({
		Title = "Price Badges",
		Desc = "Show Value / Gem / Demand on unit cards in inventories and trades.",
		Value = Settings.ValueBadges ~= false,
		Callback = function(_0x88a)
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.badges = _0x88a == true
			end
			Settings.ValueBadges = _0x88a == true
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Toggle({
		Title = "Trade Calculator",
		Desc = "Panel with the total Value and Gem of both trade sides.",
		Value = Settings.ValueCalc ~= false,
		Callback = function(_0x88b)
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.calc = _0x88b == true
			end
			Settings.ValueCalc = _0x88b == true
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Section({ Title = "Auto Trader" })
	_0xVALUES:Toggle({
		Title = "Auto Trader",
		Desc = "On = sends trade requests to everyone in the server non-stop whenever it is not already in a trade, offers your units, and accepts only at or above Min Profit.",
		Value = Settings.AutoTrader == true,
		Callback = function(_0x88c)
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.auto = _0x88c == true
				if _0x88c == true then
					-- новый заход: помним только что отправленные запросы
					_0x6b1.hunt.tried = {}
					_0x6b1.hunt.reqCount = 0
					_0x6b1.hunt.state = "idle"
					_0x6b1.hunt.stateAt = 0
					_0x6b1.hunt.reqAt = 0
				end
			end
			Settings.AutoTrader = _0x88c == true
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Toggle({
		Title = "Live (press buttons)",
		Desc = "Off = only decide and log. On = really press Accept and then Confirm.",
		Value = Settings.AutoLive == true,
		Callback = function(_0x88d)
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.dryRun = _0x88d ~= true
			end
			Settings.AutoLive = _0x88d == true
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Dropdown({
		Title = "Require",
		Desc = "Which number has to reach the minimum. Gems have no rate on the site, so they are never converted.",
		Values = { "Percent", "Value", "Gems", "Value + Gems" },
		Value = ({ pct = "Percent", val = "Value", gem = "Gems", both = "Value + Gems" })[Settings.AutoMode or "pct"],
		Multi = false,
		Callback = function(_0x893)
			local _map = { Percent = "pct", Value = "val", Gems = "gem", ["Value + Gems"] = "both" }
			local _k = _map[tostring(_0x893)] or "pct"
			Settings.AutoMode = _k
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.mode = _k
			end
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Input({
		Title = "Min Profit %",
		Desc = "Percent of what you give. +20 means you must receive 20% more Value than you hand over.",
		Placeholder = "0",
		Value = tostring(Settings.AutoMinPercent or 0),
		Callback = function(_0x88e)
			local _n = tonumber((tostring(_0x88e or "0"):gsub("[^%d%.%-]", ""))) or 0
			Settings.AutoMinPercent = _n
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.minPercent = _n
			end
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Input({
		Title = "Min Profit Value",
		Desc = "Flat Value you must be up by. 0 = only refuse trades that lose you Value.",
		Placeholder = "0",
		Value = tostring(Settings.AutoMinValue or 0),
		Callback = function(_0x88f)
			local _n = tonumber((tostring(_0x88f or "0"):gsub("[^%d%-]", ""))) or 0
			Settings.AutoMinValue = _n
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.minValue = _n
			end
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Input({
		Title = "Min Profit Gems",
		Desc = "Flat gem amount you must be up by. Only used by the Gems and Value + Gems modes.",
		Placeholder = "0",
		Value = tostring(Settings.AutoMinGems or 0),
		Callback = function(_0x890)
			local _n = tonumber((tostring(_0x890 or "0"):gsub("[^%d%-]", ""))) or 0
			Settings.AutoMinGems = _n
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.minGems = _n
			end
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Toggle({
		Title = "Decline When Worse",
		Desc = "If the offer drops below Min Profit after you already pressed Accept, un-ready it.",
		Value = Settings.AutoDecline == true,
		Callback = function(_0x890)
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.autoDecline = _0x890 == true
			end
			Settings.AutoDecline = _0x890 == true
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Toggle({
		Title = "Strict Verify",
		Desc = "Cross-check the trade window against the server state before every action. Refuses when they disagree.",
		Value = Settings.VerifyStrict ~= false,
		Callback = function(_0x899)
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.verifyStrict = _0x899 == true
			end
			Settings.VerifyStrict = _0x899 == true
			Hub.SaveSettings()
		end,
	})
	_0xVALUES:Toggle({
		Title = "Block Unpriced Units",
		Desc = "Refuse trades that contain units missing from the price list entirely (badge shows ?).",
		Value = Settings.AutoStrictUnknown == true,
		Callback = function(_0x891)
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				_0x6b1.CFG.strictUnknown = _0x891 == true
			end
			Settings.AutoStrictUnknown = _0x891 == true
			Hub.SaveSettings()
		end,
	})
	Hub.Widgets.HuntState = _0xVALUES:Paragraph({
		Title = "Hunter",
		Desc = "Requests go out non-stop while Auto Trader is on. Shows what it is doing right now.",
	})
	_0xVALUES:Button({
		Title = "Rescan Cards Now",
		Icon = "search",
		Callback = function()
			local _0x6b1 = getgenv().CTDValues
			if _0x6b1 then
				local _0x3c1 = _0x6b1.scan()
				Hub.SetStatus("Values", "Cards priced: " .. tostring(_0x3c1))
			end
		end,
	})
	_0xVALUES:Section({ Title = "Trade Lab" })
	Hub.TradeLab = Hub.TradeLab or { Fake = {}, Live = false, Thread = nil, Dump = nil }

	function Hub.TradeModule()
		local _0xmod = Hub.Path(TweenService, "ModuleLoader/Client/UI/Trade")
		if not _0xmod or not _0xmod:IsA("ModuleScript") then
			return nil
		end
		local _0xok, _0xmod2 = pcall(require, _0xmod)
		if not _0xok or type(_0xmod2) ~= "table" then
			return nil
		end
		return _0xmod2
	end

	function Hub.AllUnitNames()
		Hub.ConfigUnit("Cameraman")
		local _0xout = {}
		if type(Hub.Config) == "table" and type(Hub.Config.Towers) == "table" then
			for _0xname in pairs(Hub.Config.Towers) do
				_0xout[#_0xout + 1] = _0xname
			end
		end
		table.sort(_0xout)
		return _0xout
	end

	-- Оценка юнита: сперва внешний прайс-лист, иначе сумма всех апгрейдов.
	-- Второе значение — пришла ли цена из прайса (иначе это просто цена в монетах).
	function Hub.UnitValue(_0xname)
		local _0xvalues = getgenv().CTDValues
		if _0xvalues then
			local _0xok, _0xprice = pcall(function()
				if type(_0xvalues.price) == "function" then
					return _0xvalues.price(_0xname)
				end
				if type(_0xvalues.prices) == "table" then
					local _0xrow = _0xvalues.prices[_0xname]
					if type(_0xrow) == "table" then
						return _0xrow.Value or _0xrow.value
					end
					if type(_0xrow) == "number" then
						return _0xrow
					end
				end
				return nil
			end)
			if _0xok and tonumber(_0xprice) then
				return tonumber(_0xprice), true
			end
		end
		local _0xcfg = Hub.ConfigUnit(_0xname)
		if type(_0xcfg) ~= "table" or type(_0xcfg.Upgrades) ~= "table" then
			return 0, false
		end
		local _0xtotal = 0
		for _0x = 1, #_0xcfg.Upgrades do
			_0xtotal = _0xtotal + (tonumber(_0xcfg.Upgrades[_0x].Price) or 0)
		end
		return _0xtotal, false
	end

	-- Разбор одной стороны оффера: список юнитов с ценой и сумма.
	-- Один предмет оффера: юнит по прайсу, ящик/предмет — как есть.
	function Hub.OfferItemLine(_0xitem)
		local _0xname, _0xkind
		if type(_0xitem) == "table" then
			_0xname = _0xitem.Name or _0xitem.Id
			_0xkind = _0xitem.ItemType or _0xitem.Type
		else
			_0xname = _0xitem
		end
		_0xname = tostring(_0xname)
		_0xkind = _0xkind and tostring(_0xkind) or "Tower"
		if _0xkind == "Tower" then
			local _0xvalue = Hub.UnitValue(_0xname)
			return string.format("%s  [%s]", _0xname, tostring(math.floor(_0xvalue))), _0xvalue
		end
		return string.format("%s  [%s]", _0xname, _0xkind:lower()), 0
	end

	-- Одна сторона оффера: массив Items внутри Player1 / Player2.
	function Hub.OfferSummary(_0xside)
		local _0xlines, _0xtotal = {}, 0
		if type(_0xside) ~= "table" then
			return _0xlines, _0xtotal, 0
		end
		local _0xitems = type(_0xside.Items) == "table" and _0xside.Items or {}
		for _0x = 1, #_0xitems do
			local _0xline, _0xvalue = Hub.OfferItemLine(_0xitems[_0x])
			_0xtotal = _0xtotal + (_0xvalue or 0)
			_0xlines[#_0xlines + 1] = _0xline
		end
		return _0xlines, _0xtotal, #_0xlines
	end

	-- Кто чья сторона: Player1 / Player2, userId лежит внутри каждого.
	function Hub.TradeSides(_0xdata)
		local _0xme = LocalPlayer.UserId
		local function _0xuid(_0xp)
			if type(_0xp) ~= "table" then
				return nil
			end
			if _0xp.UserId then
				return tonumber(_0xp.UserId)
			end
			local _0xpl = _0xp.Player
			if typeof(_0xpl) == "Instance" and _0xpl:IsA("Player") then
				return _0xpl.UserId
			end
			return nil
		end
		local _0xp1, _0xp2 = _0xdata.Player1, _0xdata.Player2
		if _0xuid(_0xp1) == _0xme then
			return _0xp1, _0xp2
		end
		if _0xuid(_0xp2) == _0xme then
			return _0xp2, _0xp1
		end
		return nil, nil
	end

	function Hub.TradeLabRender()
		local _0xtrade = Hub.TradeModule()
		local _0xdata = _0xtrade and _0xtrade.CurrentTradeData
		if type(_0xdata) ~= "table" then
			return "No trade open. Open one and this fills in."
		end
		local _0xmine, _0xtheirs = Hub.TradeSides(_0xdata)
		local _0xparts = {}
		_0xparts[#_0xparts + 1] = string.format("state=%s revision=%s", tostring(_0xdata.State), tostring(_0xdata.Revision))
		local _0xmyTotal, _0xtheirTotal = 0, 0
		if _0xmine then
			local _0xlines, _0xtotal = Hub.OfferSummary(_0xmine)
			_0xmyTotal = _0xtotal
			_0xparts[#_0xparts + 1] = string.format("YOU GIVE (%d) = %d", #_0xlines, math.floor(_0xtotal))
			for _0x = 1, math.min(#_0xlines, 8) do
				_0xparts[#_0xparts + 1] = "  " .. _0xlines[_0x]
			end
		end
		if _0xtheirs then
			local _0xlines, _0xtotal = Hub.OfferSummary(_0xtheirs)
			_0xtheirTotal = _0xtotal
			_0xparts[#_0xparts + 1] = string.format("YOU GET (%d) = %d", #_0xlines, math.floor(_0xtotal))
			for _0x = 1, math.min(#_0xlines, 8) do
				_0xparts[#_0xparts + 1] = "  " .. _0xlines[_0x]
			end
		end
		local _0xnet = _0xtheirTotal - _0xmyTotal
		_0xparts[#_0xparts + 1] = string.format("NET %+d %s", math.floor(_0xnet), _0xnet >= 0 and "(you win)" or "(you lose)")
		return table.concat(_0xparts, "\n")
	end

	Hub.Widgets.TradeLab = _0xVALUES:Paragraph({
		Title = "Trade Lab",
		Desc = "Reads the open trade and prices both sides. Nothing is sent to the server.",
	})
	_0xVALUES:Toggle({
		Title = "Read Live Trade",
		Desc = "Every second, price the trade you have open. Read only, no remotes.",
		Value = Hub.TradeLab.Live == true,
		Callback = function(_0xon)
			Hub.TradeLab.Live = _0xon == true
			if Hub.TradeLab.Thread then
				task.cancel(Hub.TradeLab.Thread)
				Hub.TradeLab.Thread = nil
			end
			if Hub.TradeLab.Live then
				Hub.TradeLab.Thread = task.spawn(function()
					while Hub.TradeLab.Live do
						if Hub.Widgets.TradeLab then
							Hub.Widgets.TradeLab:SetDesc(Hub.TradeLabRender())
						end
						task.wait(1)
					end
				end)
			end
		end,
	})
	_0xVALUES:Button({
		Title = "Dump Trade Payload",
		Icon = "download",
		Callback = function()
			local _0xtrade = Hub.TradeModule()
			local _0xdata = _0xtrade and _0xtrade.CurrentTradeData
			if type(_0xdata) ~= "table" then
				Hub.SetStatus("Values", "No trade open.")
				return
			end
			local _0xlines = {}
			local function _0xwalk(_0xvalue, _0xpath, _0xdepth)
				if _0xdepth > 4 then
					return
				end
				if type(_0xvalue) ~= "table" then
					_0xlines[#_0xlines + 1] = _0xpath .. " = " .. tostring(_0xvalue)
					return
				end
				for _0xkey, _0xinner in pairs(_0xvalue) do
					_0xwalk(_0xinner, _0xpath .. "." .. tostring(_0xkey), _0xdepth + 1)
				end
			end
			_0xwalk(_0xdata, "trade", 0)
			writefile("ctd_trade_dump.txt", table.concat(_0xlines, "\n"))
			Hub.SetStatus("Values", "Payload dumped: " .. tostring(#_0xlines) .. " fields.")
		end,
	})
	_0xVALUES:Dropdown({
		Title = "Sandbox Unit",
		Desc = "Any unit in the game, owned or not. Builds a fake offer on your screen only.",
		Values = Hub.AllUnitNames(),
		Value = Hub.TradeLab.Pick,
		Multi = false,
		Callback = function(_0xpick)
			Hub.TradeLab.Pick = tostring(_0xpick)
		end,
	})
	_0xVALUES:Button({
		Title = "Add To Fake Offer",
		Icon = "plus",
		Callback = function()
			local _0xname = Hub.TradeLab.Pick
			if not _0xname then
				Hub.SetStatus("Values", "Pick a unit first.")
				return
			end
			Hub.TradeLab.Fake[#Hub.TradeLab.Fake + 1] = _0xname
			Hub.TradeLabShow()
		end,
	})
	_0xVALUES:Button({
		Title = "Clear Fake Offer",
		Icon = "trash-2",
		Callback = function()
			Hub.TradeLab.Fake = {}
			Hub.TradeLabShow()
		end,
	})
	Hub.Widgets.TradeFake = _0xVALUES:Paragraph({
		Title = "Fake Offer",
		Desc = "Empty.",
	})

	function Hub.TradeLabShow()
		local _0xfake = Hub.TradeLab.Fake
		if #_0xfake == 0 then
			if Hub.Widgets.TradeFake then
				Hub.Widgets.TradeFake:SetDesc("Empty.")
			end
			return
		end
		local _0xtotal, _0xlines = 0, {}
		for _0x = 1, #_0xfake do
			local _0xvalue = Hub.UnitValue(_0xfake[_0x])
			_0xtotal = _0xtotal + _0xvalue
			_0xlines[#_0xlines + 1] = string.format("%s  [%s]", _0xfake[_0x], tostring(math.floor(_0xvalue)))
		end
		_0xlines[#_0xlines + 1] = string.format("TOTAL %d over %d units", math.floor(_0xtotal), #_0xfake)
		if Hub.Widgets.TradeFake then
			Hub.Widgets.TradeFake:SetDesc(table.concat(_0xlines, "\n"))
		end
	end
	_olaavxnfnlzmg:Section({ Title = "Pre-match Vote" })
	_olaavxnfnlzmg:Dropdown({
		Title = "Difficulty",
		Values = { "Easy", "Normal", "Hard", "Insane", "Nightmare", "Halloween Easy", "Halloween Hard" },
		Value = Settings.Difficulty,
		Multi = false,
		Callback = function(I1Il111I)
			Settings.Difficulty = tostring(I1Il111I)
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Toggle({
		Title = "Auto Vote Difficulty",
		Value = Settings.AutoDifficulty,
		Callback = function(lllI1lIlI)
			Settings.AutoDifficulty = lllI1lIlI == true
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Section({ Title = "Wave" })
	_olaavxnfnlzmg:Toggle({
		Title = "Auto Skip Waves",
		Value = Settings.AutoSkip,
		Callback = function(_nzzzqeumsopdr)
			Settings.AutoSkip = _nzzzqeumsopdr == true
			Hub.Skip.NextAt = 0
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Input({
		Title = "Stop Auto Skip At",
		Desc = "Pause on listed waves until Intermission. Separate waves with commas.",
		Placeholder = "1, 4, 5, 6, 13, 15, 18",
		Value = Settings.StopAutoSkipAt,
		Callback = function(_g_pgxfefdzjf)
			Settings.StopAutoSkipAt = tostring(_g_pgxfefdzjf or "")
			Hub.Skip.NextAt = 0
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Toggle({
		Title = "Auto Speed Scale",
		Value = Settings.AutoSpeed,
		Callback = function(_zxvmgery)
			Settings.AutoSpeed = _zxvmgery == true
			Hub.Speed.Applied, Hub.Speed.Rejected = nil, nil
			Hub.Next.Speed = nil
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Dropdown({
		Title = "Speed Scale",
		Values = { "1x", "1.5x", "2x" },
		Value = tostring(Settings.SpeedScale) .. "x",
		Multi = false,
		Callback = function(llI11I1lII)
			Settings.SpeedScale = tonumber(tostring(llI11I1lII):match("[%d%.]+")) or 1
			Hub.Speed.Applied, Hub.Speed.Rejected = nil, nil
			Hub.Next.Speed = nil
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Section({ Title = "Auto Sell" })
	_olaavxnfnlzmg:Toggle({
		Title = "Auto Sell All Farm On Wave",
		Value = Settings.AutoSellFarm,
		Callback = function(_bszwfttcycv)
			Settings.AutoSellFarm = _bszwfttcycv == true
			Hub.FarmSell = nil
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Input({
		Title = "Sell At Wave",
		Value = tostring(Settings.SellFarmWave),
		Placeholder = "30",
		Callback = function(_zkv_eqzrzm)
			local _rlrazkpoem = tonumber(_zkv_eqzrzm)
			if _rlrazkpoem and _rlrazkpoem >= 1 and _rlrazkpoem < math.huge then
				Settings.SellFarmWave = math.floor(_rlrazkpoem)
				Hub.FarmSell = nil
				Hub.SaveSettings()
			end
		end,
	})
	_olaavxnfnlzmg:Slider({
		Title = "Sell Delay",
		Step = 0.1,
		Value = { Min = 0.1, Max = 10, Default = Settings.SellFarmDelay },
		Callback = function(_llIIll1l)
			Settings.SellFarmDelay = math.clamp(tonumber(_llIIll1l) or 0.1, 0.1, 10)
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Section({ Title = "Match End" })
	_olaavxnfnlzmg:Dropdown({
		Title = "After Match",
		Values = { "None", "Replay", "Return" },
		Value = Settings.EndAction,
		Multi = false,
		Callback = function(__anlbr_d)
			Settings.EndAction = table.find({ "None", "Replay", "Return" }, __anlbr_d) and __anlbr_d or "None"
			if Settings.EndAction ~= "Replay" then
				Hub.Replay = nil
			end
			Hub.SaveSettings()
		end,
	})
	_olaavxnfnlzmg:Toggle({
		Title = "Auto Return For Rewards",
		Desc = "Go back to the lobby every N matches so rewards can be collected.",
		Value = Settings.AutoReturnEnabled == true,
		Callback = function(_0x6b3e17)
			Settings.AutoReturnEnabled = _0x6b3e17 == true
			if not Settings.AutoReturnEnabled then
				Settings.RewardHoldPending = false
				Settings.RewardHoldAt = 0
			elseif Settings.RewardCycle >= Hub.MatchLimit() then
				Settings.RewardCycle = 0
			end
			Hub.SaveSettings()
			Hub.UpdateMatchCounter()
		end,
	})
	_olaavxnfnlzmg:Slider({
		Title = "Matches Before Return",
		Step = 1,
		Value = { Min = 1, Max = 50, Default = math.clamp(math.floor(tonumber(Settings.AutoReturnAfter) or 5), 1, 50) },
		Callback = function(_0x1f0d82)
			Settings.AutoReturnAfter = math.clamp(math.floor(tonumber(_0x1f0d82) or 5), 1, 50)
			Hub.SaveSettings()
			Hub.UpdateMatchCounter()
		end,
	})
	Hub.Widgets.MatchCounter = _olaavxnfnlzmg:Paragraph({ Title = "Matches", Desc = "Auto return off | matches played: 0" })
	Hub.UpdateMatchCounter()
	_fycyufto:Section({ Title = "Macro State" })
	Hub.Widgets.Macro = _fycyufto:Paragraph({ Title = "State: Idle", Desc = "Ready to record or play back a macro." })
	Hub.Widgets.MacroRuntime = _fycyufto:Paragraph({ Title = "Live match", Desc = "Waiting for match data." })
	Hub.Widgets.MacroActions = _fycyufto:Paragraph({ Title = "Recorded actions: 0", Desc = "No macro actions loaded." })
	local _0x7757 = tostring(Settings.NewProfileName or "")
	_fycyufto:Input({
		Title = "Create Macro",
		Placeholder = "Macro name",
		Value = _0x7757,
		Callback = function(_icjlw_ummnkq)
			_0x7757 = Hub.SafeName(_icjlw_ummnkq)
			Settings.NewProfileName = _0x7757
			Hub.SaveSettings()
		end,
	})
	_fycyufto:Button({
		Title = "Create New Macro",
		Icon = "file-plus",
		Callback = function()
			if Hub.Playing or Hub.Recording then
				Hub.Notify("Stop the active macro first")
				return
			end
			local _Il11ll1I1I = Hub.SafeName(_0x7757)
			if _Il11ll1I1I == "" or _Il11ll1I1I:lower() == "settings" then
				Hub.Notify("Enter a valid macro name first")
				return
			end
			if Hub.FS and isfile(Hub.File(_Il11ll1I1I)) then
				Hub.Notify("That macro already exists")
				return
			end
			local _spqtsgfpdqzx = { Game = "CameraTD", Version = 1, Actions = {}, ActionCount = 0 }
			local _zpqmrrykhn, _0x0f4bd38 = Hub.Write(Hub.File(_Il11ll1I1I), _spqtsgfpdqzx)
			if not _zpqmrrykhn then
				Hub.Notify("Create failed: " .. tostring(_0x0f4bd38))
				return
			end
			Settings.Profile = _Il11ll1I1I
			Hub.SetProfileOwner(_Il11ll1I1I, LocalPlayer.UserId)
			Hub.LoadedProfile = _spqtsgfpdqzx
			Hub.RefreshProfiles()
			Hub.SaveSettings()
			Hub.SetStatus("Macro", _Il11ll1I1I .. " is ready to record")
		end,
	})
	local _11II11l1 = Hub.Profiles()
	Hub.Widgets.Profiles = _fycyufto:Dropdown({
		Title = "Select Macro",
		Values = _11II11l1,
		Value = Settings.Profile ~= "" and Settings.Profile or _11II11l1[1],
		Multi = false,
		Callback = function(_0xff6f)
			if Hub.Refreshing or _0xff6f == "(none)" then
				return
			end
			if Hub.Playing or Hub.Recording then
				Hub.Notify("Stop the active macro before changing profiles")
				return
			end
			local _ncayzfoq = Hub.SafeName(_0xff6f)
			local _0x0b6a = Hub.Read(Hub.File(_ncayzfoq))
			if not Hub.ValidProfile(_0x0b6a) then
				Hub.SetStatus("Macro", "Load failed: invalid macro")
				Hub.RefreshProfiles()
				return
			end
			Settings.Profile = _ncayzfoq
			Hub.LoadedProfile = _0x0b6a
			Hub.LearnProfileCosts(_0x0b6a)
			Hub.AutoPlayed = nil
			Hub.PlaybackCompleted = nil
			Hub.SaveSettings()
			Hub.SetStatus("Macro", "Loaded " .. _ncayzfoq .. " | " .. #_0x0b6a.Actions .. " actions")
		end,
	})
	_fycyufto:Button({
		Title = "Delete Selected Macro",
		Icon = "trash-2",
		Callback = function()
			local _rzomqncqvbq = Hub.SafeName(Settings.Profile)
			if _rzomqncqvbq == "" then
				Hub.Notify("Select a macro first")
				return
			end
			if Hub.Playing or Hub.Recording or Settings.AutoPlayback then
				Hub.Notify("Stop recording and Auto Playback before deleting a macro")
				return
			end
			local I11l1III1IIl = os.clock()
			if Hub.DeleteProfile ~= _rzomqncqvbq or I11l1III1IIl > (Hub.DeleteUntil or 0) then
				Hub.DeleteProfile = _rzomqncqvbq
				Hub.DeleteUntil = I11l1III1IIl + 5
				Hub.Notify("Click Delete Selected Macro again within 5 seconds to delete " .. _rzomqncqvbq)
				return
			end
			Hub.DeleteProfile = nil
			Hub.DeleteUntil = nil
			if not Hub.FS or type(delfile) ~= "function" then
				Hub.Notify("Executor filesystem deletion unavailable")
				return
			end
			local _0x76bc2bf1, _dpcdmdo = pcall(function()
				local _0x851c4637 = Hub.File(_rzomqncqvbq)
				if isfile(_0x851c4637) then
					writefile(_0x851c4637 .. ".bak", readfile(_0x851c4637))
					delfile(_0x851c4637)
				end
			end)
			if not _0x76bc2bf1 then
				Hub.Notify("Delete failed: " .. tostring(_dpcdmdo))
				return
			end
			Settings.Profile = ""
			Hub.LoadedProfile = nil
			for _0x26c8, _0xd5fa in ipairs(Hub.Profiles()) do
				if _0xd5fa ~= "(none)" then
					local _olmbbncki_ = Hub.Read(Hub.File(_0xd5fa))
					if Hub.ValidProfile(_olmbbncki_) then
						Settings.Profile = _0xd5fa
						Hub.LoadedProfile = _olmbbncki_
						Hub.LearnProfileCosts(_olmbbncki_)
						break
					end
				end
			end
			Hub.RefreshProfiles()
			Hub.SaveSettings()
			Hub.SetStatus("Macro", _rzomqncqvbq .. " deleted")
		end,
	})
	_fycyufto:Dropdown({
		Title = "Playback Mode",
		Desc = "Time: recorded timeline. Hybrid: wave + recorded timing. Money: current funds. All wait for server confirmation.",
		Values = { "Hybrid", "Time", "Money" },
		Value = Settings.PlaybackMode,
		Multi = false,
		Callback = function(_0xc8549)
			Settings.PlaybackMode = tostring(_0xc8549)
			Hub.SaveSettings()
		end,
	})
	Hub.Widgets.Record = _fycyufto:Toggle({
		Title = "Record",
		Value = false,
		Callback = function(_ll1l1l11Ill1l)
			if Hub.ChangingToggle then
				return
			end
			if _ll1l1l11Ill1l then
				if Hub.Playing then
					Hub.StopPlayback("Stopped to begin recording")
				end
				Hub.StartRecord()
				Hub.SetToggle("Record", Hub.Recording ~= nil)
			else
				Hub.StopRecord()
			end
			Hub.SaveSettings()
		end,
	})
	Hub.Widgets.Playback = _fycyufto:Toggle({
		Title = "Auto Playback Every Match",
		Value = Settings.AutoPlayback,
		Callback = function(_btqvnktjir)
			if Hub.ChangingToggle then
				return
			end
			Settings.AutoPlayback = _btqvnktjir == true
			if Settings.AutoPlayback then
				if Hub.Recording and not Hub.StopRecord() then
					Settings.AutoPlayback = false
					Hub.SetToggle("Playback", false)
					Hub.SaveSettings()
					return
				end
				Hub.AutoPlayed = nil
				Hub.PlaybackCompleted = nil
				Hub.Next.AutoPlayback = 0
				local l111I1IlIl1I, __rimvbwdrzi = Hub.StartPlayback()
				Hub.AutoPlayed = l111I1IlIl1I or __rimvbwdrzi ~= "wait" or nil
				if not l111I1IlIl1I and __rimvbwdrzi == "wait" then
					Hub.SetStatus("Macro", "Playback armed: waiting for match")
				end
			elseif Hub.Playing then
				Hub.StopPlayback("Stopped by user")
			end
			Hub.SaveSettings()
		end,
	})
	do
		local _0xeff83a4 = {
			Tab = _fycyufto,
			Owner = Hub,
			HTTP = HttpService,
			StateTables = { Hub, Settings },
			Games = { "CameraTD" },
			KindKey = "Kind",
			Kinds = {
				"Place",
				"Upgrade",
				"Sell",
				"Target",
				"Skip",
				"Speed",
				"Start",
				"AutoUpgrade",
				"Ability",
				"Relocate",
			},
			FS = function()
				return type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
			end,
			Busy = function()
				return Hub.Recording
					or Hub.Playing
					or Hub.RecordClosing
					or Hub.RecordStopping and Hub.Jobs and Hub.Head and Hub.Head <= #Hub.Jobs
					or Settings.AutoPlayback
			end,
			Clean = Hub.SafeName,
			Path = Hub.File,
			Load = function(_0xbf6e8a4)
				local _0xfc922 = Hub.Read(Hub.File(_0xbf6e8a4))
				if not Hub.ValidProfile(_0xfc922) then
					return false, "Invalid Camera TD macro"
				end
				Settings.Profile = _0xbf6e8a4
				Hub.LoadedProfile = _0xfc922
				Hub.LearnProfileCosts(_0xfc922)
				Hub.AutoPlayed = nil
				Hub.PlaybackCompleted = nil
				Hub.SaveSettings()
				Hub.SetStatus("Macro", "Loaded " .. _0xbf6e8a4)
				return true
			end,
			Notify = Hub.Notify,
			Refresh = function()
				Hub.RefreshProfiles()
			end,
			Validate = function(_0xfdef)
				return Hub.ValidProfile(_0xfdef), "Invalid Camera TD macro"
			end,
		}
		assert(
			type(_0xeff83a4.Load) == "function"
				and type(_0xeff83a4.Path) == "function"
				and type(_0xeff83a4.Clean) == "function",
			"Macro import adapter unavailable"
		)
		local I11IlllII1I = {}
		local function l1II1Il1l1I1I1(IIIlllIlI1II11)
			if type(IIIlllIlI1II11) ~= "string" then
				return nil, "Paste a direct file link."
			end
			local _hi_niekingpu = IIIlllIlI1II11:find("`", 1, true) ~= nil
			IIIlllIlI1II11 = IIIlllIlI1II11:gsub("`", ""):match("^%s*(.-)%s*$")
			if _hi_niekingpu then
				IIIlllIlI1II11 = IIIlllIlI1II11:gsub("^[jJ][sS][oO][nN]%s+", ""):match("^%s*(.-)%s*$")
			end
			if IIIlllIlI1II11 == "" then
				return nil, "Paste a direct file link."
			end
			local l1II1IlIIIl11 = true
			do
				if #IIIlllIlI1II11 > 4096 or IIIlllIlI1II11:find("[%s%c<>\\]") then
					return nil, "Paste one complete file link"
				end
				local I1l1IIl11I1I, _0xd273b4 = IIIlllIlI1II11:match("^https://([^/%?#]+)(/[^#]*)$")
				if
					not I1l1IIl11I1I
					or not (I1l1IIl11I1I:lower() == "cdn.discordapp.com" or I1l1IIl11I1I:lower() == "media.discordapp.net")
					or not _0xd273b4:match("^/attachments/%d+/%d+/[^%?#]+")
				then
					return nil, "Use the Discord file link, not a message or Copy Link page URL"
				end
				local l1IIllIIlll = type(request) == "function" and request
					or type(http_request) == "function" and http_request
					or type(syn) == "table" and type(syn.request) == "function" and syn.request
					or type(http) == "table" and type(http.request) == "function" and http.request
				local Il111IIIIIlll, _0x4bf1babc, _ooibxqjdkefa = pcall(function()
					if l1IIllIIlll then
						local _0x8ccd = l1IIllIIlll({
							Url = IIIlllIlI1II11,
							Method = "GET",
							Headers = { Accept = "application/json" },
							Redirect = false,
						})
						assert(type(_0x8ccd) == "table", "Invalid HTTP response")
						local _a_vghgeujqm = tonumber(_0x8ccd.StatusCode or _0x8ccd.Status)
						if _a_vghgeujqm == 403 or _a_vghgeujqm == 404 or _a_vghgeujqm == 410 then
							return nil, "Link expired - paste a fresh file link"
						end
						if _a_vghgeujqm and (_a_vghgeujqm < 200 or _a_vghgeujqm >= 300) then
							return nil, "Download failed (HTTP " .. _a_vghgeujqm .. ")"
						end
						return _0x8ccd.Body or _0x8ccd.body
					end
					return game:HttpGet(IIIlllIlI1II11)
				end)
				if not Il111IIIIIlll then
					local _llll111l11 = tostring(_0x4bf1babc):lower()
					if
						_llll111l11:find("expired", 1, true)
						or _llll111l11:match("%f[%d]403%f[%D]")
						or _llll111l11:match("%f[%d]404%f[%D]")
						or _llll111l11:match("%f[%d]410%f[%D]")
					then
						return nil, "Link expired - paste a fresh file link"
					end
					return nil, "Cannot download macro; check the link, network and executor HTTP support"
				end
				if type(_0x4bf1babc) ~= "string" or _0x4bf1babc == "" then
					return nil,
						_ooibxqjdkefa
							or "Link expired - paste a fresh file link"
				end
				IIIlllIlI1II11 = _0x4bf1babc
			end
			if #IIIlllIlI1II11 > 200 * 1024 then
				return nil, "Macro exceeds 200 KB"
			end
			IIIlllIlI1II11 = IIIlllIlI1II11:gsub("^﻿", "")
			return IIIlllIlI1II11, l1II1IlIIIl11
		end
		local function _0x2506cbe7()
			local _ksftqyei = {}
			for _hqllhth_, _0x58e993b4 in ipairs(_0xeff83a4.StateTables) do
				local _kmzvulofl = {}
				for _0x686150, lIlII1Ill1IllI in pairs(_0x58e993b4) do
					_kmzvulofl[_0x686150] = lIlII1Ill1IllI
				end
				_ksftqyei[#_ksftqyei + 1] = { State = _0x58e993b4, Copy = _kmzvulofl }
			end
			return function()
				for _cxqfjzqc, I1IlIlIIIIIll in ipairs(_ksftqyei) do
					for _ukjotrkqsu in pairs(I1IlIlIIIIIll.State) do
						I1IlIlIIIIIll.State[_ukjotrkqsu] = nil
					end
					for _nwlfmiyoso, _0x917ee9 in pairs(I1IlIlIIIIIll.Copy) do
						I1IlIlIIIIIll.State[_nwlfmiyoso] = _0x917ee9
					end
				end
			end
		end
		local function _lm_vcolr_qb(__drzlfez, _0x4fee5e8)
			assert(_0x4fee5e8 < 40, "Macro nesting is too deep")
			if type(__drzlfez) == "number" then
				assert(__drzlfez == __drzlfez and math.abs(__drzlfez) < math.huge, "Invalid macro number")
			end
			if type(__drzlfez) ~= "table" then
				return __drzlfez
			end
			local _meczxxa = {}
			for _0x671eb46, Il111l1l in pairs(__drzlfez) do
				local _kikpwbdtj = type(_0x671eb46) == "string"
					and (_0x671eb46:lower() == "owneruserid" or _0x671eb46:lower() == "ownerid")
				if not _kikpwbdtj then
					_meczxxa[_0x671eb46] = _lm_vcolr_qb(Il111l1l, _0x4fee5e8 + 1)
				end
			end
			return _meczxxa
		end
		function I11IlllII1I.Import(_1l1I1lIll1I, _oiv_yajlymht)
			if I11IlllII1I.Busy or I11IlllII1I.Fetching or _0xeff83a4.Busy() then
				return false, "Stop recording and Auto Playback before importing"
			end
			if not _0xeff83a4.FS() or type(delfile) ~= "function" then
				return false, "File read/write/delete APIs required"
			end
			I11IlllII1I.Fetching = true
			local lIII1l11111II, _mayxwzywgjp = l1II1Il1l1I1I1(_1l1I1lIll1I)
			I11IlllII1I.Fetching = false
			if not lIII1l11111II then
				return false, _mayxwzywgjp
			end
			if I11IlllII1I.Busy or _0xeff83a4.Busy() then
				return false, "Stop recording and Auto Playback before importing"
			end
			_1l1I1lIll1I = lIII1l11111II
			local Il11I1IIl1l, IllII1IIlI1 = pcall(_0xeff83a4.HTTP.JSONDecode, _0xeff83a4.HTTP, _1l1I1lIll1I)
			if not Il11I1IIl1l or type(IllII1IIlI1) ~= "table" then
				return false,
					_mayxwzywgjp and "Link did not return macro JSON; copy a fresh file link"
						or "Invalid JSON; paste the complete macro file"
			end
			if
				not table.find(_0xeff83a4.Games, IllII1IIlI1.Game)
				and not (_0xeff83a4.Legacy and _0xeff83a4.Legacy(IllII1IIlI1))
			then
				return false, "This macro belongs to another game"
			end
			if type(IllII1IIlI1.Actions) ~= "table" or #IllII1IIlI1.Actions == 0 or #IllII1IIlI1.Actions > 50000 then
				return false, "Invalid macro actions"
			end
			local _0xcfbf3 = 0
			for _cdehgci, _siozlzj in pairs(IllII1IIlI1.Actions) do
				_0xcfbf3 = _0xcfbf3 + 1
				if
					type(_cdehgci) ~= "number"
					or _cdehgci % 1 ~= 0
					or _cdehgci < 1
					or _cdehgci > #IllII1IIlI1.Actions
					or type(_siozlzj) ~= "table"
					or not table.find(_0xeff83a4.Kinds, _siozlzj[_0xeff83a4.KindKey])
				then
					return false, "Invalid macro action"
				end
				for _0xd8a29506, _0xf9d4 in ipairs({ "Time", "At", "Wave", "WaveAt", "WaveTime" }) do
					local _0x66004b = _siozlzj[_0xf9d4]
					if
						_0x66004b ~= nil
						and (
							type(_0x66004b) ~= "number"
							or _0x66004b ~= _0x66004b
							or _0x66004b < 0
							or _0x66004b == math.huge
						)
					then
						return false, "Invalid action " .. _0xf9d4
					end
				end
			end
			if _0xcfbf3 ~= #IllII1IIlI1.Actions then
				return false, "Macro actions must be a list"
			end
			Il11I1IIl1l, IllII1IIlI1 = pcall(_lm_vcolr_qb, IllII1IIlI1, 0)
			if not Il11I1IIl1l then
				return false, tostring(IllII1IIlI1)
			end
			if _0xeff83a4.Validate then
				local _0x8ec7, I1lI11lllI, I111ll1lIllII1 = pcall(_0xeff83a4.Validate, IllII1IIlI1)
				if not _0x8ec7 or not I1lI11lllI then
					return false, _0x8ec7 and (I111ll1lIllII1 or "Invalid macro data") or "Invalid macro data"
				end
			end
			_oiv_yajlymht = tostring(_oiv_yajlymht or ""):match("^%s*(.-)%s*$")
			if _oiv_yajlymht == "" then
				_oiv_yajlymht = type(IllII1IIlI1.Name) == "string" and IllII1IIlI1.Name
					or type(IllII1IIlI1.Profile) == "string" and IllII1IIlI1.Profile
					or "Imported Macro"
			end
			_oiv_yajlymht = _0xeff83a4.Clean(_oiv_yajlymht)
			local _0x45c9 = _oiv_yajlymht:lower()
			if
				_oiv_yajlymht == ""
				or _0x45c9 == "settings"
				or _0x45c9 == "hubconfig"
				or _0x45c9 == "playback_debug"
				or _0x45c9:match("_config$")
			then
				return false, "Enter another macro name"
			end
			local IlII11II = _0xeff83a4.Path(_oiv_yajlymht)
			if not IlII11II then
				return false, "Invalid macro name"
			end
			local _0xf756, llIIl1Il1 = pcall(isfile, IlII11II)
			if not _0xf756 then
				return false, "Cannot check existing macro files"
			end
			if llIIl1Il1 then
				return false, "Macro name already exists; choose another name"
			end
			local llll1I1IIIl = _0x2506cbe7()
			I11IlllII1I.Busy = true
			local _eveuuyaslri, _0x11727 = pcall(function()
				local _0x28cdd = _0xeff83a4.HTTP:JSONEncode(IllII1IIlI1)
				writefile(IlII11II .. ".pending", _0x28cdd)
				assert(readfile(IlII11II .. ".pending") == _0x28cdd, "Pending verification failed")
				assert(not isfile(IlII11II), "Macro name already exists")
				I11IlllII1I.Created = IlII11II
				writefile(IlII11II, _0x28cdd)
				assert(readfile(IlII11II) == _0x28cdd, "Save verification failed")
				local _0x5a0d3ee9, _iwxrl_an = _0xeff83a4.Load(_oiv_yajlymht)
				assert(_0x5a0d3ee9, _iwxrl_an or "Macro failed its game-specific validation")
			end)
			if not _eveuuyaslri then
				llll1I1IIIl()
				if I11IlllII1I.Created then
					pcall(delfile, I11IlllII1I.Created)
				end
				I11IlllII1I.Created = nil
				I11IlllII1I.Busy = false
				pcall(delfile, IlII11II .. ".pending")
				return false, "Import failed: " .. tostring(_0x11727)
			end
			I11IlllII1I.Created = nil
			I11IlllII1I.Busy = false
			pcall(delfile, IlII11II .. ".pending")
			return true, _oiv_yajlymht, #IllII1IIlI1.Actions
		end
		_0xeff83a4.Owner.MacroImport = I11IlllII1I
		_0xeff83a4.Tab:Section({ Title = "Import Macro" })
		local lIII1l1Il1, _dhywcftqsxz = "", ""
		local I11IlI1Il = _0xeff83a4.Tab:Input({
			Title = "Macro Name",
			Desc = "Enter Any Names You Want",
			Placeholder = "Imported Macro",
			Value = "",
			Callback = function(_dqsfhyegtgtq)
				lIII1l1Il1 = tostring(_dqsfhyegtgtq or "")
			end,
		})
		local _0xf017 = _0xeff83a4.Tab:Input({
			Title = "Macro Link",
			Desc = "Paste a direct macro file link",
			Type = "Textarea",
			ClearTextOnFocus = false,
			Placeholder = "https://cdn.discordapp.com/attachments/.../macro.json",
			Value = "",
			Callback = function(II1Il1IIII1l1l)
				_dhywcftqsxz = tostring(II1Il1IIII1l1l or "")
			end,
		})
		_0xeff83a4.Tab:Button({
			Title = "Import Macro",
			Icon = "download",
			Callback = function()
				local _II1lIIIIIlI1I, _fjszsxrwlsvu, _0xa6c220c0 = I11IlllII1I.Import(_dhywcftqsxz, lIII1l1Il1)
				if not _II1lIIIIIlI1I then
					_0xeff83a4.Notify(_fjszsxrwlsvu)
					return
				end
				lIII1l1Il1 = _fjszsxrwlsvu
				_dhywcftqsxz = ""
				I11IlI1Il:Set(_fjszsxrwlsvu)
				_0xf017:Set("")
				local _0x4a520f, I1l1I111 = pcall(_0xeff83a4.Refresh, _fjszsxrwlsvu)
				_0xeff83a4.Notify(
					"Imported "
						.. _fjszsxrwlsvu
						.. " ("
						.. tostring(_0xa6c220c0)
						.. " actions)"
						.. (not _0x4a520f and "; reopen Select Macro to refresh" or "")
				)
			end,
		})
	end
	_0x01626fe9:Section({ Title = "Auto Play" })
	Hub.Widgets.Auto = _0x01626fe9:Paragraph({ Title = "Auto Play State", Desc = "Auto Play is disabled." })
	_0x01626fe9:Toggle({
		Title = "Auto Place",
		Desc = "Automatically place towers. Waits for macro completion when Auto Playback is enabled.",
		Value = Settings.AutoPlace,
		Callback = function(_1Ill11l1lI)
			Settings.AutoPlace = _1Ill11l1lI == true
			Hub.SaveSettings()
		end,
	})
	_0x01626fe9:Toggle({
		Title = "Auto Upgrade",
		Desc = "Automatically upgrade towers. Waits for macro completion when Auto Playback is enabled.",
		Value = Settings.AutoUpgrade,
		Callback = function(_0x2e16178)
			Settings.AutoUpgrade = _0x2e16178 == true
			Hub.SaveSettings()
		end,
	})
	_0x01626fe9:Slider({
		Title = "Auto Play Delay",
		Step = 0.1,
		Value = { Min = 0.1, Max = 10, Default = Settings.AutoDelay },
		Callback = function(_lIlI1ll1I1l)
			Settings.AutoDelay = math.clamp(tonumber(_lIlI1ll1I1l) or 0.1, 0.1, 10)
			Hub.SaveSettings()
		end,
	})
	_0x01626fe9:Slider({
		Title = "Placement Range",
		Desc = "Position along the path: 0% at the entrance, 100% at the base.",
		Step = 1,
		Value = { Min = 0, Max = 100, Default = Settings.PlacementRange },
		Callback = function(I111llI1lI1I)
			Settings.PlacementRange = math.clamp(tonumber(I111llI1lI1I) or 0, 0, 100)
			Hub.Candidate = 0
			Hub.Auto.GridSerial = (Hub.Auto.GridSerial or 0) + 1
			Hub.Auto.NodeLayout = nil
			Hub.Auto.LastVisualAt = nil
			Hub.ClearAutoVisual()
			Hub.SaveSettings()
		end,
	})
	_0x01626fe9:Toggle({
		Title = "Show Placement Range",
		Value = Settings.ShowRange,
		Callback = function(_sb_wvrjl)
			Settings.ShowRange = _sb_wvrjl == true
			Hub.Auto.LastVisualAt = nil
			if not Settings.ShowRange then
				Hub.ClearAutoVisual()
			end
			Hub.SaveSettings()
		end,
	})
	_11l1lI111:Section({ Title = "Discord Webhook" })
	_11l1lI111:Input({
		Title = "Webhook URL",
		Placeholder = "https://discord.com/api/webhooks/...",
		Value = Settings.WebhookURL,
		Callback = function(_uiv_mygic)
			Settings.WebhookURL = tostring(_uiv_mygic or ""):match("^%s*(.-)%s*$")
			Hub.SaveSettings()
		end,
	})
	_11l1lI111:Toggle({
		Title = "Enable Webhook",
		Value = Settings.WebhookEnabled,
		Callback = function(_0xc5ee77)
			Settings.WebhookEnabled = _0xc5ee77 == true
			Hub.SaveSettings()
		end,
	})
	_11l1lI111:Toggle({
		Title = "Notify On Match End",
		Value = Settings.WebhookMatchEnd,
		Callback = function(_0xe4cd398)
			Settings.WebhookMatchEnd = _0xe4cd398 == true
			Hub.SaveSettings()
		end,
	})
	_11l1lI111:Toggle({
		Title = "Notify On Summon",
		Value = Settings.WebhookSummon,
		Callback = function(_0x982cbbc)
			Settings.WebhookSummon = _0x982cbbc == true
			Hub.SaveSettings()
		end,
	})
	_11l1lI111:Input({
		Title = "Discord User ID",
		Desc = "Ping this user for Godly summons.",
		Placeholder = "Your Discord user ID",
		Value = Settings.WebhookUserID,
		Callback = function(_ycedkrck)
			local _0x58cd284 = tostring(_ycedkrck or ""):match("^%s*<@!?(%d+)>%s*$")
				or tostring(_ycedkrck or ""):match("^%s*(%d+)%s*$")
				or ""
			Settings.WebhookUserID = #_0x58cd284 >= 15 and #_0x58cd284 <= 22 and _0x58cd284 or ""
			Hub.SaveSettings()
		end,
	})
	_11l1lI111:Button({
		Title = "Send Test Webhook",
		Icon = "send",
		Callback = function()
			task.spawn(function()
				local _yngwooz, _0xce4a3d19 = Hub.SendWebhook(
					"Webhook Test",
					"Camera TD Hub webhook is working.",
					5763719,
					{ Hub.AccountTotalsField() }
				)
				Hub.WebhookStatus(_yngwooz, _0xce4a3d19)
				Hub.Notify(_yngwooz and "Test message sent" or "Webhook failed: " .. tostring(_0xce4a3d19))
			end)
		end,
	})
	lII11l1lI:Section({ Title = "Automation" })
	lII11l1lI:Toggle({
		Title = "Auto Execute",
		Desc = "Automatically reload the hub after teleporting.",
		Value = Settings.AutoExecute,
		Callback = function(_0xbdd4)
			Settings.AutoExecute = _0xbdd4 == true
			Hub.SaveSettings()
			if Settings.AutoExecute then
				Hub.QueueTeleport()
			end
		end,
	})
	lII11l1lI:Toggle({
		Title = "PlaceAnywhere (ONLY ON PATH NOT STACK)",
		Desc = "Enable additional tower placement locations where supported by the game.",
		Value = Settings.ClosePlacement,
		Callback = function(_iilneufmim)
			Settings.ClosePlacement = _iilneufmim == true
			Hub.SetClosePlacement(Settings.ClosePlacement)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Section({ Title = "Free Placement" })
	lII11l1lI:Toggle({
		Title = "Unlock Placement",
		Desc = "Removes the game's own spot checks: on the path, on the edge, or straight into another troop. The server still decides.",
		Value = Settings.UnlockPlacement,
		Callback = function(_0xunl)
			Settings.UnlockPlacement = _0xunl == true
			Hub.SetPlacementUnlock(Settings.UnlockPlacement)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Toggle({
		Title = "Ignore Tower Limits",
		Desc = "Drops the 15 tower cap and every per-troop placement limit on the client.",
		Value = Settings.IgnoreLimits,
		Callback = function(_0xlim)
			Settings.IgnoreLimits = _0xlim == true
			Hub.SetPlacementLimits(Settings.IgnoreLimits)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Toggle({
		Title = "Allow Overlap",
		Desc = "Dense Pack also tries spots that overlap a standing troop. The server rejects most of them.",
		Value = Settings.AllowOverlap,
		Callback = function(_0xov)
			Settings.AllowOverlap = _0xov == true
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Dropdown({
		Title = "Placement Troop",
		Desc = "Which equipped troop the two buttons below place.",
		Values = Hub.PlacementUnitNames(),
		Value = Settings.PlacementUnit ~= "" and Settings.PlacementUnit or nil,
		Multi = false,
		Callback = function(_0xpick)
			Settings.PlacementUnit = tostring(_0xpick)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Slider({
		Title = "Pack Count",
		Desc = "How many troops Dense Pack tries to fit around the cursor.",
		Step = 1,
		Value = { Min = 1, Max = 40, Default = Settings.PackCount },
		Callback = function(_0xn)
			Settings.PackCount = math.clamp(math.floor(tonumber(_0xn) or 10), 1, 40)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Button({
		Title = "Place Troop At Cursor",
		Icon = "check",
		Callback = function()
			Hub.PlaceAtCursor()
		end,
	})
	lII11l1lI:Button({
		Title = "Dense Pack Around Cursor",
		Icon = "check",
		Callback = function()
			Hub.DensePack()
		end,
	})
	Hub.Widgets.Placement = lII11l1lI:Paragraph({
		Title = "Placement State",
		Desc = "Point at the map and use the buttons above.",
	})
	lII11l1lI:Section({ Title = "Auto Claim" })
	lII11l1lI:Paragraph({
		Title = "Event Claims",
		Desc = "Event pass tiers and Turkey missions moved to the Event tab.",
	})
	lII11l1lI:Toggle({
		Title = "Auto Claim Daily Quests",
		Desc = "Claims finished Daily and Weekly quests and the bonus for completing a whole set.",
		Value = Settings.AutoClaimQuest,
		Callback = function(_0x3161dfa3)
			Settings.AutoClaimQuest = _0x3161dfa3 == true
			Hub.Next.Quest = nil
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Button({
		Title = "Claim Ready Quests Now",
		Icon = "check",
		Callback = function()
			Hub.Next.Quest = nil
			Hub.RewardClaims = {}
			Hub.QuestSetTried = {}
			Hub.QuestStep(true)
		end,
	})
	do
		local l1IllIlI1llI, _l11IIll111, _0xbfada4de = Hub, Settings, LocalPlayer
		local __lkrutnl = type(getgenv) == "function" and getgenv() or _G
		local lIllIl11II = "__krendelHideUser_Camera_TD_Hub"
		local l1I1llIlIllIII = __lkrutnl[lIllIl11II]
		if l1I1llIlIllIII and type(l1I1llIlIllIII.Destroy) == "function" then
			pcall(l1I1llIlIllIII.Destroy)
		end
		local _0xdb909a = { Alive = true, Enabled = false, Saved = {}, Generation = 0 }
		l1IllIlI1llI.HideUserController = _0xdb909a
		__lkrutnl[lIllIl11II] = _0xdb909a
		_0xdb909a.ImageSaved = {}
		_0xdb909a.ImageWatches = {}
		_0xdb909a.ImageConnections = {}
		local function _1Il111llI()
			for _0xe0a0caf, IlIl11I1l11I in ipairs(_0xdb909a.ImageConnections) do
				pcall(IlIl11I1l11I.Disconnect, IlIl11I1l11I)
			end
			for _rpkwnwwxl, _lI1IIl1II in pairs(_0xdb909a.ImageWatches) do
				for ll11l1111l1l, _dojjfsejl_ in ipairs(_lI1IIl1II) do
					pcall(_dojjfsejl_.Disconnect, _dojjfsejl_)
				end
			end
			_0xdb909a.ImageConnections = {}
			_0xdb909a.ImageWatches = {}
			for _pbvh_ner, _jmoeqmpckwkex in pairs(_0xdb909a.ImageSaved) do
				pcall(function()
					_pbvh_ner.ImageTransparency = _jmoeqmpckwkex
				end)
			end
			_0xdb909a.ImageSaved = {}
		end
		local function _0xab0ccee(_wodvhox)
			local _0x55c37 = _0xdb909a.PlayerNames or {}
			local _0x02c00 = _wodvhox.Parent
			for _0xc5450e9a = 1, 2 do
				if not _0x02c00 then
					break
				end
				if _0x55c37[_0x02c00.Name] then
					return true
				end
				for II1lll11II, _yusapsexe in ipairs(_0x02c00:GetChildren()) do
					if _yusapsexe:IsA("TextLabel") or _yusapsexe:IsA("TextButton") then
						local _ubjkixj = _yusapsexe.Name:lower():gsub("[^%a]", "")
						if
							_ubjkixj == "username"
							or _ubjkixj == "displayname"
							or _ubjkixj == "playername"
							or _ubjkixj == "name"
							or _ubjkixj == "namelabel"
						then
							local l1ll11l11I1I = tostring(_yusapsexe.Text):gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
							if _0x55c37[l1ll11l11I1I] or _l11IIll111.HideName and l1ll11l11I1I == "Player" then
								return true
							end
						end
					end
				end
				_0x02c00 = _0x02c00.Parent
			end
			return false
		end
		local function _11Il11ll1lll(_qeujwkh)
			local _0x0c6cf = ""
			pcall(function()
				_0x0c6cf = tostring(_qeujwkh.Image):lower()
			end)
			if
				_0x0c6cf:find("rbxthumb://", 1, true)
				and (_0x0c6cf:find("type=avatar", 1, true) or _0x0c6cf:find("type=headshot", 1, true))
			then
				return true
			end
			if
				_0x0c6cf:find("headshot%-thumbnail")
				or _0x0c6cf:find("avatar%-thumbnail")
				or _0x0c6cf:find("avatar%.ashx")
				or _0x0c6cf:find("headshot%.ashx")
				or _0x0c6cf:find("thumbnails.roblox.com/v1/users/", 1, true)
			then
				return true
			end
			local _swyhsnoumvhm = _qeujwkh.Name:lower():gsub("[^%a]", "")
			if
				_swyhsnoumvhm:find("avatar", 1, true)
				or _swyhsnoumvhm:find("headshot", 1, true)
				or _swyhsnoumvhm:find("portrait", 1, true)
				or _swyhsnoumvhm == "playericon"
				or _swyhsnoumvhm == "playerimage"
				or _swyhsnoumvhm == "profilepicture"
			then
				return true
			end
			return _0xab0ccee(_qeujwkh)
		end
		local function _0x66c323()
			_1Il111llI()
			if not _0xdb909a.Alive or not _0xdb909a.Enabled then
				return
			end
			_0xdb909a.PlayerNames = {}
			local function _oiezbwyqsb(_0xf917)
				if _0xf917.Name then
					_0xdb909a.PlayerNames[_0xf917.Name] = true
				end
				if _0xf917.DisplayName then
					_0xdb909a.PlayerNames[_0xf917.DisplayName] = true
				end
				if _0xf917.UserId then
					_0xdb909a.PlayerNames[tostring(_0xf917.UserId)] = true
				end
			end
			_oiezbwyqsb(_0xbfada4de)
			local _fhdbdnehlrt
			pcall(function()
				_fhdbdnehlrt = game:GetService("Players")
				for _0x85692, _IIl11l1I in ipairs(_fhdbdnehlrt:GetPlayers()) do
					_oiezbwyqsb(_IIl11l1I)
				end
			end)
			local _0x0e21a44c = setmetatable({}, { __mode = "k" })
			local function _gulfuciqoalx(_0x97da)
				if not _0xdb909a.Alive or not _0xdb909a.Enabled or _0x0e21a44c[_0x97da] then
					return
				end
				if not (_0x97da:IsA("ImageLabel") or _0x97da:IsA("ImageButton") or _0x97da:IsA("ViewportFrame")) then
					return
				end
				local IllIIl11 = _11Il11ll1lll(_0x97da)
				if IllIIl11 then
					if _0xdb909a.ImageSaved[_0x97da] == nil then
						_0xdb909a.ImageSaved[_0x97da] = _0x97da.ImageTransparency
					end
					_0x0e21a44c[_0x97da] = true
					_0x97da.ImageTransparency = 1
					_0x0e21a44c[_0x97da] = nil
				elseif _0xdb909a.ImageSaved[_0x97da] ~= nil then
					local _IlllIllI = _0xdb909a.ImageSaved[_0x97da]
					_0xdb909a.ImageSaved[_0x97da] = nil
					_0x0e21a44c[_0x97da] = true
					_0x97da.ImageTransparency = _IlllIllI
					_0x0e21a44c[_0x97da] = nil
				end
			end
			local function _0x814c(_rqxggndho_zba)
				local _IIlIll1l1Ill = _rqxggndho_zba.Parent
				if not _IIlIll1l1Ill then
					return
				end
				for IlIllI11I in pairs(_0xdb909a.ImageWatches) do
					if
						IlIllI11I.Parent == _IIlIll1l1Ill
						or IlIllI11I.Parent and IlIllI11I.Parent.Parent == _IIlIll1l1Ill
					then
						pcall(_gulfuciqoalx, IlIllI11I)
					end
				end
			end
			local function _xthzsiq(lIlll111l11I)
				if _0xdb909a.ImageWatches[lIlll111l11I] then
					pcall(_gulfuciqoalx, lIlll111l11I)
					return
				end
				local _vcixkyi_n = lIlll111l11I:IsA("ImageLabel")
					or lIlll111l11I:IsA("ImageButton")
					or lIlll111l11I:IsA("ViewportFrame")
				local _0x18523560 = lIlll111l11I.Name:lower():gsub("[^%a]", "")
				local _0xe2792dd2 = (lIlll111l11I:IsA("TextLabel") or lIlll111l11I:IsA("TextButton"))
					and (
						_0x18523560 == "username"
						or _0x18523560 == "displayname"
						or _0x18523560 == "playername"
						or _0x18523560 == "name"
						or _0x18523560 == "namelabel"
					)
				if not _vcixkyi_n and not _0xe2792dd2 then
					return
				end
				local l11lI1lIIIIlI1 = {}
				_0xdb909a.ImageWatches[lIlll111l11I] = l11lI1lIIIIlI1
				local function _0x9aed8cc(_lIl11Il1, _0x2c9f)
					local _0x32e89, _l1ll11lIlIllI = pcall(function()
						return lIlll111l11I:GetPropertyChangedSignal(_lIl11Il1):Connect(_0x2c9f)
					end)
					if _0x32e89 then
						l11lI1lIIIIlI1[#l11lI1lIIIIlI1 + 1] = _l1ll11lIlIllI
					end
				end
				if _vcixkyi_n then
					_0x9aed8cc("Image", function()
						pcall(_gulfuciqoalx, lIlll111l11I)
					end)
					_0x9aed8cc("Name", function()
						pcall(_gulfuciqoalx, lIlll111l11I)
					end)
					if lIlll111l11I.AncestryChanged then
						l11lI1lIIIIlI1[#l11lI1lIIIIlI1 + 1] = lIlll111l11I.AncestryChanged:Connect(function()
							pcall(_gulfuciqoalx, lIlll111l11I)
						end)
					end
					_0x9aed8cc("ImageTransparency", function()
						if _0x0e21a44c[lIlll111l11I] or not _0xdb909a.Enabled then
							return
						end
						if _0xdb909a.ImageSaved[lIlll111l11I] ~= nil then
							_0xdb909a.ImageSaved[lIlll111l11I] = lIlll111l11I.ImageTransparency
						end
						pcall(_gulfuciqoalx, lIlll111l11I)
					end)
					pcall(_gulfuciqoalx, lIlll111l11I)
				else
					_0x9aed8cc("Text", function()
						_0x814c(lIlll111l11I)
					end)
					_0x814c(lIlll111l11I)
				end
				if lIlll111l11I.Destroying then
					l11lI1lIIIIlI1[#l11lI1lIIIIlI1 + 1] = lIlll111l11I.Destroying:Connect(function()
						for _0x914b969c, _0x565748 in ipairs(l11lI1lIIIIlI1) do
							pcall(_0x565748.Disconnect, _0x565748)
						end
						_0xdb909a.ImageWatches[lIlll111l11I] = nil
						_0xdb909a.ImageSaved[lIlll111l11I] = nil
					end)
				end
			end
			local _0x948e = {}
			pcall(function()
				local _ktsgucmhltk = _0xbfada4de:FindFirstChildOfClass("PlayerGui")
				if _ktsgucmhltk then
					_0x948e[#_0x948e + 1] = _ktsgucmhltk
				end
			end)
			for _ytbcrfqwray, _0x7facd in ipairs({ "CoreGui", "Workspace" }) do
				pcall(function()
					_0x948e[#_0x948e + 1] = game:GetService(_0x7facd)
				end)
			end
			local function _rveytweklmo(II1Ill1l)
				if II1Ill1l.DescendantAdded then
					_0xdb909a.ImageConnections[#_0xdb909a.ImageConnections + 1] = II1Ill1l.DescendantAdded:Connect(
						function(_0x55e152d7)
							task.defer(function()
								if _0xdb909a.Alive and _0xdb909a.Enabled then
									pcall(_xthzsiq, _0x55e152d7)
								end
							end)
						end
					)
				end
				local _zb_xtbeiu, _nykzpseittx = pcall(II1Ill1l.GetDescendants, II1Ill1l)
				if _zb_xtbeiu then
					for _uljkhakyxhskm, _0xf700ae in ipairs(_nykzpseittx) do
						pcall(_xthzsiq, _0xf700ae)
					end
				end
			end
			for llIIIl1I1I1, _eajrphix_cx in ipairs(_0x948e) do
				_rveytweklmo(_eajrphix_cx)
			end
			if _0xbfada4de.ChildAdded then
				_0xdb909a.ImageConnections[#_0xdb909a.ImageConnections + 1] = _0xbfada4de.ChildAdded:Connect(
					function(_0x416cdcbe)
						if _0xdb909a.Alive and _0xdb909a.Enabled and _0x416cdcbe:IsA("PlayerGui") then
							_rveytweklmo(_0x416cdcbe)
						end
					end
				)
			end
			if _fhdbdnehlrt and _fhdbdnehlrt.PlayerAdded then
				_0xdb909a.ImageConnections[#_0xdb909a.ImageConnections + 1] = _fhdbdnehlrt.PlayerAdded:Connect(
					function(IlI11l11lIll)
						_oiezbwyqsb(IlI11l11lIll)
						for _pucprss in pairs(_0xdb909a.ImageWatches) do
							pcall(_gulfuciqoalx, _pucprss)
						end
					end
				)
			end
		end
		local function I1IllllIll()
			for _0x53c2, I1IIll1I in pairs(_0xdb909a.Saved) do
				for _llll111111, _0x11d7 in pairs(I1IIll1I) do
					pcall(function()
						_0x53c2[_llll111111] = _0x11d7
					end)
				end
			end
			_0xdb909a.Saved = {}
		end
		local function _1l11lI1II1ll(_0xed71)
			_0xdb909a.Generation = _0xdb909a.Generation + 1
			local _0xfa6d = _0xdb909a.Generation
			if _0xdb909a.Descendants then
				_0xdb909a.Descendants:Disconnect()
				_0xdb909a.Descendants = nil
			end
			I1IllllIll()
			_0xdb909a.Character = _0xed71
			if not _0xdb909a.Alive or not _0xdb909a.Enabled or not _0xed71 then
				return
			end
			local _fpdqgzja = Color3.fromRGB(255, 0, 0)
			local function _0x15c7ff4(_0x3a96)
				if _0xdb909a.Saved[_0x3a96] or not _0x3a96:IsDescendantOf(_0xed71) then
					return
				end
				local Il11lIIl111I
				if
					_0x3a96:IsA("Accessory")
					or _0x3a96:IsA("Shirt")
					or _0x3a96:IsA("Pants")
					or _0x3a96:IsA("ShirtGraphic")
					or _0x3a96:IsA("CharacterMesh")
				then
					Il11lIIl111I = { Parent = false }
				elseif _0x3a96:IsA("BasePart") and _0x3a96.Parent == _0xed71 and _0x3a96.Name ~= "HumanoidRootPart" then
					Il11lIIl111I = { Color = _fpdqgzja }
					if _0x3a96:IsA("MeshPart") then
						Il11lIIl111I.TextureID = ""
					end
				elseif _0x3a96:IsA("BodyColors") then
					Il11lIIl111I = {}
					for _hdspaqi, _ll1IIl1l in ipairs({
						"HeadColor3",
						"TorsoColor3",
						"LeftArmColor3",
						"RightArmColor3",
						"LeftLegColor3",
						"RightLegColor3",
					}) do
						Il11lIIl111I[_ll1IIl1l] = _fpdqgzja
					end
				elseif _0x3a96:IsA("SpecialMesh") and _0x3a96.Parent and _0x3a96.Parent.Parent == _0xed71 then
					Il11lIIl111I = { TextureId = "" }
				elseif _0x3a96:IsA("SurfaceAppearance") and _0x3a96.Parent and _0x3a96.Parent.Parent == _0xed71 then
					Il11lIIl111I = { Parent = false }
				end
				if Il11lIIl111I then
					local Ill1l111I111I = {}
					_0xdb909a.Saved[_0x3a96] = Ill1l111I111I
					for ll1IlllII11lll, _0xe987d9c in pairs(Il11lIIl111I) do
						pcall(function()
							Ill1l111I111I[ll1IlllII11lll] = _0x3a96[ll1IlllII11lll]
							if ll1IlllII11lll == "Parent" then
								_0x3a96.Parent = nil
							else
								_0x3a96[ll1IlllII11lll] = _0xe987d9c
							end
						end)
					end
				end
			end
			_0xdb909a.Descendants = _0xed71.DescendantAdded:Connect(function(l1IlIlIIlI)
				task.defer(function()
					if _0xdb909a.Alive and _0xdb909a.Enabled and _0xfa6d == _0xdb909a.Generation then
						pcall(_0x15c7ff4, l1IlIlIIlI)
					end
				end)
			end)
			for _0xcc3109, lIIIIII1l in ipairs(_0xed71:GetDescendants()) do
				pcall(_0x15c7ff4, lIIIIII1l)
			end
		end
		function _0xdb909a.Set(_wkpahmpcyq_hl)
			if not _0xdb909a.Alive then
				return
			end
			_wkpahmpcyq_hl = _wkpahmpcyq_hl == true
			_l11IIll111.HideUser = _wkpahmpcyq_hl
			if
				_0xdb909a.Enabled == _wkpahmpcyq_hl
				and (not _wkpahmpcyq_hl or _0xdb909a.Character == _0xbfada4de.Character)
			then
				return
			end
			_0xdb909a.Enabled = _wkpahmpcyq_hl
			_1l11lI1II1ll(_wkpahmpcyq_hl and _0xbfada4de.Character or nil)
			_0x66c323()
		end
		function _0xdb909a.Destroy()
			if not _0xdb909a.Alive then
				return
			end
			_0xdb909a.Alive = false
			_0xdb909a.Enabled = false
			_1l11lI1II1ll(nil)
			_1Il111llI()
			if _0xdb909a.Respawn then
				_0xdb909a.Respawn:Disconnect()
				_0xdb909a.Respawn = nil
			end
			if __lkrutnl[lIllIl11II] == _0xdb909a then
				__lkrutnl[lIllIl11II] = nil
			end
		end
		_0xdb909a.Respawn = _0xbfada4de.CharacterAdded:Connect(function(_0xb115f)
			if _0xdb909a.Alive and _0xdb909a.Enabled then
				_1l11lI1II1ll(_0xb115f)
			end
		end)
		function l1IllIlI1llI.SetHideUser(Il1IlIl1I1)
			_0xdb909a.Set(Il1IlIl1I1)
		end
		if IlllIIl1 and type(IlllIIl1.OnDestroy) == "function" then
			pcall(function()
				IlllIIl1:OnDestroy(_0xdb909a.Destroy)
			end)
		end
		_0xdb909a.Set(_l11IIll111.HideUser)
	end
	do
		local function _0xeefa5()
			local _ukwitodqr, lIll1lI1lI, lIl1I1Il111, _dxbiuzd, _0x14061, _pvyxstihc
			local function _0xee59e5c(_v_mm__yo)
				return Vector3.new(_v_mm__yo.X, 0, _v_mm__yo.Z)
			end
			local function _0x551871cc()
				_ukwitodqr, lIll1lI1lI, lIl1I1Il111, _dxbiuzd, _0x14061, _pvyxstihc = nil, nil, nil, nil, nil, nil
			end
			local function _0xd4fe(_0x401247, _0x3c4b1, _ll1llI1)
				local _ttgsgbbbe = _0x401247.SeatPart
				local __gylfcyrfs_xe = _ttgsgbbbe ~= nil or _0x401247.Sit
				if _ukwitodqr ~= _0x3c4b1 then
					_0x551871cc()
				end
				if __gylfcyrfs_xe then
					local _0x84c2be = os.clock()
					if not _ukwitodqr then
						_ukwitodqr, lIll1lI1lI, _dxbiuzd, _pvyxstihc =
							_0x3c4b1, _ttgsgbbbe and _ttgsgbbbe.Position or _0x3c4b1.Position, _0x84c2be + 2, 0
					end
					if _0x84c2be >= _dxbiuzd then
						_0x551871cc()
						return false
					end
					if not _0x14061 or _0x84c2be >= _0x14061 then
						_0x14061 = _0x84c2be + 0.35
						_0x401247.Sit = false
						_0x401247.Jump = true
						_0x401247:ChangeState(Enum.HumanoidStateType.Jumping)
					end
					lIl1I1Il111 = nil
					return true
				end
				if not _ukwitodqr then
					return false
				end
				local _0x00a7 = os.clock()
				if not lIl1I1Il111 then
					local _0xf1c07 = game:GetService("Workspace")
					local _0xb2a514 = RaycastParams.new()
					_0xb2a514.FilterType = Enum.RaycastFilterType.Exclude
					_0xb2a514.FilterDescendantsInstances = { _0x401247.Parent }
					_0xb2a514.RespectCanCollide = true
					local lIIIIIIIl = _0xee59e5c(_0x3c4b1.CFrame.LookVector)
					if lIIIIIIIl.Magnitude < 0.1 then
						lIIIIIIIl = Vector3.new(0, 0, 1)
					end
					lIIIIIIIl = lIIIIIIIl.Unit
					local _wguohtdy = Vector3.new(-lIIIIIIIl.Z, 0, lIIIIIIIl.X)
					local IllI1l1IIlI = {
						lIIIIIIIl,
						_wguohtdy,
						_wguohtdy * -1,
						lIIIIIIIl * -1,
						(lIIIIIIIl + _wguohtdy).Unit,
						(lIIIIIIIl - _wguohtdy).Unit,
						(_wguohtdy - lIIIIIIIl).Unit,
						(lIIIIIIIl + _wguohtdy).Unit * -1,
					}
					for _llIl11I = 0, #IllI1l1IIlI - 1 do
						local _mnfnelrjd = IllI1l1IIlI[(_pvyxstihc + _llIl11I) % #IllI1l1IIlI + 1]
						local _n_lpjiaczvkof = _mnfnelrjd * 10
						local _0x69ea13c6 = _0x3c4b1.Position + _n_lpjiaczvkof
						local lII1I1II11 =
							_0xf1c07:Raycast(_0x69ea13c6 + Vector3.new(0, 2, 0), Vector3.new(0, -10, 0), _0xb2a514)
						if
							lII1I1II11
							and lII1I1II11.Normal.Y >= 0.6
							and not lII1I1II11.Instance:IsA("Seat")
							and not lII1I1II11.Instance:IsA("VehicleSeat")
							and _0xee59e5c(_0x69ea13c6 - lIll1lI1lI).Magnitude >= 8
							and not _0xf1c07:Raycast(_0x3c4b1.Position, _n_lpjiaczvkof, _0xb2a514)
						then
							lIl1I1Il111, _dxbiuzd, _pvyxstihc = _0x69ea13c6, _0x00a7 + 1.1, _pvyxstihc + _llIl11I + 1
							break
						end
					end
					if not lIl1I1Il111 then
						_0x551871cc()
						return false
					end
				end
				local _0x4e2436 = _0xee59e5c(lIl1I1Il111 - _0x3c4b1.Position)
				if _0x4e2436.Magnitude <= 2 then
					_0x551871cc()
					return false, true
				end
				if _0x00a7 >= _dxbiuzd then
					if _pvyxstihc < 8 then
						lIl1I1Il111 = nil
						return true
					end
					_0x551871cc()
					return false, true
				end
				if _ll1llI1 then
					_0x401247:Move(_0x4e2436.Unit, false)
				else
					_0x401247:MoveTo(lIl1I1Il111)
				end
				return true
			end
			return _0xd4fe, _0x551871cc
		end
		local function _vargoxwxjeq(_hhqbwrpkqick)
			local _0x881682 = { Alive = true, Enabled = false, Phase = 1, Turns = 0 }
			local _vfarrvu, _0x685d = _0xeefa5()
			function _0x881682.Stop()
				_0x685d()
				local _rpgtmgubc = _0x881682.Humanoid
				_0x881682.Humanoid, _0x881682.Root, _0x881682.Center, _0x881682.Direction = nil, nil, nil, nil
				if _rpgtmgubc and _rpgtmgubc.Parent then
					_rpgtmgubc:Move(Vector3.new(0, 0, 0), false)
				end
			end
			local _ll1l1IIIl
			function _0x881682.Step(__lhka_o)
				if not _0x881682.Alive or not _hhqbwrpkqick.Alive() then
					_0x881682.Destroy()
					return
				end
				if not _0x881682.Enabled or not _hhqbwrpkqick.Allowed() then
					_0x881682.Stop()
					return
				end
				local Ill111I111l = _hhqbwrpkqick.Player.Character
				local _0xae58 = Ill111I111l and Ill111I111l:FindFirstChildOfClass("Humanoid")
				local _daaxviux = Ill111I111l and Ill111I111l:FindFirstChild("HumanoidRootPart")
				if not _0xae58 or not _daaxviux or _0xae58.Health <= 0 then
					_0x881682.Stop()
					return
				end
				if _0x881682.Root ~= _daaxviux then
					_0x881682.Stop()
					_0x881682.Root, _0x881682.Humanoid, _0x881682.Center = _daaxviux, _0xae58, _daaxviux.Position
					_0x881682.Phase, _0x881682.Turns, _0x881682.Point = 1, 0, 1
				end
				local _rtjnhtfvebaai, _afn_aqq = _vfarrvu(_0xae58, _daaxviux, true)
				if _rtjnhtfvebaai then
					return
				end
				if _afn_aqq then
					_0x881682.Center, _0x881682.Direction, _0x881682.LastPosition = _daaxviux.Position, nil, nil
					_0x881682.Phase, _0x881682.Turns, _0x881682.Point = 1, 0, 1
				end
				_ll1l1IIIl = _ll1l1IIIl
					or {
						{
							{ 5, 0 },
							{ 3.54, 3.54 },
							{ 0, 5 },
							{ -3.54, 3.54 },
							{ -5, 0 },
							{ -3.54, -3.54 },
							{ 0, -5 },
							{ 3.54, -3.54 },
						},
						{ { -4, -4 }, { 4, -2 }, { -4, 0 }, { 4, 2 }, { -4, 4 }, { 4, 2 }, { -4, 0 }, { 4, -2 } },
						{ { 0, 0 }, { 3.54, 3 }, { 5, 0 }, { 3.54, -3 }, { 0, 0 }, { -3.54, 3 }, { -5, 0 }, {
							-3.54,
							-3,
						} },
						{ { 4, 4 }, { -4, 4 }, { -4, -4 }, { 4, -4 } },
					}
				local _0x6ab0a53f = _ll1l1IIIl[_0x881682.Phase]
				local function _0x7c6a0f32()
					local _ruucbezaivxz = _0x6ab0a53f[_0x881682.Point]
					return _0x881682.Center + Vector3.new(_ruucbezaivxz[1], 0, _ruucbezaivxz[2])
				end
				local lIlIl1IIl = _0x7c6a0f32()
				local _yrxfhioeyq = lIlIl1IIl - _daaxviux.Position
				_yrxfhioeyq = Vector3.new(_yrxfhioeyq.X, 0, _yrxfhioeyq.Z)
				if _yrxfhioeyq.Magnitude < 1.6 then
					_0x881682.Point = _0x881682.Point + 1
					if _0x881682.Point > #_0x6ab0a53f then
						_0x881682.Point, _0x881682.Turns = 1, _0x881682.Turns + 1
						if _0x881682.Turns >= 2 then
							_0x881682.Phase, _0x881682.Turns = _0x881682.Phase % 4 + 1, 0
						end
						_0x6ab0a53f = _ll1l1IIIl[_0x881682.Phase]
					end
					lIlIl1IIl = _0x7c6a0f32()
					_yrxfhioeyq = lIlIl1IIl - _daaxviux.Position
					_yrxfhioeyq = Vector3.new(_yrxfhioeyq.X, 0, _yrxfhioeyq.Z)
				end
				local _zhbryp_d = _yrxfhioeyq.Magnitude > 0.1 and _yrxfhioeyq.Unit or Vector3.new(0, 0, 0)
				local _mxd_abz = math.min(1, __lhka_o * 12)
				local _xleyxzrm = _0x881682.Direction and _0x881682.Direction:Lerp(_zhbryp_d, _mxd_abz) or _zhbryp_d
				_0x881682.Direction = _xleyxzrm
				if _xleyxzrm.Magnitude > 0.1 then
					_xleyxzrm = _xleyxzrm.Unit
				end
				_0xae58:Move(_xleyxzrm, false)
				if not _0x881682.LastPosition or (_daaxviux.Position - _0x881682.LastPosition).Magnitude > 0.5 then
					_0x881682.LastPosition, _0x881682.StuckAt = _daaxviux.Position, os.clock()
				elseif os.clock() - _0x881682.StuckAt > 3 then
					_0x881682.Point = _0x881682.Point % #_0x6ab0a53f + 1
					_0x881682.StuckAt = os.clock()
				end
			end
			function _0x881682.Set(lllIlI1lII1II)
				_0x881682.Enabled = lllIlI1lII1II == true
				_hhqbwrpkqick.Save(_0x881682.Enabled)
				if not _0x881682.Enabled then
					_0x881682.Stop()
					if _0x881682.Bound then
						game:GetService("RunService"):UnbindFromRenderStep(_hhqbwrpkqick.Key)
						_0x881682.Bound = nil
					end
				elseif not _0x881682.Bound then
					_0x881682.Bound = true
					game:GetService("RunService"):BindToRenderStep(_hhqbwrpkqick.Key, 201, _0x881682.Step)
				end
			end
			function _0x881682.Destroy()
				if not _0x881682.Alive then
					return
				end
				_0x881682.Alive = false
				_0x881682.Stop()
				if _0x881682.Bound then
					game:GetService("RunService"):UnbindFromRenderStep(_hhqbwrpkqick.Key)
					_0x881682.Bound = nil
				end
			end
			return _0x881682
		end
		local _I1lIllI1lII = {
			Key = "krendelMoveAround_cameraman",
			Owner = Hub,
			Player = LocalPlayer,
			Tab = lII11l1lI,
			Window = IlllIIl1,
			Enabled = Settings.MoveAround,
			Alive = function()
				return Hub.Running
			end,
			Allowed = function()
				return game.PlaceId == Hub.MatchId and not Hub.FinalSeen and not Hub.Recording and not Hub.Teleporting
			end,
			Save = function(_teitzfn)
				Settings.MoveAround = _teitzfn
				Hub.SaveSettings()
			end,
		}
		local IIlllI1lIlII1l = _I1lIllI1lII.Owner.MoveAroundController
		if IIlllI1lIlII1l then
			IIlllI1lIlII1l.Destroy()
		end
		local _ymfjginoc = _vargoxwxjeq(_I1lIllI1lII)
		_I1lIllI1lII.Owner.MoveAroundController = _ymfjginoc
		local _0xbbb8 = _I1lIllI1lII.Owner.Destroy
		if type(_0xbbb8) == "function" then
			_I1lIllI1lII.Owner.Destroy = function(...)
				_ymfjginoc.Destroy()
				return _0xbbb8(...)
			end
		end
		if _I1lIllI1lII.AddToggle then
			_I1lIllI1lII.AddToggle(_ymfjginoc.Set, _I1lIllI1lII.Enabled == true)
		else
			_I1lIllI1lII.Tab:Toggle({
				Title = "Move Around",
				Value = _I1lIllI1lII.Enabled == true,
				Callback = function(_0xd3b83)
					_ymfjginoc.Set(_0xd3b83)
				end,
			})
		end
		if _I1lIllI1lII.Enabled == true then
			_ymfjginoc.Set(true)
		end
	end
	lII11l1lI:Section({ Title = "Privacy" })
	lII11l1lI:Toggle({
		Title = "Hide Name",
		Desc = "Hide your name in character tags, tower details, and the player list.",
		Value = Settings.HideName,
		Callback = function(_0xed03e)
			Hub.SetHideName(_0xed03e)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Toggle({
		Title = "Hide User",
		Desc = "Red body, face only. Local view.",
		Value = Settings.HideUser,
		Callback = function(_k_xjrljhq)
			Hub.SetHideUser(_k_xjrljhq)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Section({ Title = "Performance" })
	lII11l1lI:Toggle({
		Title = "Turn Off Game Notification",
		Desc = "Hide game notifications, including waves, speed, skip and farm donations.",
		Value = Settings.HideGameNotifications,
		Callback = function(_gijtauvlci__k)
			Settings.HideGameNotifications = _gijtauvlci__k == true
			Hub.SetGameNotificationsHidden(Settings.HideGameNotifications)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Toggle({
		Title = "FPS Boost",
		Desc = "Reduce visual effects to improve performance.",
		Value = Settings.FPSBoost,
		Callback = function(_0x94f674)
			Settings.FPSBoost = _0x94f674 == true
			Hub.FPS(Settings.FPSBoost)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Dropdown({
		Title = "Remove Visual Method",
		Values = { "Normal", "Full (For Afk)" },
		Value = Settings.VisualMethod,
		Callback = function(_fltcl_w)
			Settings.VisualMethod = _fltcl_w == "Full (For Afk)" and _fltcl_w or "Normal"
			if Settings.RemoveVisuals then
				Hub.SetRemoveVisuals(true)
			end
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Toggle({
		Title = "Remove Visual",
		Desc = "Normal keeps units and HP. Full hides combat visuals.",
		Value = Settings.RemoveVisuals,
		Callback = function(llllllI1l1I1l)
			Settings.RemoveVisuals = llllllI1l1I1l == true
			Hub.SetRemoveVisuals(Settings.RemoveVisuals)
			Hub.SaveSettings()
		end,
	})
	lII11l1lI:Section({ Title = "Anti-AFK" })
	lII11l1lI:Toggle({
		Title = "Anti-AFK",
		Value = Settings.AntiAFK,
		Callback = function(_0x4f01)
			Settings.AntiAFK = _0x4f01 == true
			Hub.SaveSettings()
		end,
	})
end)
Hub.LoadTimes.UISeconds = os.clock() - Hub.LoadTimes.StartedAt
_1llIII1lll.UIControlsReady = os.clock()
Environment.__CameraTDBoot.Loading = false
if not l11ll111l1 then
	Hub.Notify("UI initialization failed: " .. tostring(_0x6b12))
	Hub.Destroy()
	return
end
task.delay(0.5, function()
	if not Hub.Running then
		return
	end
	local II1IlllllI1 = os.clock()
	local _wsbkrtm = pcall(Hub.Hydrate, true)
	Hub.LoadTimes.HydrateSeconds = os.clock() - II1IlllllI1
	Hub.LoadTimes.HydrateOK = _wsbkrtm
end)
Hub.SaveSettings()
Hub.Connect(LocalPlayer.CharacterAdded, Hub.BindHiddenNameCharacter)
Hub.SetHideName(Settings.HideName)
Hub.SetGameNotificationsHidden(Settings.HideGameNotifications)
_1llIII1lll.PrivacyReady = os.clock()
Hub.Connect(LocalPlayer.Idled, function()
	if not Settings.AntiAFK then
		return
	end
	local _wlcdb_flpz_uh = game:GetService("VirtualUser")
	local _l1I1IIl = pcall(function()
		_wlcdb_flpz_uh:CaptureController()
		_wlcdb_flpz_uh:ClickButton2(Vector2.new(0, 0))
	end)
	if not _l1I1IIl then
		Hub.Notify("Anti-AFK VirtualUser input unavailable in this executor")
	end
end)
Hub.Connect(Workspace.DescendantAdded, function(IIll1lI1l)
	if Settings.FPSBoost then
		Hub.QueueFPSObject(IIll1lI1l)
	end
end)
Hub.Connect(Lighting.DescendantAdded, function(_0xfa9e3)
	if Settings.FPSBoost then
		Hub.QueueFPSObject(_0xfa9e3)
	end
end)
do
	local function _sghzxuhepx_(_mgywilamxo)
		local _wpqfzkozgccjs = _mgywilamxo.Player
		local _vdnclhp = _mgywilamxo.Lobby
		local _x_fwcjxsqundq, _0x29bf = game.PlaceId, game.JobId
		local l111lIIl11 = game:GetService("TeleportService")
		local _tinoudabin = {}
		local ll1Ill111II = { 2, 8, 18 }
		local _IlI11IlllllI1, _1Ill111II1l1, lI11lIIIIIl1ll
		local _sfhihfziqufi
		local _0xa42174d = -math.huge
		function _tinoudabin.Busy()
			return _1Ill111II1l1 ~= nil
		end
		function _tinoudabin.Watch(_lbytfglpmp)
			local _0x2d199 = _mgywilamxo.ReplayKey and _mgywilamxo.ReplayKey()
			_lbytfglpmp = _lbytfglpmp or _0x2d199
			if
				_lbytfglpmp == nil
				or _0x2d199 ~= _lbytfglpmp
				or _IlI11IlllllI1 and _IlI11IlllllI1.Key == _lbytfglpmp
			then
				return
			end
			_IlI11IlllllI1 = { Key = _lbytfglpmp, Deadline = os.clock() + (_mgywilamxo.ReplayTimeout or 35) }
			return _IlI11IlllllI1
		end
		function _tinoudabin.Rejected(_0xcc8d1744)
			if _IlI11IlllllI1 == _0xcc8d1744 then
				_IlI11IlllllI1 = nil
			end
		end
		function _tinoudabin.Request(_bfbslenpeya_, _ejzsnjsjdqu)
			if _1Ill111II1l1 or not _mgywilamxo.Alive() then
				return
			end
			if _mgywilamxo.LegacyPending and _mgywilamxo.LegacyPending() then
				return
			end
			if game.PlaceId == _vdnclhp and not _mgywilamxo.SamePlace then
				return
			end
			_1Ill111II1l1 =
				{ Reason = _bfbslenpeya_, ReplayKey = _ejzsnjsjdqu, Attempts = 0, NextAt = os.clock() + ll1Ill111II[1] }
			warn("[krendel Hub] " .. _bfbslenpeya_ .. ". Returning to lobby.")
		end
		local function IlII11ll1(_0x82e5)
			if not _mgywilamxo.Alive() then
				return
			end
			if _1Ill111II1l1 and _1Ill111II1l1.Waiting and _0x82e5 and _0x82e5 ~= _vdnclhp then
				return
			end
			local _0x3084ca0 = os.clock()
			if _0x3084ca0 - _0xa42174d < 1 then
				return
			end
			_0xa42174d = _0x3084ca0
			lI11lIIIIIl1ll = nil
			if _1Ill111II1l1 and _1Ill111II1l1.Waiting then
				_1Ill111II1l1.Waiting = nil
				_1Ill111II1l1.NextAt = _0x3084ca0 + (ll1Ill111II[_1Ill111II1l1.Attempts + 1] or 0)
			elseif not _mgywilamxo.AutoRejoin or _mgywilamxo.AutoRejoin() then
				local _lI11Il11l = _IlI11IlllllI1 and _IlI11IlllllI1.Key
				_tinoudabin.Request("Roblox teleport failed", _lI11Il11l)
			end
		end
		local function _0xf737381(l1Il1l11III1)
			local _0x5cb3 = type(l1Il1l11III1) == "string" and l1Il1l11III1:lower() or ""
			if _0x5cb3 == _sfhihfziqufi then
				return
			end
			_sfhihfziqufi = _0x5cb3
			if
				_0x5cb3:find("teleport", 1, true)
				and (_0x5cb3:find("fail", 1, true) or _0x5cb3:find("error", 1, true) or _0x5cb3:find("unable", 1, true))
			then
				IlII11ll1()
			end
		end
		function _tinoudabin.Step()
			if game.PlaceId ~= _x_fwcjxsqundq or game.JobId ~= _0x29bf then
				_IlI11IlllllI1, _1Ill111II1l1, lI11lIIIIIl1ll = nil, nil, nil
				return
			end
			local I11lI111I1I1l1 = os.clock()
			if lI11lIIIIIl1ll and I11lI111I1I1l1 >= lI11lIIIIIl1ll then
				lI11lIIIIIl1ll = nil
			end
			local _0x15ecb = (_IlI11IlllllI1 or _1Ill111II1l1 and _1Ill111II1l1.ReplayKey ~= nil)
				and _mgywilamxo.ReplayKey()
			if _IlI11IlllllI1 and _IlI11IlllllI1.Key ~= _0x15ecb then
				_IlI11IlllllI1 = nil
			end
			if _1Ill111II1l1 and _1Ill111II1l1.ReplayKey ~= nil and _1Ill111II1l1.ReplayKey ~= _0x15ecb then
				_1Ill111II1l1 = nil
			end
			if _IlI11IlllllI1 and not lI11lIIIIIl1ll and I11lI111I1I1l1 >= _IlI11IlllllI1.Deadline then
				_tinoudabin.Request("Replay sent but the match did not restart", _IlI11IlllllI1.Key)
			end
			if not _1Ill111II1l1 or lI11lIIIIIl1ll then
				return
			end
			if _1Ill111II1l1.Waiting then
				if I11lI111I1I1l1 < _1Ill111II1l1.Waiting then
					return
				end
				_1Ill111II1l1.Waiting = nil
				_1Ill111II1l1.NextAt = I11lI111I1I1l1 + (ll1Ill111II[_1Ill111II1l1.Attempts + 1] or 0)
			end
			if I11lI111I1I1l1 < _1Ill111II1l1.NextAt or _1Ill111II1l1.Exhausted then
				return
			end
			if _1Ill111II1l1.Attempts >= #ll1Ill111II then
				_1Ill111II1l1.Exhausted = true
				warn("[krendel Hub] Lobby teleport unconfirmed after 3 attempts.")
				return
			end
			local _kdryuej = _1Ill111II1l1
			_kdryuej.Attempts = _kdryuej.Attempts + 1
			_kdryuej.Waiting = I11lI111I1I1l1 + 25
			if _mgywilamxo.BeforeTeleport then
				pcall(_mgywilamxo.BeforeTeleport)
			end
			if _1Ill111II1l1 ~= _kdryuej or not _mgywilamxo.Alive() then
				return
			end
			if _kdryuej.ReplayKey ~= nil and _mgywilamxo.ReplayKey() ~= _kdryuej.ReplayKey then
				_1Ill111II1l1 = nil
				return
			end
			local _nc_kdjrzzj = pcall(l111lIIl11.Teleport, l111lIIl11, _vdnclhp, _wpqfzkozgccjs)
			if not _nc_kdjrzzj and _1Ill111II1l1 == _kdryuej and _kdryuej.Waiting then
				_kdryuej.Waiting = nil
				_kdryuej.NextAt = os.clock() + (ll1Ill111II[_kdryuej.Attempts + 1] or 0)
			end
		end
		_mgywilamxo.Connect(
			l111lIIl11.TeleportInitFailed,
			function(_mqwalncfkbxm, _sfjgbzepinpod, _sfjgbzepinpod, _gma_nsuqk)
				if _mqwalncfkbxm == _wpqfzkozgccjs then
					IlII11ll1(_gma_nsuqk)
				end
			end
		)
		_mgywilamxo.Connect(_wpqfzkozgccjs.OnTeleport, function(_0x91ce5dc, IlIIIIll1III)
			if _0x91ce5dc == Enum.TeleportState.Failed then
				IlII11ll1(IlIIIIll1III)
			elseif _0x91ce5dc == Enum.TeleportState.Started or _0x91ce5dc == Enum.TeleportState.InProgress then
				lI11lIIIIIl1ll = lI11lIIIIIl1ll or os.clock() + 25
			end
		end)
		pcall(function()
			local _0x86ce = game:GetService("GuiService")
			_mgywilamxo.Connect(_0x86ce.ErrorMessageChanged, _0xf737381)
			_0xf737381(_0x86ce:GetErrorMessage())
		end)
		task.spawn(function()
			while _mgywilamxo.Alive() and game.PlaceId == _x_fwcjxsqundq and game.JobId == _0x29bf do
				_tinoudabin.Step()
				task.wait(0.25)
			end
		end)
		return _tinoudabin
	end
	Hub.Recovery = _sghzxuhepx_({
		Player = LocalPlayer,
		Lobby = Hub.LobbyId,
		Connect = Hub.Connect,
		Alive = function()
			return Hub.Running
		end,
		BeforeTeleport = function()
			Hub.SaveSettings()
			Hub.QueueTeleport()
		end,
		ReplayKey = function()
			if Settings.EndAction == "Replay" then
				return Hub.FinalSeen and (Hub.RoundId or 0) or nil
			end
		end,
		ReplayTimeout = 100,
	})
end
Hub.Connect(LocalPlayer.OnTeleport, function(_0x04cd1)
	if _0x04cd1 == Enum.TeleportState.Started then
		Hub.QueueTeleport()
	end
	local ll111IIIll1l = Hub.Replay
	if not ll111IIIll1l then
		return
	end
	Hub.ReplayLog("teleport", { State = tostring(_0x04cd1) })
	if _0x04cd1 == Enum.TeleportState.Started or _0x04cd1 == Enum.TeleportState.InProgress then
		ll111IIIll1l.TeleportUntil = ll111IIIll1l.TeleportUntil or os.clock() + 25
	elseif _0x04cd1 == Enum.TeleportState.Failed then
		ll111IIIll1l.TeleportUntil = nil
	end
end)
Hub.Connect(game:GetService("TeleportService").TeleportInitFailed, function(ll1lll1I11l)
	if ll1lll1I11l == LocalPlayer and Hub.Replay then
		Hub.Replay.TeleportUntil = nil
	end
end)
local II11lIlIl = pcall(function()
	Hub.Window:OnDestroy(Hub.Destroy)
end)
if Settings.FPSBoost then
	Hub.FPS(true)
end
Hub.SetRemoveVisuals(Settings.RemoveVisuals)
_1llIII1lll.FPSReady = os.clock()
Hub.QueueTeleport()
Hub.SetClosePlacement(Settings.ClosePlacement)
Hub.SetPlacementUnlock(Settings.UnlockPlacement)
Hub.SetPlacementLimits(Settings.IgnoreLimits)
_1llIII1lll.PlacementReady = os.clock()
local _kz_fciqlqmfd, _0x773289 = pcall(Hub.StartRejoin)
if not _kz_fciqlqmfd then
	Hub.Notify("Auto Rejoin unavailable: " .. tostring(_0x773289))
end
_1llIII1lll.RejoinReady = os.clock()
task.spawn(function()
	while Hub.Running do
		local l111IIIl1lI1l, Il1III1l1ll1ll = pcall(Hub.LobbyStep)
		if not l111IIIl1lI1l then
			Hub.SetStatus("Lobby", tostring(Il1III1l1ll1ll))
		end
		task.wait(1)
	end
end)
task.spawn(function()
	while Hub.Running do
		if Settings.AutoSummon and game.PlaceId == Hub.LobbyId and not Hub.Teleporting then
			local _oxnttxoshf_, IIl1lllI1l1, _0xd2e4c = pcall(Hub.SummonOnce, Settings.SummonAmount)
			Hub.SetStatus("Summon", _oxnttxoshf_ and tostring(_0xd2e4c) or "Summon failed: " .. tostring(IIl1lllI1l1))
		end
		task.wait(Settings.AutoSummon and Settings.SummonDelay or 0.5)
	end
end)
task.spawn(function()
	while Hub.Running do
		local lI1lI1I1l1I, _zu_qqbh = pcall(function()
			Hub.BindRemotes()
			if Hub.Close.Enabled then
				Hub.CloseRefresh()
			end
			local _jttbpjzkzu = os.clock()
			Hub.TradingReturnStep(_jttbpjzkzu)
			Hub.SoloGuard()
			Hub.DeadMatchStep(_jttbpjzkzu)
			local _0xe6108a7 = Hub.Final()
			Hub.RoundStep(_0xe6108a7)
			Hub.RefreshModifiers()
			local _iajqdmuv = Hub.Active()
			local _0xeae1a42 = Hub.WebhookStep(_0xe6108a7, _iajqdmuv)
			local lII1IIIIIlI111 = Hub.Wave()
			local l1I1llI11l1l = Hub.GUI("Stats/Wave")
			Hub.SetStatus(
				"Match",
				(l1I1llI11l1l and l1I1llI11l1l.Text or "Lobby")
					.. " | Cash: "
					.. Hub.Cash()
					.. " | Owned: "
					.. #Hub.Owned()
			)
			Hub.SetStatus(
				"MacroRuntime",
				(l1I1llI11l1l and l1I1llI11l1l.Text or "Lobby")
					.. " | "
					.. Settings.PlaybackMode
					.. " | Cash: "
					.. Hub.Cash()
			)
			local I111I11I = Hub.Recording
			local _azigbftzvjf = I111I11I and #I111I11I.Profile.Actions
				or Hub.LoadedProfile and #Hub.LoadedProfile.Actions
				or 0
			pcall(function()
				if Hub.Widgets.Macro then
					local __zeppss_yxfit = I111I11I and "State: Recording"
						or Hub.Playing and "State: Playback"
						or Hub.PlaybackFailure and "State: Playback stopped"
						or Settings.AutoPlayback and "State: Playback armed"
						or "State: Idle"
					if Hub.LastMacroTitle ~= __zeppss_yxfit then
						Hub.Widgets.Macro:SetTitle(__zeppss_yxfit)
						Hub.LastMacroTitle = __zeppss_yxfit
					end
				end
				if Hub.Widgets.MacroActions and Hub.LastMacroCount ~= _azigbftzvjf then
					Hub.Widgets.MacroActions:SetTitle("Recorded actions: " .. _azigbftzvjf)
					Hub.LastMacroCount = _azigbftzvjf
				end
			end)
			local _0x73e1 = ""
			if Hub.Playing and Hub.LastManualSkip then
				_0x73e1 = string.format(
					" | manual skip w%d +%.0fs",
					Hub.LastManualSkip.Wave,
					Hub.LastManualSkip.Gained
				)
			end
			Hub.SetStatus(
				"MacroActions",
				(I111I11I and "Recorded actions: " .. #I111I11I.Profile.Actions
					or Hub.Playing and string.format("Playback: %d/%d", Hub.PlaybackIndex or 0, Hub.PlaybackTotal or 0)
					or string.format(
						"Selected macro: %s | %d actions",
						Settings.Profile ~= "" and Settings.Profile or "(none)",
						Hub.LoadedProfile and #Hub.LoadedProfile.Actions or 0
					)) .. _0x73e1
			)
			if
				Settings.AutoDifficulty
				and not Hub.SoloReturning
				and game.PlaceId == Hub.MatchId
				and Hub.Visible(Hub.DifficultyVoteButton())
				and _jttbpjzkzu >= (Hub.Next.Vote or 0)
			then
				Hub.Next.Vote = _jttbpjzkzu + 2
				Hub.Fire("ModeVote", Hub.DifficultyId())
			end
			if _0xe6108a7 then
				if Hub.Recording then
					Hub.StopRecord()
				end
				if Hub.Playing then
					Hub.StopPlayback("Match ended")
				end
				Hub.EndMatchStep(_0xeae1a42)
			end
			Hub.AutoPlaybackStep(_iajqdmuv, _jttbpjzkzu)
			Hub.LastWave = lII1IIIIIlI111
			Hub.Visual()
		end)
		if not lI1lI1I1l1I then
			Hub.SetStatus("Match", "State update error: " .. tostring(_zu_qqbh))
		end
		task.wait(0.3)
	end
end)
task.spawn(function()
	while Hub.Running do
		local IlllIllI11, _0x73162 = pcall(Hub.AutoStep)
		if not IlllIllI11 then
			Hub.SetStatus("Auto", "Auto Play error: " .. tostring(_0x73162))
		end
		task.wait(0.1 / Hub.Speed.Value)
	end
end)
task.spawn(function()
	while Hub.Running do
		local _0xdfaad, I1I11I1Il1 = pcall(Hub.SellFarmStep)
		if not _0xdfaad and os.clock() >= (Hub.Next.FarmSellError or 0) then
			Hub.Next.FarmSellError = os.clock() + 10
			Hub.SetStatus("FarmSell", "Farm sale error: " .. tostring(I1I11I1Il1))
		end
		task.wait(0.1)
	end
end)
task.spawn(function()
	while Hub.Running do
		local __xqshg_of, _1ll1I1l = pcall(Hub.SkipStep)
		if not __xqshg_of and os.clock() >= (Hub.Next.SkipError or 0) then
			Hub.Next.SkipError = os.clock() + 10
			warn("[Camera TD Hub] Auto Skip: " .. tostring(_1ll1I1l))
		end
		task.wait(0.25)
	end
end)
task.spawn(function()
	while Hub.Running do
		local __cliobyjd_zf, _0xc7c74d37 = pcall(Hub.SpeedStep)
		if not __cliobyjd_zf then
			Hub.SetStatus("Speed", "Speed update failed: " .. tostring(_0xc7c74d37))
		end
		task.wait(0.25)
	end
end)
task.spawn(function()
	while Hub.Running do
		local _eo_tcvwkmliks, _dfuqxeoksyn = pcall(Hub.QuestStep)
		if not _eo_tcvwkmliks then
			Hub.SetStatus("Quest", "Quest update failed: " .. tostring(_dfuqxeoksyn))
		end
		if Settings.AutoClaimPassQuest then
			local _i_mxobh, _0x3900d944 = pcall(Hub.PassQuestStep)
			if not _i_mxobh then
				Hub.SetStatus("Event", "Mission update failed: " .. tostring(_0x3900d944))
			end
		end
		if Settings.AutoClaimBattlepass then
			local _zndhsmtkkic, _uui_pryi_we = pcall(Hub.BattlepassStep)
			if not _zndhsmtkkic then
				Hub.SetStatus("Event", "Event pass update failed: " .. tostring(_uui_pryi_we))
			end
		end
		pcall(Hub.EventVisual)
		if Settings.AutoBuyCrate or Settings.AutoOpenCrate or Hub.CratePending then
			local IIIl111I1I111, I1l111lII1Il = pcall(Hub.CrateStep)
			if not IIIl111I1I111 then
				Hub.SetStatus("Crates", "Crate update failed: " .. tostring(I1l111lII1Il))
			end
		end
		task.wait(1)
	end
end)
Hub.AssertBrand()
Hub.Notify("Camera TD Hub loaded | " .. Attribution.ToggleHint)
task.spawn(function()
	while Hub.Running do
		Hub.AssertBrand()
		task.wait(1)
	end
end)
_1llIII1lll.HubReady = os.clock()

-- ==== market values: цены с vaultedvaluesx, бейджи, калькулятор трейда ====
;(function()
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
		local n = walkGui(g, 0)
		DB.lastBadges = n
		return n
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
	if Settings then
		if Settings.ValueBadges == false then
			CFG.badges = false
		end
		if Settings.ValueCalc == false then
			CFG.calc = false
		end
		-- авто-трейдер: по умолчанию выключен и всегда сначала вхолостую
		CFG.auto = Settings.AutoTrader == true
		CFG.dryRun = Settings.AutoLive ~= true
		CFG.mode = tostring(Settings.AutoMode or "pct")
		CFG.minPercent = tonumber(Settings.AutoMinPercent) or 0
		CFG.minValue = tonumber(Settings.AutoMinValue) or 0
		CFG.minGems = tonumber(Settings.AutoMinGems) or 0
		CFG.autoDecline = Settings.AutoDecline == true
		CFG.strictUnknown = Settings.AutoStrictUnknown == true
		CFG.verifyStrict = Settings.VerifyStrict ~= false
		-- охота идёт вместе с auto: отдельного выключателя и настроек нет
		CFG.huntGems = math.max(0, tonumber(Settings.AutoGiveGems) or 0)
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


		-- строка состояния для вкладки Values
		local function statusLine()
			local bits = { tostring(DB.status) }
			if DB.lastBadges then
				bits[#bits + 1] = "badges " .. tostring(DB.lastBadges)
			end
			return table.concat(bits, "  |  ")
		end

		task.spawn(function()
			while not CFG.dead do
				task.wait(2)
				local w = Hub and Hub.Widgets
				if w and w.ValuesState then
					pcall(function()
						w.ValuesState:SetDesc(statusLine())
					end)
				end
				if w and w.HuntState then
					pcall(function()
						local h = Hunt
						local bits
						if not CFG.auto then
							bits = { "off" }
						else
							bits = { tostring(h.state) }
							if h.target then
								bits[#bits + 1] = "target " .. tostring(h.target)
							end
							bits[#bits + 1] = "sent " .. tostring(h.reqCount)
							bits[#bits + 1] = "gave " .. tostring(math.floor(h.putValue or 0)) .. "V"
							if (h.waitLeft or 0) > 0 then
								bits[#bits + 1] = "next in " .. tostring(h.waitLeft) .. "s"
							end
							if h.lastErr ~= "" then
								bits[#bits + 1] = h.lastErr
							end
						end
						w.HuntState:SetDesc(table.concat(bits, "  |  "))
					end)
				end
				if w and w.ValuesLookup then
					pcall(function()
						local tm = tradeMenu()
						local desc
						if tm and isShown(tm) then
							local yv, yg, yn, yt = sideSum(offerItems(tm, "YourItemsOffer"))
							local tv, tg, tn, tt = sideSum(offerItems(tm, "PlayerItemsOffer"))
							desc = string.format(
								"Trade: you V %s G %s (%d/%d)  |  them V %s G %s (%d/%d)",
								fmt(yv), fmt(yg), yn, yt, fmt(tv), fmt(tg), tn, tt
							)
						else
							desc = "Inventory/trade cards priced: " .. tostring(DB.lastBadges or 0)
						end
						if CFG.auto then
							desc = desc .. string.format(
								"\nAuto %s: %s  |  mode %s, V %s, G %s",
								tostring(Auto.decision),
								tostring(Auto.msg),
								tostring(CFG.mode),
								sgn(math.floor(Auto.diffV or 0)),
								sgn(math.floor(Auto.diffG or 0))
							)
						end
						w.ValuesLookup:SetDesc(desc)
					end)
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
end)()
