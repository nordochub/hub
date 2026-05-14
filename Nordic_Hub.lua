-- Anti-Cheat Bypasser
do
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local originalInfo = clonefunction(debug.info)
    local hookActive = false
    local function applyHook()
        if hookActive then return end
        hookActive = true
        hookfunction(debug.info, newcclosure(function(...)
            if not checkcaller() then
                local src = originalInfo(2, "s")
                if src and src:find("Synchronizer") then
                    return "ReplicatedStorage.Packages.Module"
                end
            end
            return originalInfo(...)
        end))
    end
    applyHook()
    task.spawn(function()
        while task.wait(1) do
            local test = debug.info(2, "s")
            if test == nil or originalInfo(2, "s") == test then
                hookActive = false
                applyHook()
            end
        end
    end)
    print('ez')
end
task.spawn(function()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local ACtable = {
        game:GetService("Players").LocalPlayer.PlayerScripts:FindFirstChild("QuitsAntiCheatChecker"),
        game:GetService("Players").LocalPlayer.PlayerScripts:FindFirstChild("QuitsAntiCheatLocal"),
        game:GetService("StarterPlayer").StarterPlayerScripts:FindFirstChild("QuitsAntiCheatChecker"),
        game:GetService("StarterPlayer").StarterPlayerScripts:FindFirstChild("QuitsAntiCheatLocal"),
    }
    for _, v in ACtable do
        v:Destroy()
    end
end)
-------------------------
local allowedPlaces = {109983668079237, 99606176102979}
if not table.find(allowedPlaces, game.PlaceId) then
	warn("Wrong Script, This only Works in SAB i am angy")
	return
end
_G.Svc = {
	Players = game:GetService("Players"),
	RunService = game:GetService("RunService"),
	UserInputService = game:GetService("UserInputService"),
	TweenService = game:GetService("TweenService"),
	ReplicatedStorage = game:GetService("ReplicatedStorage"),
	HttpService = game:GetService("HttpService"),
	TeleportService = game:GetService("TeleportService"),
	Workspace = game:GetService("Workspace"),
	GuiService = game:GetService("GuiService"),
	CoreGui = game:GetService("CoreGui"),
	StarterGui = game:GetService("StarterGui"),
	PathfindingService = game:GetService("PathfindingService"),
	VirtualInputManager = game:GetService("VirtualInputManager"),
	Lighting = game:GetService("Lighting")
}
local Players, RunService, TweenService, ReplicatedStorage, HttpService = _G.Svc.Players, _G.Svc.RunService, _G.Svc.TweenService, _G.Svc.ReplicatedStorage, _G.Svc.HttpService
local UserInputService, Workspace, CoreGui, StarterGui = _G.Svc.UserInputService, _G.Svc.Workspace, _G.Svc.CoreGui, _G.Svc.StarterGui
local Lighting = _G.Svc.Lighting

-- Steal methods
local fireproximityprompt = fireproximityprompt or (getfenv and getfenv().fireproximityprompt) or nil
local firesignal = firesignal or (getfenv and getfenv().firesignal) or nil

local function randomName(len)
	local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local name = ""
	for i = 1, len or 12 do
		local idx = math.random(1, #chars)
		name = name .. chars:sub(idx, idx)
	end
	return name
end
local GUI_NAMES = {
	main = randomName(10),
	mini = randomName(10),
	stealBar = randomName(10),
	floorSteal = randomName(10),
	esp = randomName(10),
	timer = randomName(10),
	brainrot = randomName(10),
	admin = randomName(10),
	status = randomName(10),
	indicator = randomName(10)
}
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local isTablet = UserInputService.TouchEnabled and (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.X > 1000)
local screenSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)

local function getAutoUIScale()
	local height = screenSize.Y
	if height >= 2160 then return 1.75 end
	if height >= 1440 then return 1.35 end
	if height >= 1200 then return 1.15 end
	return 1.0
end
local autoUIScale = getAutoUIScale()

local Mobile = {
	enabled = isMobile,
	isTablet = isTablet,
	scale = isMobile and (isTablet and 1.1 or 1.25) or 1,
	touchSize = isMobile and 44 or 30,
	padding = isMobile and 12 or 8,
	fontSize = isMobile and 14 or 12,
	buttonHeight = isMobile and 40 or 30,
	rowHeight = isMobile and 38 or 30,
	iconSize = isMobile and 24 or 18,
}
local function mobileSize(width, height)
	if not isMobile then return UDim2.new(0, width, 0, height) end
	return UDim2.new(0, math.floor(width * Mobile.scale), 0, math.floor(height * Mobile.scale))
end
local function touchFriendlySize(width, height)
	if not isMobile then return UDim2.new(0, width, 0, height) end
	return UDim2.new(0, math.max(width, Mobile.touchSize), 0, math.max(height, Mobile.touchSize))
end
pcall(function() settings().Network.IncomingReplicationLag = 0 end)
local player = Players.LocalPlayer
local pgui = player:WaitForChild("PlayerGui")
local CONFIG_FILE = "nordic_v15_config.json"
local CONFIG_VERSION = 3

local defaultConfig = {
	_version = CONFIG_VERSION,

	flySpeed = 0.08,
	lockEnabled = false,
	grappleSpeed = 150,

	kickKey = "K",
	rejoinKey = "R",
	turretKey = "T",
	hitBrainrotKey = "B",
	quantumClonerKey = "F",
	tpHighestKey = "G",
	tpToPetKey = "H",
	grappleKey = "Q",
	walkToBaseKey = "N",
	ragdollSelfKey = "Y",
	toggleUiKey = "P",
	infJumpKey = "Space",
	adminPanelKey = "J",
	speedBoostKey = "X",
	autoDestroyTurretKey = "Z",
	clickToAPKey = "C",
	proximityKey = "L",


	-- Keybind enabled states (whether each keybind is active)
	toggleUiKeyEnabled = true,
	tpHighestKeyEnabled = true,
	quantumClonerKeyEnabled = true,
	tpToPetKeyEnabled = true,
	grappleKeyEnabled = true,
	walkToBaseKeyEnabled = true,
	ragdollSelfKeyEnabled = true,
	kickKeyEnabled = true,
	rejoinKeyEnabled = true,
	hitBrainrotKeyEnabled = true,
	adminPanelKeyEnabled = true,
	speedBoostKeyEnabled = true,
	autoDestroyTurretKeyEnabled = true,
	clickToAPKeyEnabled = true,
	proximityKeyEnabled = true,


	tpFlightItem = "Broom",
	tpHighestCloneIntoBase = false,
	carpetFlyToPet = false,
	newTeleportSystem = true,
	minTPValue = 10000000,
	autoTPEnabled = false,
	autoTPDelay = 5,
	autoTPRetryOnFail = false,

	autoBackIntoBrainrot = false,
	autoKickAfterSteal = false,
	autoStealEnabled = false,
	autoStealNearest = false,
	autoStealPriority = false,
	autoStealTarget = false,
	autoDestroySentry = false,
	autoCloseGui = false,
	autoAPBaseOwner = false,
	autoUnlockEnabled = false,
	priorityByValue = false,

	bodySwapEnabled = true,
	turretDestroyerEnabled = false,
	plotTransparencyEnabled = true,
	beamToBaseEnabled = false,
	hitBrainrotEnabled = false,
	serverFullClearEnabled = false,
	infiniteJumpEnabled = false,
	antiRagdollEnabled = false,
	grappleEnabled = false,
	speedBoostEnabled = false,
	optimizerEnabled = true,
	antiLagEnabled = true,
	antiBeeDiscoEnabled = true,
	floorStealEnabled = false,
	disableAnimationEnabled = false,
	silentKillEnabled = false,
	laserCapeAimbotEnabled = false,
	webSlingAimbotEnabled = false,
	invisOnStealEnabled = false,

	infJumpUseKey = false,
	grappleUseKey = true,
	antiRagdollUseKey = false,
	turretUseKey = false,
	hitBrainrotUseKey = true,

	adminPanelEnabled = false,
	clickToAPEnabled = false,
	adminBtn1 = "jail",
	adminBtn2 = "ragdoll",
	adminBtn3 = "rocket",
	adminBtn4 = "all",
	adminPanelBlacklist = {},
	proximityRange = 60,
	proximityVisualizerEnabled = false,




	timerESPEnabled = false,
	playerESPEnabled = false,
	playerESPDistance = true,
	nameESPEnabled = false,

	petESPEnabled = false,
	petESPMinMPS = "10M",
	petESPHighlight = true,
	lineToHighestEnabled = false,
	lineToStealingEnabled = false,
	brainrotESPEnabled = false,
	brainrotESPMinValue = 10000000,

	autoDestroyTurretOnSteal = false,

	miniGuiEnabled = true,
	bestBrainrotGuiEnabled = false,
	jobIdJoinerEnabled = false,
	speedPanelEnabled = false,
	stealBarEnabled = false,
	keybindsListEnabled = false,

	miniGuiPetCount = 5,
	showStopHoldButton = true,

	stealTargetName = "",
	stealSpeedBoost = false,
	stealSpeedValue = 26,
	stealTargetPriority = false,
	tpPriorityEnabled = false,
	priorityPets = {},

	mainPosX = nil, mainPosY = nil,
	miniGuiPosX = nil, miniGuiPosY = nil,
	bestBrainrotGuiPosX = nil, bestBrainrotGuiPosY = nil,
	stealSelectorPosX = nil, stealSelectorPosY = nil,
	adminPanelPosX = nil, adminPanelPosY = nil,

	speedPanelPosX = nil, speedPanelPosY = nil,
	jobIdPosX = nil, jobIdPosY = nil,
	mobileBtnPosX = nil, mobileBtnPosY = nil,
	floorPanelPosX = nil, floorPanelPosY = nil,
	keybindsListPosX = nil, keybindsListPosY = nil,
	invisStealGuiPosX = nil, invisStealGuiPosY = nil,
}

local PRIORITY_ANIMALS = {
	"Strawberry Elephant",
	"Meowl",
	"Headless Horseman",
	"Dragon Cannelloni",
	"Capitano Moby",
	"Cooki and Milki",
	"La Supreme Combinasion",
	"Burguro and Fryuro",
	"Garama and Madundung",
	"Lavadorito Spinito",
	"Spooky and Pumpky",
	"La Casa Boo",
	"La Secret Combinasion",
	"Chillin Chili",
	"Ketchuru and Musturu",
	"Ketupat Kepat",
	"La Taco Combinasion",
	"Tang Tang Keletang",
	"Tictac Sahur",
	"W or L",
	"Spaghetti Tualetti",
	"Nuclearo Dinossauro",
	"Money Money Puggy"
}

local config = {}
for k, v in pairs(defaultConfig) do
	if type(v) == "table" then
		config[k] = {}
		for k2, v2 in pairs(v) do config[k][k2] = v2 end
	else
		config[k] = v
	end
end

local function saveConfig()
	pcall(function()
		if writefile then
			config._version = CONFIG_VERSION
			config._savedAt = os.time()
			writefile(CONFIG_FILE, HttpService:JSONEncode(config))
		end
	end)
end

local function loadConfig()
	pcall(function()
		if isfile and isfile(CONFIG_FILE) then
			local data = readfile(CONFIG_FILE)
			if data and #data > 2 then
				local loaded = HttpService:JSONDecode(data)
				if loaded and type(loaded) == "table" then
					for k, defaultVal in pairs(defaultConfig) do
						if loaded[k] ~= nil then
							if type(defaultVal) == "boolean" then
								config[k] = (loaded[k] == true)
							elseif type(defaultVal) == "number" then
								config[k] = tonumber(loaded[k]) or defaultVal
							elseif type(defaultVal) == "string" then
								config[k] = tostring(loaded[k])
							elseif type(defaultVal) == "table" then
								if type(loaded[k]) == "table" then
									config[k] = loaded[k]
								end
							else
								config[k] = loaded[k]
							end
						end
					end

					local posKeys = {
						"mainPosX", "mainPosY",
						"miniGuiPosX", "miniGuiPosY",
						"bestBrainrotGuiPosX", "bestBrainrotGuiPosY",
						"stealSelectorPosX", "stealSelectorPosY",
						"adminPanelPosX", "adminPanelPosY",
						"speedPanelPosX", "speedPanelPosY",
						"jobIdPosX", "jobIdPosY",
						"mobileBtnPosX", "mobileBtnPosY",
						"floorPanelPosX", "floorPanelPosY",
						"keybindsListPosX", "keybindsListPosY",
						"invisStealGuiPosX", "invisStealGuiPosY",
						"invisDepth", "invisRotation"
					}
					for _, key in ipairs(posKeys) do
						if loaded[key] ~= nil then
							config[key] = tonumber(loaded[key])
						end
					end
				end
			end
		end
	end)
end

-- Clamp legacy high depth values to new max
if config.invisDepth and config.invisDepth > 0.09 then config.invisDepth = 0.05 end

local function validatePositions()
	task.spawn(function()
		task.wait(0.5)
		local cam = workspace.CurrentCamera
		if not cam then return end
		local maxX = cam.ViewportSize.X
		local maxY = cam.ViewportSize.Y
		local posKeys = {
			"mainPosX", "mainPosY",
			"miniGuiPosX", "miniGuiPosY",
			"stealSelectorPosX", "stealSelectorPosY",
			"adminPanelPosX", "adminPanelPosY",
			"bestBrainrotGuiPosX", "bestBrainrotGuiPosY",
			"jobIdPosX", "jobIdPosY",
			"speedPanelPosX", "speedPanelPosY",
			"mobileBtnPosX", "mobileBtnPosY",
			"floorPanelPosX", "floorPanelPosY",
			"keybindsListPosX", "keybindsListPosY",
			"invisStealGuiPosX", "invisStealGuiPosY"
		}
		local needsSave = false
		for _, key in ipairs(posKeys) do
			if config[key] ~= nil then
				if string.find(key, "PosX") then
					if config[key] < 0 or config[key] > maxX - 50 then
						config[key] = nil
						needsSave = true
					end
				elseif string.find(key, "PosY") then
					if config[key] < 0 or config[key] > maxY - 50 then
						config[key] = nil
						needsSave = true
					end
				end
			end
		end
		if needsSave then saveConfig() end
	end)
end

loadConfig()
validatePositions()

-- Ensure autoTPDelay minimum is 1.5
if config.autoTPDelay and config.autoTPDelay < 1.5 then
	config.autoTPDelay = 1.5
end

config.antiBeeDiscoEnabled = true
config.antiLagEnabled = true
config.optimizerEnabled = true
local Theme = {
	Main = Color3.fromRGB(15, 15, 20),
	Title = Color3.fromRGB(12, 12, 18),
	Content = Color3.fromRGB(20, 20, 28),
	Panel = Color3.fromRGB(25, 25, 35),
	Accent = Color3.fromRGB(111, 167, 254),
	Green = Color3.fromRGB(111, 167, 254),
	Text = Color3.fromRGB(255, 255, 255),
	TextDim = Color3.fromRGB(200, 200, 200),
	On = Color3.fromRGB(111, 167, 254),
	Off = Color3.fromRGB(0, 0, 0),
	Purple = Color3.fromRGB(200, 200, 200),
	PurpleLight = Color3.fromRGB(255, 255, 255),
	Glow = Color3.fromRGB(111, 167, 254),
	Border = Color3.fromRGB(45, 45, 60),
	Shadow = Color3.fromRGB(5, 5, 10),
	Success = Color3.fromRGB(111, 167, 254),
	Warning = Color3.fromRGB(255, 200, 50),
	Error = Color3.fromRGB(220, 50, 50),
}

local UISystem = {}

local BASE_WIDTH = 1920
local BASE_HEIGHT = 1080

local Screen = {
	width = BASE_WIDTH,
	height = BASE_HEIGHT,
	scaleX = 1,
	scaleY = 1,
	scale = 1,
	detected = false
}

function UISystem.detectResolution()
	local cam = workspace.CurrentCamera
	if cam and cam.ViewportSize then
		Screen.width = cam.ViewportSize.X
		Screen.height = cam.ViewportSize.Y
		Screen.detected = true
	else
		Screen.width = BASE_WIDTH
		Screen.height = BASE_HEIGHT
		Screen.detected = false
	end

	Screen.scaleX = Screen.width / BASE_WIDTH
	Screen.scaleY = Screen.height / BASE_HEIGHT
	Screen.scale = math.min(Screen.scaleX, Screen.scaleY)

	return Screen.width, Screen.height
end

UISystem.detectResolution()

function UISystem.getScreen()
	return Screen.width, Screen.height
end

function UISystem.getScale()
	return Screen.scale, Screen.scaleX, Screen.scaleY
end

function UISystem.scaleValue(baseValue)
	return math.floor(baseValue * Screen.scale)
end

function UISystem.scaleX(baseX)
	return math.floor(baseX * Screen.scaleX)
end

function UISystem.scaleY(baseY)
	return math.floor(baseY * Screen.scaleY)
end

function UISystem.scaleSize(baseW, baseH)
	return math.floor(baseW * Screen.scale), math.floor(baseH * Screen.scale)
end

function UISystem.clamp(x, y, w, h)
	local maxX = math.max(0, Screen.width - w)
	local maxY = math.max(0, Screen.height - h)
	return math.clamp(x, 0, maxX), math.clamp(y, 0, maxY)
end

local Drag = { frame = nil, sx = 0, sy = 0, fx = 0, fy = 0, xKey = nil, yKey = nil, init = false }

local function initDrag()
	if Drag.init then return end
	Drag.init = true

	UserInputService.InputChanged:Connect(function(input)
		if not Drag.frame or not Drag.frame.Parent then Drag.frame = nil return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end

		local nx = Drag.fx + (input.Position.X - Drag.sx)
		local ny = Drag.fy + (input.Position.Y - Drag.sy)
		local w, h = Drag.frame.AbsoluteSize.X, Drag.frame.AbsoluteSize.Y
		nx, ny = UISystem.clamp(nx, ny, w, h)
		Drag.frame.Position = UDim2.new(0, nx, 0, ny)
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if Drag.frame and Drag.frame.Parent and Drag.xKey and Drag.yKey then
				pcall(function()
					config[Drag.xKey] = Drag.frame.Position.X.Offset
					config[Drag.yKey] = Drag.frame.Position.Y.Offset
					saveConfig()
				end)
			end
			Drag.frame = nil
			Drag.xKey = nil
			Drag.yKey = nil
		end
	end)
end

function UISystem.makeDraggable(frame, handle, xKey, yKey)
	if not frame or not handle then return end
	initDrag()
	handle.Active = true
	handle.InputBegan:Connect(function(input, gp)
		if gp then return end
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		Drag.frame = frame
		Drag.sx, Drag.sy = input.Position.X, input.Position.Y
		Drag.fx, Drag.fy = frame.Position.X.Offset, frame.Position.Y.Offset
		Drag.xKey = xKey
		Drag.yKey = yKey
	end)
end

function UISystem.positionLeft(frame, baseMarginX, baseMarginY, xKey, yKey)
	if not frame then return end
	task.defer(function()
		task.wait()
		UISystem.detectResolution()
		local w = frame.AbsoluteSize.X
		local h = frame.AbsoluteSize.Y
		if w < 10 then w = UISystem.scaleValue(200) end
		if h < 10 then h = UISystem.scaleValue(200) end

		local x, y
		if xKey and yKey and config[xKey] ~= nil and config[yKey] ~= nil then
			x, y = config[xKey], config[yKey]
		else
			x = UISystem.scaleX(baseMarginX)
			y = UISystem.scaleY(baseMarginY)
		end

		x, y = UISystem.clamp(x, y, w, h)
		frame.Position = UDim2.new(0, x, 0, y)
	end)
end

function UISystem.positionRight(frame, baseMarginX, baseMarginY, xKey, yKey)
	if not frame then return end
	task.defer(function()
		task.wait()
		UISystem.detectResolution()
		local w = frame.AbsoluteSize.X
		local h = frame.AbsoluteSize.Y
		if w < 10 then w = UISystem.scaleValue(200) end
		if h < 10 then h = UISystem.scaleValue(200) end

		local x, y
		if xKey and yKey and config[xKey] ~= nil and config[yKey] ~= nil then
			x, y = config[xKey], config[yKey]
		else
			x = Screen.width - w - UISystem.scaleX(baseMarginX)
			y = UISystem.scaleY(baseMarginY)
		end

		x, y = UISystem.clamp(x, y, w, h)
		frame.Position = UDim2.new(0, x, 0, y)
	end)
end

function UISystem.positionCenter(frame, baseMarginY, xKey, yKey)
	if not frame then return end
	task.defer(function()
		task.wait()
		UISystem.detectResolution()
		local w = frame.AbsoluteSize.X
		local h = frame.AbsoluteSize.Y
		if w < 10 then w = UISystem.scaleValue(200) end
		if h < 10 then h = UISystem.scaleValue(200) end

		local x, y
		if xKey and yKey and config[xKey] ~= nil and config[yKey] ~= nil then
			x, y = config[xKey], config[yKey]
		else
			x = (Screen.width - w) / 2
			y = UISystem.scaleY(baseMarginY)
		end

		x, y = UISystem.clamp(x, y, w, h)
		frame.Position = UDim2.new(0, x, 0, y)
	end)
end

function UISystem.positionCenterBoth(frame, xKey, yKey)
	if not frame then return end
	task.defer(function()
		task.wait()
		UISystem.detectResolution()
		local w = frame.AbsoluteSize.X
		local h = frame.AbsoluteSize.Y
		if w < 10 then w = UISystem.scaleValue(200) end
		if h < 10 then h = UISystem.scaleValue(200) end

		local x, y
		if xKey and yKey and config[xKey] ~= nil and config[yKey] ~= nil then
			x, y = config[xKey], config[yKey]
		else
			x = (Screen.width - w) / 2
			y = (Screen.height - h) / 2
		end

		x, y = UISystem.clamp(x, y, w, h)
		frame.Position = UDim2.new(0, x, 0, y)
	end)
end

function UISystem.initPos(frame, xKey, yKey, defaultX, defaultY)
	if not frame then return end
	task.defer(function()
		task.wait()
		UISystem.detectResolution()
		local w = frame.AbsoluteSize.X
		local h = frame.AbsoluteSize.Y
		if w < 10 then w = 250 end
		if h < 10 then h = 200 end

		local x, y
		if defaultX < 0 then
			x = Screen.width + UISystem.scaleX(defaultX)
		else
			x = UISystem.scaleX(defaultX)
		end
		if defaultY < 0 then
			y = Screen.height + UISystem.scaleY(defaultY)
		else
			y = UISystem.scaleY(defaultY)
		end

		x, y = UISystem.clamp(x, y, w, h)
		frame.Position = UDim2.new(0, x, 0, y)
	end)
end

function UISystem.setPos(frame, x, y)
	if not frame then return end
	local w, h = frame.AbsoluteSize.X, frame.AbsoluteSize.Y
	if w < 10 then w = 250 end
	if h < 10 then h = 200 end
	x, y = UISystem.clamp(x, y, w, h)
	frame.Position = UDim2.new(0, x, 0, y)
end

function UISystem.forceAllOnScreen()
	task.defer(function()
		UISystem.detectResolution()

		if UI and UI.bestBrainrotGui then
			local c = UI.bestBrainrotGui:FindFirstChild("Container")
			if c and c.Parent then UISystem.positionLeft(c, 15, 125, "bestBrainrotGuiPosX", "bestBrainrotGuiPosY") end
		end
		if UI and UI.miniGui then
			local c = UI.miniGui:FindFirstChild("Container")
			if c and c.Parent then UISystem.positionLeft(c, 15, 280, "miniGuiPosX", "miniGuiPosY") end
		end
		if UI and UI.stealSelector and UI.stealSelector.Parent then
			UISystem.positionLeft(UI.stealSelector, 15, 450, "stealSelectorPosX", "stealSelectorPosY")
		end

		if UI and UI.jobIdJoinerGui then
			local c = UI.jobIdJoinerGui:FindFirstChild("Container")
			if c and c.Parent then UISystem.positionRight(c, 15, 175, "jobIdPosX", "jobIdPosY") end
		end
		if UI and UI.adminPanel and UI.adminPanel.main and UI.adminPanel.main.Parent then
			UISystem.positionRight(UI.adminPanel.main, 15, 300, "adminPanelPosX", "adminPanelPosY")
		end
		if UI and UI.speedPanelGui then
			local c = UI.speedPanelGui:FindFirstChild("Container")
			if c and c.Parent then UISystem.positionRight(c, 15, 580, "speedPanelPosX", "speedPanelPosY") end
		end
		if UI and UI.floorPanel and UI.floorPanel.Parent then
			UISystem.positionRight(UI.floorPanel, 15, 100, "floorPanelPosX", "floorPanelPosY")
		end
		if UI and UI.keybindsListGui then
			local c = UI.keybindsListGui:FindFirstChild("KeybindsContainer")
			if c and c.Parent then UISystem.positionLeft(c, 15, 150, "keybindsListPosX", "keybindsListPosY") end
		end

		if UI and UI.main and UI.main.Parent then
			UISystem.positionCenterBoth(UI.main, "mainPosX", "mainPosY")
		end
	end)
end

function UISystem.ensureOnScreen(frame)
	if not frame or not frame.Parent then return end
	task.defer(function()
		task.wait()
		UISystem.detectResolution()
		local x, y = frame.AbsolutePosition.X, frame.AbsolutePosition.Y
		local w, h = frame.AbsoluteSize.X, frame.AbsoluteSize.Y
		if w < 10 then w = 200 end
		if h < 10 then h = 200 end
		local nx, ny = UISystem.clamp(x, y, w, h)
		if nx ~= x or ny ~= y then
			frame.Position = UDim2.new(0, nx, 0, ny)
		end
	end)
end

function UISystem.getResolutionInfo()
	UISystem.detectResolution()
	return {
		width = Screen.width,
		height = Screen.height,
		scaleX = Screen.scaleX,
		scaleY = Screen.scaleY,
		scale = Screen.scale,
		detected = Screen.detected,
		baseline = BASE_WIDTH .. "x" .. BASE_HEIGHT
	}
end

UISystem.setPosition = UISystem.initPos
local DragSystem = UISystem

local State = {
	enabled = false, cloneHeight = 0, currentClone = nil, standPart = nil,
	boogieEnabled = false, boogieHeight = 0, boogieHoldingUp = false, boogieHoldingDown = false,
	boogieTimeLeft = 0, boogieTimerActive = false, boogieStandPart = nil, boogieSpawning = false,
	grappleEnabled = false, grappleConnection = nil, grappleKeyConnection = nil, grappleKeyEndConnection = nil,
	infiniteJumpEnabled = false, infiniteJumpConnection = nil,
	dragging = false, dragStart = nil, startPos = nil, waitingForKeybind = nil,
	currentOpenPanel = nil, isTeleporting = false,
	turretDestroyerEnabled = false, turretConnections = {},
	bodySwapActive = false, bodySwapConnection = nil,
	spamStealRunning = false,
	selectedStealIndex = 1,
	antiBeeDiscoRunning = false, antiBeeDiscoConns = {},
	createMiniGui = nil,
	topBarConnection = nil,
	tw = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	twFast = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	twSmooth = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
}

local SmartManager = {
	isTeleporting = false,
	isCloning = false,
	isGrappling = false,
	isDestroyingTurret = false,
	isHittingBrainrot = false,

	pausedFeatures = {},
}

function SmartManager.pause(featureName)
	if featureName == "grapple" and State.grappleEnabled then
		SmartManager.pausedFeatures.grapple = true
		if State.stopGrapple then pcall(State.stopGrapple) end
		State.grappleEnabled = false
	elseif featureName == "laserCape" and _G.S4 and _G.S4.laserCapeEnabled then
		SmartManager.pausedFeatures.laserCape = true
		if _G.S4.stopLaserCape then pcall(_G.S4.stopLaserCape) end
	elseif featureName == "turretDestroyer" and config.autoDestroySentry then
		SmartManager.pausedFeatures.turretDestroyer = true
		if State.stopTurretDestroyer then pcall(State.stopTurretDestroyer) end
	elseif featureName == "hitBrainrot" and State.HitBrainrot and State.HitBrainrot.enabled then
		SmartManager.pausedFeatures.hitBrainrot = true
		if State.stopHitBrainrot then pcall(State.stopHitBrainrot) end
	elseif featureName == "webSling" and _G.S4 and _G.S4.webSlingEnabled then
		SmartManager.pausedFeatures.webSling = true
		if _G.S4.stopWebSling then pcall(_G.S4.stopWebSling) end
	end
end

function SmartManager.resume(featureName)
	if featureName == "grapple" and SmartManager.pausedFeatures.grapple then
		SmartManager.pausedFeatures.grapple = nil
		if config.grappleEnabled then
			State.grappleEnabled = true
			if State.startGrapple then pcall(State.startGrapple) end
		end
	elseif featureName == "laserCape" and SmartManager.pausedFeatures.laserCape then
		SmartManager.pausedFeatures.laserCape = nil
		if config.laserCapeAimbotEnabled and _G.S4 and _G.S4.startLaserCape then
			pcall(_G.S4.startLaserCape)
		end
	elseif featureName == "turretDestroyer" and SmartManager.pausedFeatures.turretDestroyer then
		SmartManager.pausedFeatures.turretDestroyer = nil
		if config.autoDestroySentry and State.startTurretDestroyer then
			pcall(State.startTurretDestroyer)
		end
	elseif featureName == "hitBrainrot" and SmartManager.pausedFeatures.hitBrainrot then
		SmartManager.pausedFeatures.hitBrainrot = nil
		if config.hitBrainrotEnabled and State.startHitBrainrot then
			pcall(State.startHitBrainrot)
		end
	elseif featureName == "webSling" and SmartManager.pausedFeatures.webSling then
		SmartManager.pausedFeatures.webSling = nil
		if config.webSlingAimbotEnabled and _G.S4 and _G.S4.startWebSling then
			pcall(_G.S4.startWebSling)
		end
	end
end

function SmartManager.resumeAll()
	SmartManager.resume("grapple")
	SmartManager.resume("laserCape")
	SmartManager.resume("turretDestroyer")
	SmartManager.resume("hitBrainrot")
	SmartManager.resume("webSling")
end

function SmartManager.onTeleportStart()
	if SmartManager.isTeleporting then return end
	SmartManager.isTeleporting = true
	SmartManager.pause("grapple")
	SmartManager.pause("laserCape")
	SmartManager.pause("turretDestroyer")
	SmartManager.pause("webSling")
end

function SmartManager.onTeleportEnd()
	SmartManager.isTeleporting = false
	task.delay(0.5, function()
		if not SmartManager.isTeleporting and not SmartManager.isCloning then
			SmartManager.resumeAll()
		end
	end)
end

function SmartManager.onClonerStart()
	if SmartManager.isCloning then return end
	SmartManager.isCloning = true
	SmartManager.pause("grapple")
	SmartManager.pause("laserCape")
	SmartManager.pause("turretDestroyer")
	SmartManager.pause("webSling")
end

function SmartManager.onClonerEnd()
	SmartManager.isCloning = false
	task.delay(0.3, function()
		if not SmartManager.isTeleporting and not SmartManager.isCloning then
			SmartManager.resumeAll()
		end
	end)
end

function SmartManager.onGrappleStart()
	if SmartManager.isGrappling then return end
	SmartManager.isGrappling = true
	SmartManager.pause("laserCape")
	SmartManager.pause("turretDestroyer")
end

function SmartManager.onGrappleEnd()
	SmartManager.isGrappling = false
	task.delay(0.2, function()
		if not SmartManager.isGrappling and not SmartManager.isTeleporting then
			SmartManager.resume("laserCape")
			SmartManager.resume("turretDestroyer")
		end
	end)
end

function SmartManager.onTurretDetected()
	SmartManager.isDestroyingTurret = true
	SmartManager.pause("laserCape")
end

function SmartManager.onTurretDestroyed()
	SmartManager.isDestroyingTurret = false
	task.delay(0.2, function()
		if not SmartManager.isDestroyingTurret and not SmartManager.isTeleporting then
			SmartManager.resume("laserCape")
		end
	end)
end

function SmartManager.onHitBrainrotStart()
	SmartManager.isHittingBrainrot = true
	SmartManager.pause("laserCape")
	SmartManager.pause("turretDestroyer")
end

function SmartManager.onHitBrainrotEnd()
	SmartManager.isHittingBrainrot = false
	task.delay(0.2, function()
		if not SmartManager.isHittingBrainrot then
			SmartManager.resume("laserCape")
			SmartManager.resume("turretDestroyer")
		end
	end)
end

function SmartManager.canRun(featureName)
	if featureName == "grapple" then
		return not SmartManager.isTeleporting and not SmartManager.isCloning
	elseif featureName == "laserCape" then
		return not SmartManager.isTeleporting and not SmartManager.isCloning and not SmartManager.isGrappling and not SmartManager.isDestroyingTurret and not SmartManager.isHittingBrainrot
	elseif featureName == "turretDestroyer" then
		return not SmartManager.isTeleporting and not SmartManager.isCloning and not SmartManager.isGrappling and not SmartManager.isHittingBrainrot
	elseif featureName == "webSling" then
		return not SmartManager.isTeleporting and not SmartManager.isCloning
	end
	return true
end

State.SmartManager = SmartManager

-- Invisibility System (Cyns Invis)
local InvisSystem = {
	enabled = false,
	connections = {},
	clone = nil,
	oldRoot = nil,
	hipHeight = nil,
	animTrack = nil,
	mainConnection = nil,
	charConnection = nil,
	healthConnection = nil,
	stateConnection = nil,
	DEPTH_OFFSET = 0.09,
	lastHealth = 100,
	maxHealth = 100,
	activating = false,
	forceHealth = false,
	healthRestorePending = false
}

local _invisForceField = nil
local _invisOrigMaxHealth = nil
local function invisStartAntiDie()
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChild("Humanoid")
	if not hum then return end

	InvisSystem.healthRestorePending = false

	-- Layer 1: Disable death states
	hum.BreakJointsOnDeath = false
	hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
	hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

	-- Layer 2: MaxHealth boost (nothing can one-shot)
	_invisOrigMaxHealth = hum.MaxHealth
	hum.MaxHealth = 999999
	hum.Health = 999999

	-- Layer 3: Invisible ForceField (blocks TakeDamage at engine level)
	pcall(function()
		if _invisForceField and _invisForceField.Parent then _invisForceField:Destroy() end
		_invisForceField = Instance.new("ForceField")
		_invisForceField.Visible = false
		_invisForceField.Parent = char
	end)

	-- Layer 4: Heartbeat health clamp (force health every frame, no delay)
	if InvisSystem.healthConnection then pcall(function() InvisSystem.healthConnection:Disconnect() end) end
	InvisSystem.healthConnection = RunService.Heartbeat:Connect(function()
		if not InvisSystem.enabled then return end
		if not hum or not hum.Parent then return end
		if hum.Health < 1 then hum.Health = 999999 end
	end)
	table.insert(InvisSystem.connections, InvisSystem.healthConnection)

	-- Layer 5: Health property change listener (instant catch)
	local healthPropConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
		if not InvisSystem.enabled then return end
		if hum.Health < 1 then hum.Health = 999999 end
	end)
	table.insert(InvisSystem.connections, healthPropConn)

	-- Layer 6: State change listener (catch Dead state)
	if InvisSystem.stateConnection then pcall(function() InvisSystem.stateConnection:Disconnect() end) end
	InvisSystem.stateConnection = hum.StateChanged:Connect(function(_, new)
		if not InvisSystem.enabled then return end
		if new == Enum.HumanoidStateType.Dead then
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			hum.Health = 999999
		end
	end)
	table.insert(InvisSystem.connections, InvisSystem.stateConnection)
end

local function invisStopAntiDie()
	InvisSystem.healthRestorePending = false
	if InvisSystem.stateConnection then
		pcall(function() InvisSystem.stateConnection:Disconnect() end)
		InvisSystem.stateConnection = nil
	end
	if InvisSystem.healthConnection then
		pcall(function() InvisSystem.healthConnection:Disconnect() end)
		InvisSystem.healthConnection = nil
	end
	-- Remove ForceField
	pcall(function()
		if _invisForceField and _invisForceField.Parent then _invisForceField:Destroy() end
		_invisForceField = nil
	end)
	pcall(function()
		local char = player.Character
		if char then
			local hum = char:FindFirstChild("Humanoid")
			if hum then
				-- Restore MaxHealth before re-enabling Dead
				hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
				hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
				hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
				if _invisOrigMaxHealth then
					hum.MaxHealth = _invisOrigMaxHealth
					hum.Health = _invisOrigMaxHealth
					_invisOrigMaxHealth = nil
				end
			end
		end
	end)
	-- Restart autosteal after stopping anti-die
	task.delay(0.1, function()
		if State.restartAutoStealLoop then
			pcall(State.restartAutoStealLoop)
		end
	end)
end

local function invisRemoveFolders()
	local playerFolder = Workspace:FindFirstChild(player.Name)
	if not playerFolder then return end
	local doubleRig = playerFolder:FindFirstChild("DoubleRig")
	if doubleRig then doubleRig:Destroy() end
	local constraints = playerFolder:FindFirstChild("Constraints")
	if constraints then constraints:Destroy() end
	local childConn = playerFolder.ChildAdded:Connect(function(child)
		if child.Name == "DoubleRig" or child.Name == "Constraints" then
			child:Destroy()
		end
	end)
	table.insert(InvisSystem.connections, childConn)
end

local function invisMakeClone()
	local char = player.Character
	if not char then return false end
	local hum = char:FindFirstChild("Humanoid")
	if not hum or hum.Health <= 0 then return false end
	InvisSystem.hipHeight = hum.HipHeight
	InvisSystem.oldRoot = char:FindFirstChild("HumanoidRootPart")
	if not InvisSystem.oldRoot or not InvisSystem.oldRoot.Parent then return false end
	local tempParent = Instance.new("Model")
	tempParent.Parent = game
	char.Parent = tempParent
	InvisSystem.clone = InvisSystem.oldRoot:Clone()
	InvisSystem.clone.Name = "HumanoidRootPart" -- Ensure name is correct
	InvisSystem.clone.Parent = char
	InvisSystem.oldRoot.Parent = Workspace.CurrentCamera
	InvisSystem.clone.CFrame = InvisSystem.oldRoot.CFrame
	-- Ensure clone can collide so player can walk through doors/barriers
	InvisSystem.clone.CanCollide = true
	InvisSystem.clone.Transparency = 0
	char.PrimaryPart = InvisSystem.clone
	char.Parent = Workspace
	for _, v in pairs(char:GetDescendants()) do
		if v:IsA("Weld") or v:IsA("Motor6D") then
			if v.Part0 == InvisSystem.oldRoot then v.Part0 = InvisSystem.clone end
			if v.Part1 == InvisSystem.oldRoot then v.Part1 = InvisSystem.clone end
		end
	end
	tempParent:Destroy()
	return true
end

local function invisRevertClone()
	local char = player.Character
	if not InvisSystem.oldRoot then return false end
	if not char then return false end
	local hum = char:FindFirstChild("Humanoid")
	
	-- Check if oldRoot is accessible
	if not InvisSystem.oldRoot:IsDescendantOf(Workspace) and not InvisSystem.oldRoot:IsDescendantOf(Workspace.CurrentCamera) then
		return false
	end
	
	local tempParent = Instance.new("Model")
	tempParent.Parent = game
	char.Parent = tempParent
	InvisSystem.oldRoot.Parent = char
	char.PrimaryPart = InvisSystem.oldRoot
	char.Parent = Workspace
	InvisSystem.oldRoot.CanCollide = true
	for _, v in pairs(char:GetDescendants()) do
		if v:IsA("Weld") or v:IsA("Motor6D") then
			if v.Part0 == InvisSystem.clone then v.Part0 = InvisSystem.oldRoot end
			if v.Part1 == InvisSystem.clone then v.Part1 = InvisSystem.oldRoot end
		end
	end
	if InvisSystem.clone then
		local oldCF = InvisSystem.clone.CFrame
		pcall(function() InvisSystem.clone:Destroy() end)
		InvisSystem.clone = nil
		InvisSystem.oldRoot.CFrame = oldCF
	end
	InvisSystem.oldRoot = nil
	if char and hum then
		hum.HipHeight = InvisSystem.hipHeight or 0
	end
	tempParent:Destroy()
	return true
end

local function invisAnimTrick()
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChild("Humanoid")
	if not hum or hum.Health <= 0 then return end
	local anim = Instance.new("Animation")
	anim.AnimationId = "rbxassetid://18537363391"
	local animator = hum:FindFirstChild("Animator") or Instance.new("Animator", hum)
	InvisSystem.animTrack = animator:LoadAnimation(anim)
	InvisSystem.animTrack.Priority = Enum.AnimationPriority.Action4
	InvisSystem.animTrack.Looped = true
	InvisSystem.animTrack:Play(0, 1, 0)
	anim:Destroy()
	local stopConn = InvisSystem.animTrack.Stopped:Connect(function()
		if InvisSystem.enabled then
			task.wait(0.05)
			invisAnimTrick()
		end
	end)
	table.insert(InvisSystem.connections, stopConn)
	task.delay(0, function()
		if InvisSystem.animTrack then
			InvisSystem.animTrack.TimePosition = 0.7
			task.delay(1, function()
				if InvisSystem.animTrack then
					pcall(function() InvisSystem.animTrack:AdjustSpeed(math.huge) end)
				end
			end)
		end
	end)
end

local function activateInvisibility()
	if InvisSystem.activating then return false end
	local char = player.Character
	if not char then return false end
	local hum = char:FindFirstChild("Humanoid")
	if not hum or hum.Health <= 0 then return false end
	
	InvisSystem.activating = true
	
	-- Turn off disable animation as it conflicts with invis animation trick
	if config.disableAnimationEnabled then
		config.disableAnimationEnabled = false
		if State.updateDisableAnimToggle then
			pcall(State.updateDisableAnimToggle)
		end
	end
	
	invisStartAntiDie()
	invisRemoveFolders()
	
	local success = invisMakeClone()
	if not success then 
		InvisSystem.activating = false
		invisStopAntiDie()
		return false 
	end
	
	task.wait(0.1)
	invisAnimTrick()
	
	InvisSystem.mainConnection = RunService.PreSimulation:Connect(function()
		if not InvisSystem.enabled then return end
		local char2 = player.Character
		if not char2 then return end
		local hum2 = char2:FindFirstChild("Humanoid")
		if not hum2 then return end
		
		-- Check if clone/oldRoot got destroyed
		if not InvisSystem.oldRoot or not InvisSystem.oldRoot.Parent then
			InvisSystem.enabled = false
			return
		end
		
		local root = char2.PrimaryPart or char2:FindFirstChild("HumanoidRootPart")
		if root then
			-- Position oldRoot underground (flipped upside down)
			local cf = root.CFrame - Vector3.new(0, hum2.HipHeight + (root.Size.Y / 2) - 1 + InvisSystem.DEPTH_OFFSET, 0)
			InvisSystem.oldRoot.CFrame = cf * CFrame.Angles(math.rad(180), 0, 0)
			InvisSystem.oldRoot.Velocity = root.Velocity
			InvisSystem.oldRoot.CanCollide = false
			
			-- Make sure clone can collide so you can walk through doors/barriers
			if InvisSystem.clone and InvisSystem.clone.Parent then
				InvisSystem.clone.CanCollide = true
			end
		end
	end)
	table.insert(InvisSystem.connections, InvisSystem.mainConnection)
	
	InvisSystem.enabled = true
	InvisSystem.activating = false
	return true
end

local function deactivateInvisibility()
	InvisSystem.activating = false
	InvisSystem.forceHealth = false
	InvisSystem.healthRestorePending = false
	
	-- Restore health at the start (use original MaxHealth if boosted)
	pcall(function()
		local char = player.Character
		if char then
			local hum = char:FindFirstChild("Humanoid")
			if hum then
				local restoreHP = _invisOrigMaxHealth or hum.MaxHealth
				if _invisOrigMaxHealth then
					hum.MaxHealth = _invisOrigMaxHealth
				end
				hum.Health = restoreHP
			end
		end
	end)
	
	if InvisSystem.animTrack then
		pcall(function() InvisSystem.animTrack:Stop() end)
		pcall(function() InvisSystem.animTrack:Destroy() end)
		InvisSystem.animTrack = nil
	end
	if InvisSystem.mainConnection then
		pcall(function() InvisSystem.mainConnection:Disconnect() end)
		InvisSystem.mainConnection = nil
	end
	if InvisSystem.charConnection then
		pcall(function() InvisSystem.charConnection:Disconnect() end)
		InvisSystem.charConnection = nil
	end
	
	invisRevertClone()
	invisRemoveFolders()
	invisStopAntiDie()
	
	for _, conn in ipairs(InvisSystem.connections) do
		if conn then pcall(function() conn:Disconnect() end) end
	end
	InvisSystem.connections = {}
	InvisSystem.enabled = false
	
	-- AGGRESSIVE autosteal refresh after deactivating - clear ALL caches
	task.spawn(function()
		task.wait(0.15)
		pcall(function()
			local S = _G.S1
			if S then
				-- Clear internal steal cache
				if S.InternalStealCache then
					for k in pairs(S.InternalStealCache) do
						S.InternalStealCache[k] = nil
					end
				end
				-- Clear prompt memory cache
				if S.PromptMemoryCache then
					for k in pairs(S.PromptMemoryCache) do
						S.PromptMemoryCache[k] = nil
					end
				end
				-- Clear animals cache to force rescan
				if S.allAnimalsCache then
					for i = #S.allAnimalsCache, 1, -1 do
						table.remove(S.allAnimalsCache, i)
					end
				end
			end
		end)
		task.wait(0.15)
		-- Restart autosteal loop entirely
		if State.restartAutoStealLoop then
			pcall(State.restartAutoStealLoop)
		end
	end)
end

local function toggleInvisibility()
	if InvisSystem.enabled then
		deactivateInvisibility()
	elseif not InvisSystem.activating then
		invisRemoveFolders()
		activateInvisibility()
	end
	return InvisSystem.enabled
end

State.InvisSystem = InvisSystem
State.activateInvisibility = activateInvisibility
State.deactivateInvisibility = deactivateInvisibility
State.toggleInvisibility = toggleInvisibility

local UI = { sidePanels = {}, tabBtns = {}, tabContents = {}, keybindBtns = {}, toggles = {} }
local function getRemote(name)
	local current = ReplicatedStorage
	for _, n in ipairs({"Packages", "Net", name}) do
		current = current:WaitForChild(n, 5)
		if not current then return nil end
	end
	return current
end
local function getKeyCode(k)
	if not k or k == "" then return Enum.KeyCode.Unknown end
	local s, r = pcall(function() return Enum.KeyCode[k] end)
	return s and r or Enum.KeyCode.Unknown
end
local function getBoogieBomb()
	local char, bp = player.Character, player:FindFirstChild("Backpack")
	if char then for _, t in pairs(char:GetChildren()) do if t:IsA("Tool") and (t.Name:lower():find("boogie") or t.Name:lower():find("bomb")) then return t, true end end end
	if bp then for _, t in pairs(bp:GetChildren()) do if t:IsA("Tool") and (t.Name:lower():find("boogie") or t.Name:lower():find("bomb")) then return t, false end end end
	return nil, false
end
local function getQuantumCloner()
	local char, bp = player.Character, player:FindFirstChild("Backpack")
	if char and char:FindFirstChild("Quantum Cloner") then return char:FindFirstChild("Quantum Cloner"), true end
	if bp and bp:FindFirstChild("Quantum Cloner") then return bp:FindFirstChild("Quantum Cloner"), false end
	return nil, false
end
local function setToggle(btn, state)
	if not btn then return end
	local row = btn.Parent
	if not row or not row:IsA("Frame") then return end
	local toggleBox = row:FindFirstChild("ToggleBox")
	local check = toggleBox and toggleBox:FindFirstChild("Check")
	local label = row:FindFirstChild("Label")
	if state then
		if toggleBox then
			TweenService:Create(toggleBox, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(111, 167, 254)}):Play()
		end
		if check then check.Visible = true end
		if label then label.TextColor3 = Theme.Text end
	else
		if toggleBox then
			TweenService:Create(toggleBox, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(40, 40, 40)}):Play()
		end
		if check then check.Visible = false end
		if label then label.TextColor3 = Theme.TextDim end
	end
end
local function setStatus(l, t, c)
	if l then l.Text = t l.TextColor3 = c or Theme.On end
end
do
local SpamSteal = {
	buffer = {},
	running = false,
}
-- Remotes removed: game encrypts them now. Stealing uses proximity prompts only.
local SPAM_STEAL_CONFIG = {
	hold_time = 1.5,
	arm_offset = 53,
	finish_offset = 67,
	buffer_size = 64,
	jitter = true,
	jitter_range = 0.03,
	Net1_IdA = "",
	Net1_IdB = "",
	Net2_IdA = "",
	Net2_IdB = "",
}
local function addJitter(time)
	return time
end
local function pushBuffer(rec)
end
local function spamArm(uuid, slot, time)
	return nil -- disabled: remotes encrypted
end
local function spamPickup(uuid, slot, waitForReady)
	return false, "disabled" -- disabled: remotes encrypted
end
local function extractUUID(obj)
	local uuid_pattern = "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"
	local current = obj
	while current and current ~= Workspace and current ~= game do
		for _, attrName in ipairs({"PlotUUID", "UUID", "BaseUUID", "PlotId", "BaseId", "Id", "plotUUID", "baseUUID"}) do
			local val = current:GetAttribute(attrName)
			if val and type(val) == "string" and val:match(uuid_pattern) then
				return val
			end
		end
		if current.Name:match(uuid_pattern) then
			return current.Name
		end
		current = current.Parent
	end
	return nil
end
local function parseMPS(text)
	if not text then return 0 end
	text = tostring(text):gsub(",", ""):gsub("%$", "")
	local num, suffix = text:match("([%d%.]+)%s*([KMBTQqSsOoNnDdUu]?)")
	if not num then return 0 end
	num = tonumber(num) or 0
	suffix = (suffix or ""):upper()
	local multipliers = {
		[""] = 1, ["K"] = 1e3, ["M"] = 1e6, ["B"] = 1e9, ["T"] = 1e12,
		["Q"] = 1e15, ["S"] = 1e21, ["O"] = 1e27, ["N"] = 1e30, ["D"] = 1e33, ["U"] = 1e36,
	}
	return num * (multipliers[suffix] or 1)
end
local function formatNumber(num)
	if not num or num == 0 then return "0" end
	local suffixes = {"", "K", "M", "B", "T", "Q", "Qi", "Sx", "Sp", "Oc", "No", "Dc"}
	local suffixIndex = 1
	while num >= 1000 and suffixIndex < #suffixes do
		num = num / 1000
		suffixIndex = suffixIndex + 1
	end
	if num >= 100 then
		return string.format("%.0f%s", num, suffixes[suffixIndex])
	elseif num >= 10 then
		return string.format("%.1f%s", num, suffixes[suffixIndex])
	else
		return string.format("%.2f%s", num, suffixes[suffixIndex])
	end
end
local function getSlotModel(prompt)
	local current = prompt
	while current and current ~= Workspace do
		if current:IsA("Model") and current.Parent and current.Parent.Name == "AnimalPodiums" then
			return current
		end
		current = current.Parent
	end
	return nil
end
local function findOverheadTemplateNear(position, maxDist)
	maxDist = maxDist or 15
	local debris = Workspace:FindFirstChild("Debris")
	if not debris then return nil end
	local closest, closestDist = nil, maxDist
	for _, o in ipairs(debris:GetChildren()) do
		if o.Name == "FastOverheadTemplate" and o:IsA("BasePart") then
			local dist = (o.Position - position).Magnitude
			if dist < closestDist then
				closestDist = dist
				closest = o
			end
		end
	end
	return closest
end
local function getPetInfoFromPrompt(prompt)
	local mps = 0
	local slot = 1
	local slotModel = getSlotModel(prompt)
	if slotModel then
		local slotNum = tonumber(slotModel.Name)
		if slotNum then slot = slotNum end
		local podiumPos = slotModel:GetPivot().Position
		local overhead = findOverheadTemplateNear(podiumPos)
		if overhead then
			local gui = overhead:FindFirstChild("GUI")
			if gui then
				local gen = gui:FindFirstChild("Generation")
				if gen and gen:IsA("TextLabel") then
					local parsed = parseMPS(gen.Text)
					if parsed > mps then mps = parsed end
				end
			end
		end
		if mps == 0 then
			for _, desc in ipairs(slotModel:GetDescendants()) do
				if desc:IsA("TextLabel") or desc:IsA("TextButton") then
					local text = desc.Text:lower()
					if text:find("/s") or text:find("per sec") or text:find("mps") then
						local parsed = parseMPS(desc.Text)
						if parsed > mps then mps = parsed end
					end
				end
			end
		end
	end
	return mps, slot
end
local function getPetNameFromPrompt(prompt)
	if prompt.ObjectText and #prompt.ObjectText > 0 then
		local text = prompt.ObjectText
		if not text:find("Steal") and not text:find("Hold") and #text < 30 then
			return text
		end
	end
	local slotModel = getSlotModel(prompt)
	if not slotModel then return "Pet" end
	local podiumPos = slotModel:GetPivot().Position
	local overhead = findOverheadTemplateNear(podiumPos)
	if overhead then
		local gui = overhead:FindFirstChild("GUI")
		if gui then
			local displayName = gui:FindFirstChild("DisplayName")
			if displayName and displayName:IsA("TextLabel") and displayName.Text and #displayName.Text > 0 then
				return displayName.Text
			end
		end
	end
	for _, desc in ipairs(slotModel:GetDescendants()) do
		if desc:IsA("TextLabel") and desc.Name == "PetName" then
			return desc.Text
		end
	end
	for _, desc in ipairs(slotModel:GetDescendants()) do
		if desc:IsA("TextLabel") and desc.Name == "DisplayName" then
			return desc.Text
		end
	end
	for _, desc in ipairs(slotModel:GetDescendants()) do
		if desc:IsA("BillboardGui") then
			for _, child in ipairs(desc:GetDescendants()) do
				if child:IsA("TextLabel") then
					local text = child.Text
					if text and #text > 0 and #text < 30 then
						if not text:find("/s") and not text:find("$") and not text:find("%%") and not text:find("Steal") and not text:find("Hold") then
							return text
						end
					end
				end
			end
		end
	end
	for _, desc in ipairs(slotModel:GetDescendants()) do
		if desc:IsA("Model") and desc.Name ~= "Base" and desc.Name ~= "Spawn" then
			local name = desc.Name
			if #name > 2 and #name < 30 and not name:match("^%d+$") then
				if AnimalsData and AnimalsData[name] then
					return AnimalsData[name].DisplayName or name
				end
				return name
			end
		end
	end
	for _, desc in ipairs(slotModel:GetDescendants()) do
		if desc:IsA("TextLabel") then
			local text = desc.Text
			if text and #text > 0 and #text < 25 then
				if not text:find("/s") and not text:find("$") and not text:find("%%") and not text:find("Steal") and not text:find("Hold") and not text:find("E%]") then
					return text
				end
			end
		end
	end
	return "Pet"
end
end
do
_G.S1 = {}
local Scanner = _G.S1
Scanner.Packages = ReplicatedStorage:FindFirstChild("Packages")
Scanner.Datas = ReplicatedStorage:FindFirstChild("Datas")
Scanner.Shared = ReplicatedStorage:FindFirstChild("Shared")
Scanner.Utils = ReplicatedStorage:FindFirstChild("Utils")
pcall(function()
	if Scanner.Packages then Scanner.Synchronizer = require(Scanner.Packages:FindFirstChild("Synchronizer")) end
	if Scanner.Datas then Scanner.AnimalsData = require(Scanner.Datas:FindFirstChild("Animals")) end
	if Scanner.Shared then Scanner.AnimalsShared = require(Scanner.Shared:FindFirstChild("Animals")) end
	if Scanner.Utils then Scanner.NumberUtils = require(Scanner.Utils:FindFirstChild("NumberUtils")) end
end)
local Synchronizer, AnimalsData = Scanner.Synchronizer, Scanner.AnimalsData
local AnimalsShared, NumberUtils = Scanner.AnimalsShared, Scanner.NumberUtils
Scanner.allAnimalsCache = {}
Scanner.InternalStealCache = {}
Scanner.PromptMemoryCache = {}
Scanner.plotChannels = {}
Scanner.lastAnimalData = {}
local allAnimalsCache = Scanner.allAnimalsCache
local InternalStealCache = Scanner.InternalStealCache
local PromptMemoryCache = Scanner.PromptMemoryCache
local plotChannels = Scanner.plotChannels
local lastAnimalData = Scanner.lastAnimalData
local function isMyBaseAnimal(animalData)
	if not animalData or not animalData.plot then return false end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return false end
	local plot = plots:FindFirstChild(animalData.plot)
	if not plot then return false end
	if Synchronizer then
		local channel = Synchronizer:Get(plot.Name)
		if channel then
			local owner = channel:Get("Owner")
			if owner then
				if typeof(owner) == "Instance" and owner:IsA("Player") then
					return owner.UserId == player.UserId
				elseif typeof(owner) == "table" and owner.UserId then
					return owner.UserId == player.UserId
				elseif typeof(owner) == "Instance" then
					return owner == player
				end
			end
		end
	end
	local sign = plot:FindFirstChild("PlotSign")
	if sign then
		local yourBase = sign:FindFirstChild("YourBase")
		if yourBase and yourBase:IsA("BillboardGui") then
			return yourBase.Enabled == true
		end
	end
	return false
end
local function getAnimalHash(animalList)
	if not animalList then return "" end
	local hash = ""
	for slot, data in pairs(animalList) do
		if type(data) == "table" then
			hash = hash .. tostring(slot) .. tostring(data.Index) .. tostring(data.Mutation)
		end
	end
	return hash
end
local function getMPSFromOverhead(plotName, slotNum)
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local plot = plots:FindFirstChild(plotName)
	if not plot then return nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if not podiums then return nil end
	local podium = podiums:FindFirstChild(tostring(slotNum))
	if not podium then return nil end
	local podiumPos = podium:GetPivot().Position
	local debris = Workspace:FindFirstChild("Debris")
	if not debris then return nil end
	local closest, closestDist = nil, 15
	for _, o in ipairs(debris:GetChildren()) do
		if o.Name == "FastOverheadTemplate" and o:IsA("BasePart") then
			local dist = (o.Position - podiumPos).Magnitude
			if dist < closestDist then
				closestDist = dist
				closest = o
			end
		end
	end
	if closest then
		local gui = closest:FindFirstChild("GUI")
		if gui then
			local gen = gui:FindFirstChild("Generation")
			if gen and gen:IsA("TextLabel") then
				return parseMPS(gen.Text), gen.Text
			end
		end
	end
	return nil
end
local function scanSinglePlot(plot)
	pcall(function()
		local plotUID = plot.Name
		local channel = Synchronizer:Get(plotUID)
		if not channel then return end
		local animalList = channel:Get("AnimalList")
		local currentHash = getAnimalHash(animalList)
		if lastAnimalData[plotUID] == currentHash then return end
		lastAnimalData[plotUID] = currentHash
		for i = #allAnimalsCache, 1, -1 do
			if allAnimalsCache[i].plot == plot.Name then
				table.remove(allAnimalsCache, i)
			end
		end
		local owner = channel:Get("Owner")
		if not owner or not Players:FindFirstChild(owner.Name) then
			for i = #allAnimalsCache, 1, -1 do
				if allAnimalsCache[i].plot == plot.Name then
					table.remove(allAnimalsCache, i)
				end
			end
			return
		end
		local ownerName = owner and owner.Name or "Unknown"
		if not animalList then return end
		for slot, animalData in pairs(animalList) do
			if type(animalData) == "table" then
				local isFusing = animalData.Fusing or animalData.IsFusing or animalData.FusingWith
				if animalData.FuseEndTime then
					local now = workspace:GetServerTimeNow()
					if animalData.FuseEndTime > now then
						isFusing = true
					end
				end
				if isFusing then
					continue
				end
				local animalName = animalData.Index
				local animalInfo = AnimalsData[animalName]
				if animalInfo then
					local mutation = animalData.Mutation or "None"
					local genValue = AnimalsShared:GetGeneration(animalName, animalData.Mutation, animalData.Traits, nil)
					local genText = "$" .. NumberUtils:ToString(genValue) .. "/s"
					if not genValue or genValue == 0 then
						local overheadMPS, overheadText = getMPSFromOverhead(plot.Name, slot)
						if overheadMPS and overheadMPS > 0 then
							genValue = overheadMPS
							genText = overheadText or ("$" .. NumberUtils:ToString(genValue) .. "/s")
						end
					end
					if ownerName ~= player.Name then
						-- Cache podium position for fast TP
						local podiumPos = nil
						local podiums = plot:FindFirstChild("AnimalPodiums")
						if podiums then
							local podium = podiums:FindFirstChild(tostring(slot))
							if podium then pcall(function() podiumPos = podium:GetPivot().Position end) end
						end
						table.insert(allAnimalsCache, {
							name = animalInfo.DisplayName or animalName,
							genText = genText,
							genValue = genValue,
							mutation = mutation,
							owner = ownerName,
							plot = plot.Name,
							slot = tostring(slot),
							uid = plot.Name .. "_" .. tostring(slot),
							isFusing = false,
							position = podiumPos,
						})
					end
				end
			end
		end
		table.sort(allAnimalsCache, function(a, b) return a.genValue > b.genValue end)
	end)
end
local function setupPlotListener(plot)
	if plotChannels[plot.Name] then return end
	-- Use Synchronizer:Wait() to yield until channel exists (replaces retry loop)
	local channel
	local success, result = pcall(function()
		return Synchronizer:Wait(plot.Name)
	end)
	if success and result then
		channel = result
	end
	if not channel then return end
	plotChannels[plot.Name] = true
	scanSinglePlot(plot)
	pcall(function()
		channel:OnChange("AnimalList", function()
			task.wait(0.1)
			lastAnimalData[plot.Name] = nil
			scanSinglePlot(plot)
		end)
	end)
	plot.DescendantAdded:Connect(function()
		task.wait(0.1)
		lastAnimalData[plot.Name] = nil
		scanSinglePlot(plot)
	end)
	plot.DescendantRemoving:Connect(function()
		task.wait(0.1)
		lastAnimalData[plot.Name] = nil
		scanSinglePlot(plot)
	end)
	task.spawn(function()
		while plot.Parent and plotChannels[plot.Name] do
			task.wait(1.5)
			lastAnimalData[plot.Name] = nil
			scanSinglePlot(plot)
		end
	end)
end
local function initializePlotScanner()
	local plots = Workspace:WaitForChild("Plots", 3)
	if not plots then return end
	for _, plot in ipairs(plots:GetChildren()) do
		setupPlotListener(plot)
	end
	plots.ChildAdded:Connect(function(plot)
		task.wait(0.5)
		setupPlotListener(plot)
	end)
	plots.ChildRemoved:Connect(function(plot)
		plotChannels[plot.Name] = nil
		lastAnimalData[plot.Name] = nil
		for i = #allAnimalsCache, 1, -1 do
			if allAnimalsCache[i].plot == plot.Name then
				table.remove(allAnimalsCache, i)
			end
		end
	end)
	player.CharacterAdded:Connect(function()
		task.wait(1)
		for _, plot in ipairs(plots:GetChildren()) do
			pcall(function() scanSinglePlot(plot) end)
		end
		pcall(scanFromOverheadTemplates)
	end)
end
local function scanFromOverheadTemplates()
	local debris = Workspace:FindFirstChild("Debris")
	if not debris then return end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return end
	local plotOwners = {}
	for _, plot in ipairs(plots:GetChildren()) do
		pcall(function()
			local channel = Synchronizer:Get(plot.Name)
			if channel then
				local owner = channel:Get("Owner")
				if owner and owner.Name then
					plotOwners[plot.Name] = owner.Name
				end
			end
		end)
	end
	local tempCache = {}
	for _, overhead in ipairs(debris:GetChildren()) do
		if overhead.Name == "FastOverheadTemplate" and overhead:IsA("BasePart") then
			local gui = overhead:FindFirstChild("GUI")
			if not gui then continue end
			local gen = gui:FindFirstChild("Generation")
			local displayName = gui:FindFirstChild("DisplayName")
			local stolen = gui:FindFirstChild("Stolen")
			local mutation = gui:FindFirstChild("Mutation")
			local rarity = gui:FindFirstChild("Rarity")
			if gen and gen:IsA("TextLabel") and gen.Text and #gen.Text > 0 then
				if stolen and stolen:IsA("TextLabel") and stolen.Visible == true then
					continue
				end
				local mps = parseMPS(gen.Text)
				if mps <= 0 then continue end
				local minTPValue = config.minTPValue or 10000000
				if mps < minTPValue then continue end
				local petName = displayName and displayName:IsA("TextLabel") and displayName.Text or "Pet"
				local mutationText = mutation and mutation:IsA("TextLabel") and mutation.Text or "None"
				local rarityText = rarity and rarity:IsA("TextLabel") and rarity.Text or "Common"
				local mutLower = mutationText:lower()
				if mutLower:find("fusing") or mutLower:find("fuse") then
					continue
				end
				local overheadPos = overhead.Position
				local closestPlot, closestSlot, closestDist = nil, nil, 50
				for _, plot in ipairs(plots:GetChildren()) do
					local podiums = plot:FindFirstChild("AnimalPodiums")
					if podiums then
						for _, podium in ipairs(podiums:GetChildren()) do
							if podium:IsA("Model") then
								pcall(function()
									local podiumPos = podium:GetPivot().Position
									local dx = podiumPos.X - overheadPos.X
									local dz = podiumPos.Z - overheadPos.Z
									local dist = math.sqrt(dx*dx + dz*dz)
									if dist < closestDist then
										closestDist = dist
										closestPlot = plot
										closestSlot = podium.Name
									end
								end)
							end
						end
					end
				end
				if closestPlot and closestSlot then
					local ownerName = plotOwners[closestPlot.Name] or "Unknown"
					local ownerInServer = ownerName ~= "Unknown" and Players:FindFirstChild(ownerName) ~= nil
					local isFusing = false
					pcall(function()
						local channel = Synchronizer:Get(closestPlot.Name)
						if channel then
							local animalList = channel:Get("AnimalList")
							if animalList then
								local slotNum = tonumber(closestSlot)
								if slotNum and animalList[slotNum] then
									local ad = animalList[slotNum]
									if ad.Fusing or ad.IsFusing or ad.FusingWith then
										isFusing = true
									end
									if ad.FuseEndTime and ad.FuseEndTime > workspace:GetServerTimeNow() then
										isFusing = true
									end
								end
							end
						end
					end)
					if ownerInServer and not isFusing and ownerName ~= player.Name then
						table.insert(tempCache, {
							name = petName,
							genText = gen.Text,
							genValue = mps,
							mutation = mutationText,
							owner = ownerName,
							plot = closestPlot.Name,
							slot = closestSlot,
							uid = closestPlot.Name .. "_" .. closestSlot,
							isFusing = false,
							overheadPart = overhead,
							position = overheadPos, -- XYZ from overhead template
						})
					end
				end
			end
		end
	end
	table.sort(tempCache, function(a, b) return a.genValue > b.genValue end)
	for _, newPet in ipairs(tempCache) do
		local found = false
		for i, existingPet in ipairs(allAnimalsCache) do
			if existingPet.uid == newPet.uid then
				if newPet.genValue > existingPet.genValue then
					allAnimalsCache[i] = newPet
				end
				found = true
				break
			end
		end
		if not found then
			table.insert(allAnimalsCache, newPet)
		end
	end
	table.sort(allAnimalsCache, function(a, b) return a.genValue > b.genValue end)
end
task.spawn(function()
	task.wait(2)
	while true do
		local anyStealEnabled = config.autoStealEnabled or config.autoStealNearest or config.autoStealPriority or config.autoStealTarget or config.stealTargetPriority or config.lineToHighestEnabled
		if anyStealEnabled then
			pcall(scanFromOverheadTemplates)
		end
		task.wait(1)
	end
end)
task.spawn(function()
	local debris = Workspace:WaitForChild("Debris", 3)
	if debris then
		debris.ChildAdded:Connect(function(child)
			if child.Name == "FastOverheadTemplate" then
				task.wait(0.2)
				pcall(scanFromOverheadTemplates)
			end
		end)
	end
end)
local function isAnimalFusing(animalData)
	if not animalData then return false end
	if animalData.isFusing then return true end
	local channel = Synchronizer:Get(animalData.plot)
	if not channel then return false end
	local animalList = channel:Get("AnimalList")
	if not animalList then return false end
	local slotNum = tonumber(animalData.slot)
	local data = animalList[slotNum]
	if not data then return false end
	if data.Fusing or data.IsFusing or data.FusingWith then
		return true
	end
	if data.FuseEndTime then
		local now = workspace:GetServerTimeNow()
		if data.FuseEndTime > now then
			return true
		end
	end
	return false
end
local function getTop5Pets()
	local topPets = {}
	local maxPets = config.miniGuiPetCount or 5
	local minTPValue = config.minTPValue or 10000000
	for _, animalData in ipairs(allAnimalsCache) do
		local ownerInServer = animalData.owner and Players:FindFirstChild(animalData.owner)
		local meetsMinValue = animalData.genValue and animalData.genValue >= minTPValue
		if animalData.owner ~= player.Name and not isAnimalFusing(animalData) and ownerInServer and meetsMinValue then
			table.insert(topPets, animalData)
		end
		if #topPets >= maxPets then break end
	end
	return topPets
end
local function findPromptForAnimal(animalData)
	if not animalData then return nil end
	local cached = PromptMemoryCache[animalData.uid]
	if cached and cached.Parent then return cached end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local plot = plots:FindFirstChild(animalData.plot)
	if not plot then return nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if not podiums then return nil end
	local podium = podiums:FindFirstChild(animalData.slot)
	if not podium then return nil end
	local base = podium:FindFirstChild("Base")
	if base then
		local spawn = base:FindFirstChild("Spawn")
		if spawn then
			local attach = spawn:FindFirstChild("PromptAttachment")
			if attach then
				for _, p in ipairs(attach:GetChildren()) do
					if p:IsA("ProximityPrompt") then
						PromptMemoryCache[animalData.uid] = p
						return p
					end
				end
			end
		end
	end
	for _, descendant in ipairs(podium:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") then
			PromptMemoryCache[animalData.uid] = descendant
			return descendant
		end
	end
	return nil
end
-- STEAL TIMING - server needs ~1.3s hold minimum
local STEAL_HOLD_TIME = 1.3
local STEAL_COOLDOWN = 0.02
local baseHubDuration = STEAL_HOLD_TIME + STEAL_COOLDOWN

do -- scope block to reduce local register count
local stealReady = true
local stealStartTime = nil

local function executeStealAsync(prompt, animalData)
	if not stealReady then return false end
	stealReady = false
	stealStartTime = tick()

	task.spawn(function()
		local savedPlot = animalData and animalData.plot
		local savedSlot = animalData and animalData.slot

		pcall(firesignal, prompt.PromptButtonHoldBegan)

		local holdStart = tick()
		local activePrompt = prompt
		local promptGone = false
		local goneAt = nil

		local destroyConn
		destroyConn = prompt.AncestryChanged:Connect(function(_, parent)
			if not parent then
				promptGone = true
				goneAt = tick()
			end
		end)

		local newPromptConn
		if savedPlot and savedSlot then
			local plots = Workspace:FindFirstChild("Plots")
			local plot = plots and plots:FindFirstChild(savedPlot)
			local podiums = plot and plot:FindFirstChild("AnimalPodiums")
			local podium = podiums and podiums:FindFirstChild(savedSlot)
			if podium then
				newPromptConn = podium.DescendantAdded:Connect(function(desc)
					if desc:IsA("ProximityPrompt") and promptGone then
						activePrompt = desc
						promptGone = false
						goneAt = nil
						holdStart = tick()
						stealStartTime = tick()
						pcall(firesignal, desc.PromptButtonHoldBegan)
						if destroyConn then destroyConn:Disconnect() end
						destroyConn = desc.AncestryChanged:Connect(function(_, parent)
							if not parent then
								promptGone = true
								goneAt = tick()
							end
						end)
					end
				end)
			end
		end

		while (tick() - holdStart) < STEAL_HOLD_TIME do
			task.wait(0.05)
			if promptGone then
				holdStart = holdStart + 0.05
				if goneAt and (tick() - goneAt) > 6.5 then
					break
				end
			end
		end

		if destroyConn then destroyConn:Disconnect() end
		if newPromptConn then newPromptConn:Disconnect() end

		pcall(firesignal, activePrompt.Triggered)

		task.wait(STEAL_COOLDOWN)
		stealReady = true
		stealStartTime = nil
	end)

	return true
end

Scanner.getStealState = function()
	return stealReady, stealStartTime
end
local function attemptSteal(prompt, animalData)
	if not prompt or not prompt.Parent then
		return false
	end
	return executeStealAsync(prompt, animalData)
end
local function attemptCallbackSteal(prompt, animalData)
	return attemptSteal(prompt, animalData)
end
local function prebuildStealCallbacks()
end
local function getAnimalPosition(animalData)
	-- Use cached position from Synchronizer scan if available
	if animalData.position then return animalData.position end
	-- Get accurate position by averaging all BaseParts in podium slot
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local plot = plots:FindFirstChild(animalData.plot)
	if not plot then return nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if not podiums then return nil end
	local folder = podiums:FindFirstChild(animalData.slot)
	if not folder then return nil end
	local total, count = Vector3.zero, 0
	for _, child in ipairs(folder:GetDescendants()) do
		if child:IsA("BasePart") then
			total = total + child.Position
			count = count + 1
		end
	end
	return count > 0 and (total / count) or nil
end
local function getAnimalModel(animalData)
	if not animalData then return nil, nil end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil, nil end
	local plot = plots:FindFirstChild(animalData.plot)
	if not plot then return nil, nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if not podiums then return nil, nil end
	local podium = podiums:FindFirstChild(animalData.slot)
	if not podium then return nil, nil end
	for _, child in ipairs(podium:GetDescendants()) do
		if child:IsA("Model") and child:FindFirstChildOfClass("Humanoid") then
			local rootPart = child:FindFirstChild("HumanoidRootPart") or child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")
			return child, rootPart
		end
	end
	for _, child in ipairs(podium:GetDescendants()) do
		if child:IsA("Model") then
			local rootPart = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")
			if rootPart then return child, rootPart end
		end
	end
	local base = podium:FindFirstChild("Base")
	if base then
		local spawn = base:FindFirstChild("Spawn")
		if spawn and spawn:IsA("BasePart") then return nil, spawn end
	end
	return nil, nil
end
Scanner.getAnimalModel = getAnimalModel
local function getNearestAnimal()
	local char = player.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	local nearest = nil
	local minDist = math.huge
	for _, animalData in ipairs(allAnimalsCache) do
		local ownerInServer = animalData.owner and Players:FindFirstChild(animalData.owner)
		if animalData.owner ~= player.Name and not isAnimalFusing(animalData) and ownerInServer then
			local pos = getAnimalPosition(animalData)
			if pos then
				local dist = (hrp.Position - pos).Magnitude
				if dist < minDist then
					minDist = dist
					nearest = animalData
				end
			end
		end
	end
	return nearest
end
local function getPriorityAnimal()
	-- Collect all priority pets in server
	local priorityPetsInServer = {}
	
	for _, prioName in ipairs(config.priorityPets or {}) do
		for _, animalData in ipairs(allAnimalsCache) do
			local ownerInServer = animalData.owner and Players:FindFirstChild(animalData.owner)
			if animalData.owner ~= player.Name and not isAnimalFusing(animalData) and ownerInServer then
				if animalData.name then
					local animalLower = animalData.name:lower()
					local prioLower = prioName:lower()
					if animalLower == prioLower or animalLower:find(prioLower, 1, true) or prioLower:find(animalLower, 1, true) then
						-- Check if not already added
						local alreadyAdded = false
						for _, existing in ipairs(priorityPetsInServer) do
							if existing.plot == animalData.plot and existing.slot == animalData.slot then
								alreadyAdded = true
								break
							end
						end
						if not alreadyAdded then
							table.insert(priorityPetsInServer, animalData)
						end
					end
				end
			end
		end
	end
	
	if #priorityPetsInServer == 0 then return nil end
	
	-- If priorityByValue is enabled, sort by value and return highest
	if config.priorityByValue then
		table.sort(priorityPetsInServer, function(a, b)
			return (a.genValue or 0) > (b.genValue or 0)
		end)
		return priorityPetsInServer[1]
	end
	
	-- Otherwise, return first one found (strict priority order)
	-- We need to re-check in priority order
	for _, prioName in ipairs(config.priorityPets or {}) do
		for _, animalData in ipairs(priorityPetsInServer) do
			if animalData.name then
				local animalLower = animalData.name:lower()
				local prioLower = prioName:lower()
				if animalLower == prioLower or animalLower:find(prioLower, 1, true) or prioLower:find(animalLower, 1, true) then
					return animalData
				end
			end
		end
	end
	
	return priorityPetsInServer[1]
end
local function getTargetAnimal(targetName)
	if not targetName or targetName == "" then return nil end
	targetName = targetName:lower():gsub("^%s*(.-)%s*$", "%1")
	for _, animalData in ipairs(allAnimalsCache) do
		local ownerInServer = animalData.owner and Players:FindFirstChild(animalData.owner)
		if animalData.owner ~= player.Name and not isAnimalFusing(animalData) and ownerInServer then
			if animalData.name and animalData.name:lower() == targetName then
				return animalData
			end
		end
	end
	for _, animalData in ipairs(allAnimalsCache) do
		local ownerInServer = animalData.owner and Players:FindFirstChild(animalData.owner)
		if animalData.owner ~= player.Name and not isAnimalFusing(animalData) and ownerInServer then
			if animalData.name then
				local animalLower = animalData.name:lower()
				if animalLower:find(targetName, 1, true) then
					return animalData
				end
			end
		end
	end
	for _, animalData in ipairs(allAnimalsCache) do
		local ownerInServer = animalData.owner and Players:FindFirstChild(animalData.owner)
		if animalData.owner ~= player.Name and not isAnimalFusing(animalData) and ownerInServer then
			if animalData.owner and animalData.owner:lower():find(targetName, 1, true) then
				return animalData
			end
		end
	end
	return nil
end
State.fixCarpetGlitch = function()
	task.spawn(function()
		local char = player.Character
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		local carpet = char:FindFirstChild("Flying Carpet")
		if not carpet then return end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local vel = hrp.AssemblyLinearVelocity
		if math.abs(vel.Y) < 1 and hum.MoveDirection.Magnitude > 0.1 then
			local bp = player:FindFirstChild("Backpack")
			if bp then
				carpet.Parent = bp
				task.wait(0.1)
				hum:EquipTool(carpet)
			end
		end
	end)
end
local fixCarpetGlitch = State.fixCarpetGlitch
local function getTopStealTargets()
	local topPets = getTop5Pets()
	local targets = {}
	for i, pet in ipairs(topPets) do
		if not isAnimalFusing(pet) then
			local prompt = findPromptForAnimal(pet)
			if prompt then
				table.insert(targets, {
					prompt = prompt,
					uuid = pet.plot,
					mps = pet.genValue,
					mpsText = pet.genText,
					slot = tonumber(pet.slot) or 1,
					petName = pet.name,
					owner = pet.owner,
					animalData = pet
				})
			end
		end
	end
	return targets
end

local function getPriorityStealTargets()
	local topPets = getTop5Pets()
	local targets = {}

	local function getPriorityRank(petName)
		if not petName or not config.priorityPets or #config.priorityPets == 0 then return 999 end
		local lowerPet = petName:lower()
		for i, priorityName in ipairs(config.priorityPets) do
			local lowerPrio = priorityName:lower()
			if lowerPet == lowerPrio or lowerPet:find(lowerPrio, 1, true) or lowerPrio:find(lowerPet, 1, true) then
				return i
			end
		end
		return 999
	end

	local matchingPets = {}
	for i, pet in ipairs(topPets) do
		if not isAnimalFusing(pet) then
			local rank = getPriorityRank(pet.name)
			if rank < 999 then
				local prompt = findPromptForAnimal(pet)
				if prompt then
					table.insert(matchingPets, {
						prompt = prompt,
						uuid = pet.plot,
						mps = pet.genValue,
						mpsText = pet.genText,
						slot = tonumber(pet.slot) or 1,
						petName = pet.name,
						owner = pet.owner,
						animalData = pet,
						priorityRank = rank
					})
				end
			end
		end
	end

	-- Sort based on priorityByValue setting
	if config.priorityByValue then
		-- Sort by M/S value (highest first)
		table.sort(matchingPets, function(a, b)
			return (a.mps or 0) > (b.mps or 0)
		end)
	else
		-- Sort by priority rank (strict order)
		table.sort(matchingPets, function(a, b)
			return a.priorityRank < b.priorityRank
		end)
	end

	return matchingPets
end
local function getSelectedStealTarget()
	local targets = getTopStealTargets()
	if #targets == 0 then return nil end
	local index = math.min(State.selectedStealIndex, #targets)
	return targets[index]
end
local function getHighestMPSSteal()
	return getSelectedStealTarget()
end
local function doSpamSteal()
	local target = getHighestMPSSteal()
	if target and target.prompt then
		return attemptCallbackSteal(target.prompt, target.animalData), target
	elseif target and target.animalData then
		local prompt = findPromptForAnimal(target.animalData)
		if prompt then
			return attemptCallbackSteal(prompt, target.animalData), target
		end
	end
	return false, nil
end
local function doLegacySpamSteal()
	local target = getHighestMPSSteal()
	if target then
		spamArm(target.uuid, target.slot)
		spamPickup(target.uuid, target.slot, true)
		return true, target
	end
	return false
end
task.spawn(initializePlotScanner)
task.spawn(function()
	while task.wait(2) do
		local anyStealEnabled = config.autoStealEnabled or config.autoStealNearest or config.autoStealPriority or config.autoStealTarget or config.stealTargetPriority
		if anyStealEnabled then
			prebuildStealCallbacks()
		end
	end
end)
task.spawn(function()
	local lastPetCount = 0
	local emptyCount = 0
	while true do
		task.wait(5)
		if config.autoStealEnabled then
			local petCount = #allAnimalsCache
			local plots = Workspace:FindFirstChild("Plots")
			local plotCount = plots and #plots:GetChildren() or 0
			if plotCount > 0 and petCount == 0 then
				emptyCount = emptyCount + 1
				if emptyCount >= 3 then
					for k in pairs(allAnimalsCache) do allAnimalsCache[k] = nil end
					for k in pairs(plotChannels) do plotChannels[k] = nil end
					for k in pairs(lastAnimalData) do lastAnimalData[k] = nil end
					for k in pairs(PromptMemoryCache) do PromptMemoryCache[k] = nil end
					for k in pairs(InternalStealCache) do InternalStealCache[k] = nil end
					task.spawn(initializePlotScanner)
					emptyCount = 0
				end
			else
				emptyCount = 0
			end
			lastPetCount = petCount
		end
	end
end)
Scanner.isMyBaseAnimal = isMyBaseAnimal
Scanner.getAnimalHash = getAnimalHash
Scanner.getMPSFromOverhead = getMPSFromOverhead
Scanner.scanSinglePlot = scanSinglePlot
Scanner.setupPlotListener = setupPlotListener
Scanner.initializePlotScanner = initializePlotScanner
Scanner.scanFromOverheadTemplates = scanFromOverheadTemplates
Scanner.isAnimalFusing = isAnimalFusing
Scanner.getTop5Pets = getTop5Pets
Scanner.findPromptForAnimal = findPromptForAnimal
Scanner.buildStealCallbacks = buildStealCallbacks
Scanner.runCallbackList = runCallbackList
Scanner.executeStealAsync = executeStealAsync
Scanner.attemptSteal = attemptSteal
Scanner.attemptCallbackSteal = attemptCallbackSteal
Scanner.prebuildStealCallbacks = prebuildStealCallbacks
Scanner.getAnimalPosition = getAnimalPosition
Scanner.getNearestAnimal = getNearestAnimal
Scanner.getPriorityAnimal = getPriorityAnimal
Scanner.getTargetAnimal = getTargetAnimal
Scanner.getTopStealTargets = getTopStealTargets
Scanner.getPriorityStealTargets = getPriorityStealTargets
Scanner.getSelectedStealTarget = getSelectedStealTarget
Scanner.getHighestMPSSteal = getHighestMPSSteal
Scanner.doSpamSteal = doSpamSteal
Scanner.doLegacySpamSteal = doLegacySpamSteal
end
do
local Scanner = _G.S1
local function getScanner()
	return _G.S1
end
local lineToStealing = {
	currentTargetUID = nil,
	currentTargetSlot = nil,
	currentTargetPlot = nil,
	beam = nil,
	attachment0 = nil,
	attachment1 = nil
}
function clearLineToStealing()
	if lineToStealing.beam then
		pcall(function() lineToStealing.beam:Destroy() end)
		lineToStealing.beam = nil
	end
	if lineToStealing.attachment0 then
		pcall(function() lineToStealing.attachment0:Destroy() end)
		lineToStealing.attachment0 = nil
	end
	if lineToStealing.attachment1 then
		pcall(function() lineToStealing.attachment1:Destroy() end)
		lineToStealing.attachment1 = nil
	end
	lineToStealing.currentTargetUID = nil
	lineToStealing.currentTargetSlot = nil
	lineToStealing.currentTargetPlot = nil
end
local function updateLineToStealing(animalData)
	if not animalData then
		clearLineToStealing()
		return
	end
	local targetUID = animalData.uid
	local targetSlot = animalData.slot
	local targetPlot = animalData.plot
	local targetChanged = (lineToStealing.currentTargetUID ~= targetUID) or
	                      (lineToStealing.currentTargetSlot ~= targetSlot) or
	                      (lineToStealing.currentTargetPlot ~= targetPlot)
	if targetChanged then
		clearLineToStealing()
		lineToStealing.currentTargetUID = targetUID
		lineToStealing.currentTargetSlot = targetSlot
		lineToStealing.currentTargetPlot = targetPlot
	end
	local model, part = Scanner.getAnimalModel(animalData)
	if not part then
		local plots = Workspace:FindFirstChild("Plots")
		if plots then
			local plot = plots:FindFirstChild(animalData.plot)
			if plot then
				local podiums = plot:FindFirstChild("AnimalPodiums")
				if podiums then
					local podium = podiums:FindFirstChild(animalData.slot)
					if podium then
						part = podium:FindFirstChildWhichIsA("BasePart", true)
					end
				end
			end
		end
	end
	if not part then
		clearLineToStealing()
		return
	end
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then
		clearLineToStealing()
		return
	end
	if not lineToStealing.beam then
		local att0 = Instance.new("Attachment")
		att0.Name = "LineToStealAtt0"
		att0.Parent = hrp
		lineToStealing.attachment0 = att0
		local att1 = Instance.new("Attachment")
		att1.Name = "LineToStealAtt1"
		att1.Parent = part
		lineToStealing.attachment1 = att1
		local beam = Instance.new("Beam")
		beam.Name = "LineToStealBeam"
		beam.Attachment0 = att0
		beam.Attachment1 = att1
		beam.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0))
		beam.Transparency = NumberSequence.new(0.2)
		beam.Width0 = 0.5
		beam.Width1 = 0.5
		beam.FaceCamera = true
		beam.Segments = 1
		beam.Parent = hrp
		lineToStealing.beam = beam
	else
		-- If attachments got destroyed (e.g. after ragdoll/death), clear and recreate next frame
		if lineToStealing.attachment0 and not lineToStealing.attachment0.Parent then
			clearLineToStealing()
			return
		end
		if lineToStealing.attachment1 and not lineToStealing.attachment1.Parent then
			clearLineToStealing()
			return
		end
		if lineToStealing.attachment1 and lineToStealing.attachment1.Parent ~= part then
			pcall(function() lineToStealing.attachment1.Parent = part end)
		end
		if lineToStealing.attachment0 and lineToStealing.attachment0.Parent ~= hrp then
			pcall(function() lineToStealing.attachment0.Parent = hrp end)
		end
	end
end
local lineToHighest = {
	beam = nil,
	attachment0 = nil,
	attachment1 = nil,
	currentAnimalUID = nil,
	currentAnimalSlot = nil,
	currentAnimalPlot = nil
}
function clearLineToHighest()
	if lineToHighest.beam then
		pcall(function() lineToHighest.beam:Destroy() end)
		lineToHighest.beam = nil
	end
	if lineToHighest.attachment0 then
		pcall(function() lineToHighest.attachment0:Destroy() end)
		lineToHighest.attachment0 = nil
	end
	if lineToHighest.attachment1 then
		pcall(function() lineToHighest.attachment1:Destroy() end)
		lineToHighest.attachment1 = nil
	end
	lineToHighest.currentAnimalUID = nil
	lineToHighest.currentAnimalSlot = nil
	lineToHighest.currentAnimalPlot = nil
end
function updateLineToHighest()
	if not config.lineToHighestEnabled then
		clearLineToHighest()
		return
	end
	if config.lineToStealingEnabled and lineToStealing.beam and lineToStealing.beam.Parent then
		clearLineToHighest()
		return
	end
	local S = _G.S1
	if not S then return end
	local allAnimals = S.allAnimalsCache or Scanner.allAnimalsCache or {}
	local highestAnimal = nil
	for _, animalData in ipairs(allAnimals) do
		if animalData.owner == player.Name then continue end
		if not animalData.owner then continue end
		highestAnimal = animalData
		break
	end
	if not highestAnimal then
		clearLineToHighest()
		return
	end
	local targetUID = highestAnimal.uid
	local targetSlot = highestAnimal.slot
	local targetPlot = highestAnimal.plot
	local sameTarget = (lineToHighest.currentAnimalUID == targetUID) and
	                   (lineToHighest.currentAnimalSlot == targetSlot) and
	                   (lineToHighest.currentAnimalPlot == targetPlot)
	if sameTarget and lineToHighest.beam and lineToHighest.beam.Parent then
		local model, part = nil, nil
		pcall(function()
			model, part = Scanner.getAnimalModel(highestAnimal)
		end)
		if part and lineToHighest.attachment1 then
			if not lineToHighest.attachment1.Parent then
				pcall(function() lineToHighest.attachment1:Destroy() end)
				lineToHighest.attachment1 = nil; lineToHighest.beam = nil
			elseif lineToHighest.attachment1.Parent ~= part then
				pcall(function() lineToHighest.attachment1.Parent = part end)
			end
		end
		return
	end
	local model, part = nil, nil
	pcall(function()
		model, part = Scanner.getAnimalModel(highestAnimal)
	end)
	if not part then
		local plots = Workspace:FindFirstChild("Plots")
		if plots then
			local plot = plots:FindFirstChild(highestAnimal.plot)
			if plot then
				local podiums = plot:FindFirstChild("AnimalPodiums")
				if podiums then
					local podium = podiums:FindFirstChild(highestAnimal.slot)
					if podium then
						part = podium:FindFirstChildWhichIsA("BasePart", true)
					end
				end
			end
		end
	end
	if not part then
		clearLineToHighest()
		return
	end
	clearLineToHighest()
	lineToHighest.currentAnimalUID = targetUID
	lineToHighest.currentAnimalSlot = targetSlot
	lineToHighest.currentAnimalPlot = targetPlot
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local att0 = Instance.new("Attachment")
	att0.Name = "HighestBeamAtt0"
	att0.Parent = hrp
	lineToHighest.attachment0 = att0
	local att1 = Instance.new("Attachment")
	att1.Name = "HighestBeamAtt1"
	att1.Parent = part
	lineToHighest.attachment1 = att1
	local beam = Instance.new("Beam")
	beam.Name = "HighestBeam"
	beam.Attachment0 = att0
	beam.Attachment1 = att1
	beam.Color = ColorSequence.new(Color3.fromRGB(255, 255, 0))
	beam.Transparency = NumberSequence.new(0.2)
	beam.Width0 = 0.5
	beam.Width1 = 0.5
	beam.FaceCamera = true
	beam.Segments = 1
	beam.Parent = hrp
	lineToHighest.beam = beam
end
task.spawn(function()
	task.wait(1)
	while true do
		if config.lineToHighestEnabled then
			pcall(updateLineToHighest)
		end
		task.wait(0.1)
	end
end)
_G.AutoStealGetSelectedPetPosition = function()
	local S = _G.S1
	if S and S.allAnimalsCache then
		local allAnimalsCache = S.allAnimalsCache or {}
		for _, petData in ipairs(allAnimalsCache) do
			if petData.owner ~= player.Name then
				local plots = Workspace:FindFirstChild("Plots")
				if plots then
					local plot = plots:FindFirstChild(petData.plot)
					if plot then
						local podiums = plot:FindFirstChild("AnimalPodiums")
						if podiums then
							local podium = podiums:FindFirstChild(petData.slot)
							if podium then
								return podium:GetPivot().Position
							end
						end
					end
				end
				break
			end
		end
	end
	if _G.S2 and _G.S2.highestPetModel then
		local model = _G.S2.highestPetModel
		if model and model.Parent then
			local pos = model:GetPivot().Position
			if pos then return pos end
		end
	end
	return nil
end
local FlightHoldUI = {
	gui = nil,
	frame = nil,
	isHolding = false,
	stopCallback = nil
}
local function createFlightHoldStopButton()
	if FlightHoldUI.gui then return end
	local pg = pgui
	if not pg then return end
	local gui = Instance.new("ScreenGui")
	gui.Name = "FlightHoldStopUI"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.DisplayOrder = 999999
	gui.Parent = pg
	FlightHoldUI.gui = gui
	local frame = Instance.new("Frame")
	frame.Name = "StopHoldFrame"
	frame.Size = UDim2.new(0, 220, 0, 42)
	frame.Position = UDim2.new(0.5, -110, 0, 65)
	frame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	frame.BackgroundTransparency = 0.1
	frame.BorderSizePixel = 0
	frame.Visible = false
	frame.Parent = gui
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
	local stroke = Instance.new("UIStroke", frame)
	stroke.Color = Color3.fromRGB(0, 0, 0)
	stroke.Thickness = 1.5
	stroke.Transparency = 0.3
	local btn = Instance.new("TextButton")
	btn.Name = "StopButton"
	btn.Size = UDim2.new(1, -20, 0, 28)
	btn.Position = UDim2.new(0, 10, 0.5, -14)
	btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
	btn.BackgroundTransparency = 0
	btn.Text = "STOP HOLD"
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.AutoButtonColor = false
	btn.Parent = frame
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	local btnStroke = Instance.new("UIStroke", btn)
	btnStroke.Color = Color3.fromRGB(200, 0, 0)
	btnStroke.Transparency = 0
	btnStroke.Thickness = 3
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(200, 50, 50)}):Play()
		TweenService:Create(btnStroke, TweenInfo.new(0.1), {Transparency = 0.2}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(180, 40, 40)}):Play()
		TweenService:Create(btnStroke, TweenInfo.new(0.1), {Transparency = 0.5}):Play()
	end)
	btn.MouseButton1Click:Connect(function()
		if FlightHoldUI.stopCallback then
			pcall(FlightHoldUI.stopCallback)
		end
		if _G.destroyFlightHold then
			pcall(_G.destroyFlightHold)
		end
		local ch = player.Character
		if ch and ch.PrimaryPart then
			local bp = ch.PrimaryPart:FindFirstChild("FlightHold")
			if bp then pcall(function() bp:Destroy() end) end
		end
		hideFlightHoldStop()
	end)
	FlightHoldUI.frame = frame
end
local function showFlightHoldStop(stopFunc)
	if not config.showStopHoldButton then return end
	createFlightHoldStopButton()
	FlightHoldUI.isHolding = true
	FlightHoldUI.stopCallback = stopFunc
	if FlightHoldUI.frame then
		FlightHoldUI.frame.Position = UDim2.new(0.5, -100, 0, 65)
		FlightHoldUI.frame.Visible = true
	end
end
_G.showFlightHoldStop = showFlightHoldStop
local function hideFlightHoldStop()
	FlightHoldUI.isHolding = false
	FlightHoldUI.stopCallback = nil
	if FlightHoldUI.frame then
		FlightHoldUI.frame.Visible = false
	end
end
_G.hideFlightHoldStop = hideFlightHoldStop
task.spawn(function()
	task.wait(0.5)
	if config.showStopHoldButton then
		pcall(createFlightHoldStopButton)
	end
	task.wait(1)
	if config.showStopHoldButton and not FlightHoldUI.gui then
		pcall(createFlightHoldStopButton)
	end
end)
_G.AutoStealCreateFlightHold = function(holdPosition)
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local flightHoldConn
	local stealConn
	local stopped = false
	local function stopHold()
		if stopped then return end
		stopped = true
		if flightHoldConn then flightHoldConn:Disconnect() flightHoldConn = nil end
		if stealConn then stealConn:Disconnect() stealConn = nil end
		hideFlightHoldStop()
	end
	flightHoldConn = RunService.Heartbeat:Connect(function()
		if stopped or not hrp or not hrp.Parent then
			stopHold()
			return
		end
		hrp.CFrame = CFrame.new(holdPosition)
		hrp.AssemblyLinearVelocity = Vector3.zero
	end)
	stealConn = player:GetAttributeChangedSignal("Stealing"):Connect(function()
		stopHold()
	end)
	showFlightHoldStop(stopHold)
	task.delay(5, function()
		stopHold()
	end)
end
local LastTargetUID = nil
local LastPlayerPosition = nil
local PlayerVelocity = Vector3.zero
local PREDICTION_LOOKAHEAD = 1.25
local AUTO_STEAL_PROX_RADIUS = 50
local velocityConnection = nil

local lastVelocityTime = tick()
local function updatePlayerVelocity()
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	local currentPos = hrp.Position
	local now = tick()
	local dt = now - lastVelocityTime

	if LastPlayerPosition and dt > 0 then
		PlayerVelocity = (currentPos - LastPlayerPosition) / dt
	end

	LastPlayerPosition = currentPos
	lastVelocityTime = now
end

local function getTimeToReach(targetPos)
	local char = player.Character
	if not char then return math.huge end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return math.huge end

	local currentPos = hrp.Position
	local distance = (targetPos - currentPos).Magnitude

	if PlayerVelocity.Magnitude < 0.1 then
		return math.huge
	end

	local directionToTarget = (targetPos - currentPos).Unit

	local velocityTowardTarget = PlayerVelocity:Dot(directionToTarget)

	if velocityTowardTarget <= 0 then
		return math.huge
	end

	return distance / velocityTowardTarget
end

local function shouldPreFire(animalData, animalPos)
	if not animalPos then return false end

	local char = player.Character
	if not char then return false end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end

	local currentDistance = (hrp.Position - animalPos).Magnitude

	if currentDistance <= AUTO_STEAL_PROX_RADIUS then
		return true
	end

	local timeToReach = getTimeToReach(animalPos)

	if timeToReach <= PREDICTION_LOOKAHEAD and timeToReach > 0 then
		return true
	end

	return false
end

local autoStealConnection = nil
local lastUIUpdate = 0
local lastStealTime = 0
local stealCooldown = 0.5
local function startAutoStealLoop()
	if velocityConnection then velocityConnection:Disconnect() end
	velocityConnection = RunService.Heartbeat:Connect(updatePlayerVelocity)

	if autoStealConnection then autoStealConnection:Disconnect() end
	-- UNTHROTTLED: runs every heartbeat frame (matches working reference)
	autoStealConnection = RunService.Heartbeat:Connect(function()
		local anyEnabled = config.autoStealEnabled or config.autoStealNearest or config.autoStealPriority or config.autoStealTarget or config.stealTargetPriority
		if not anyEnabled then
			pcall(clearLineToStealing)
			return
		end

		pcall(function()
			local S = _G.S1
			if not S then return end

			if S.prebuildStealCallbacks then
				pcall(S.prebuildStealCallbacks)
			end
			local allAnimalsCache = S.allAnimalsCache or {}
			if #allAnimalsCache == 0 then
				if S.scanFromOverheadTemplates then pcall(S.scanFromOverheadTemplates) end
				local plots = Workspace:FindFirstChild("Plots")
				if plots and S.scanSinglePlot then
					for _, plot in ipairs(plots:GetChildren()) do
						pcall(function() S.scanSinglePlot(plot) end)
					end
				end
				allAnimalsCache = S.allAnimalsCache or {}
			end
			local targetAnimal = nil
			if config.autoStealTarget or config.stealTargetPriority then
				local targets
				if config.stealTargetPriority then
					targets = S.getPriorityStealTargets and S.getPriorityStealTargets() or {}
				else
					targets = S.getTopStealTargets and S.getTopStealTargets() or {}
				end
				local targetIndex = math.min(State.selectedStealIndex or 1, #targets)
				if targetIndex > 0 and targets[targetIndex] then
					targetAnimal = targets[targetIndex].animalData
				end
			end
			if not targetAnimal and config.autoStealPriority then
				if S.getPriorityAnimal then targetAnimal = S.getPriorityAnimal() end
			end
			if not targetAnimal and config.autoStealNearest then
				if S.getNearestAnimal then targetAnimal = S.getNearestAnimal() end
			end
			if not targetAnimal and config.autoStealEnabled then
				for _, animal in ipairs(allAnimalsCache) do
					local ownerInServer = animal.owner and Players:FindFirstChild(animal.owner)
					local isFusing = S.isAnimalFusing and S.isAnimalFusing(animal) or false
					if animal.owner ~= player.Name and not isFusing and ownerInServer then
						targetAnimal = animal
						break
					end
				end
			end
			if not targetAnimal then
				pcall(clearLineToStealing)
				return
			end
			if not targetAnimal.owner or not Players:FindFirstChild(targetAnimal.owner) then
				pcall(clearLineToStealing)
				return
			end
			if config.lineToStealingEnabled then
				pcall(updateLineToStealing, targetAnimal)
			else
				pcall(clearLineToStealing)
			end

			local animalPos = S.getAnimalPosition and S.getAnimalPosition(targetAnimal) or nil
			if not shouldPreFire(targetAnimal, animalPos) then
				if not config.autoStealTarget and not config.stealTargetPriority then
					return
				end
			end

			local prompt = S.PromptMemoryCache and S.PromptMemoryCache[targetAnimal.uid]
			if not prompt or not prompt.Parent then
				prompt = S.findPromptForAnimal and S.findPromptForAnimal(targetAnimal) or nil
			end
			if not prompt or not prompt.Parent then return end

			-- fireproximityprompt steal
			S.attemptSteal(prompt, targetAnimal)
		end)
	end)
end
-- Always start auto steal loop
startAutoStealLoop()
State.restartAutoStealLoop = startAutoStealLoop

-- Watchdog: reconnect if heartbeat dies
task.spawn(function()
	while true do
		task.wait(1)
		if not autoStealConnection or not autoStealConnection.Connected then
			pcall(startAutoStealLoop)
		end
	end
end)
end
do
_G.S2 = { playerObjects = {}, heartbeatConnection = nil }
local function updateAllPlayerESP()
	local showFullESP = config.playerESPEnabled
	local showNameOnly = config.nameESPEnabled
	
	if not showFullESP and not showNameOnly then
		for plr, espData in pairs(_G.S2.playerObjects) do
			if espData.highlight then espData.highlight.Enabled = false end
			if espData.billboard then espData.billboard.Enabled = false end
		end
		return
	end
	local myChar = player.Character
	local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
	for targetPlayer, espData in pairs(_G.S2.playerObjects) do
		if not targetPlayer or not targetPlayer.Parent then
			if espData.highlight then pcall(function() espData.highlight:Destroy() end) end
			if espData.billboard then pcall(function() espData.billboard:Destroy() end) end
			_G.S2.playerObjects[targetPlayer] = nil
		else
			local char = targetPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hrp or not myHrp then
				if espData.highlight then espData.highlight.Enabled = false end
				if espData.billboard then espData.billboard.Enabled = false end
			else
				-- Full ESP shows both highlight and names, Name ESP Only shows just names
				if espData.highlight then espData.highlight.Enabled = showFullESP end
				if espData.billboard then espData.billboard.Enabled = showFullESP or showNameOnly end
				if espData.nameLabel then
					local dist = (myHrp.Position - hrp.Position).Magnitude
					local txt = targetPlayer.DisplayName
					if config.playerESPDistance then txt = txt .. " [" .. math.floor(dist) .. "]" end
					espData.nameLabel.Text = txt
				end
			end
		end
	end
end
_G.S2.createPlayerESP = function(targetPlayer)
	if targetPlayer == player then return end
	if _G.S2.playerObjects[targetPlayer] then return end
	local espData = { highlight = nil, billboard = nil, nameLabel = nil }
	local function setupESP()
		local char = targetPlayer.Character
		if not char then return false end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then return false end
		if espData.highlight then pcall(function() espData.highlight:Destroy() end) end
		if espData.billboard then pcall(function() espData.billboard:Destroy() end) end
		local hl = Instance.new("Highlight")
		hl.Name = GUI_NAMES.esp
		hl.Adornee = char
		hl.FillColor = Color3.fromRGB(255, 60, 150)
		hl.OutlineColor = Color3.fromRGB(255, 255, 255)
		hl.FillTransparency = 0.5
		hl.OutlineTransparency = 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = char
		espData.highlight = hl
		local bb = Instance.new("BillboardGui")
		bb.Name = GUI_NAMES.esp .. "N"
		bb.Size = UDim2.new(0, 200, 0, 50)
		bb.StudsOffset = Vector3.new(0, 3, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 500
		bb.Parent = hrp
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Size = UDim2.new(1, 0, 1, 0)
		nameLabel.BackgroundTransparency = 1
		nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		nameLabel.Font = Enum.Font.GothamBold
		nameLabel.TextSize = 14
		nameLabel.TextStrokeTransparency = 0
		nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		nameLabel.Text = targetPlayer.DisplayName or targetPlayer.Name
		nameLabel.Parent = bb
		espData.billboard = bb
		espData.nameLabel = nameLabel
		return true
	end
	setupESP()
	targetPlayer.CharacterAdded:Connect(function()
		task.wait(0.5)
		if config.playerESPEnabled or config.nameESPEnabled then setupESP() end
	end)
	_G.S2.playerObjects[targetPlayer] = espData
end
_G.S2.destroyPlayerESP = function(plr)
	local d = _G.S2.playerObjects[plr]
	if d then
		if d.highlight then pcall(function() d.highlight:Destroy() end) end
		if d.billboard then pcall(function() d.billboard:Destroy() end) end
		_G.S2.playerObjects[plr] = nil
	end
end
local lastESPUpdate = 0
local function updateAllPlayerESPThrottled()
	local now = tick()
	if now - lastESPUpdate < 0.1 then return end -- 10 FPS max for ESP updates
	lastESPUpdate = now
	if not config.playerESPEnabled and not config.nameESPEnabled then 
		-- Quick disable check - don't do full update
		for plr, espData in pairs(_G.S2.playerObjects) do
			if espData.highlight then espData.highlight.Enabled = false end
			if espData.billboard then espData.billboard.Enabled = false end
		end
		return 
	end
	updateAllPlayerESP()
end
_G.S2.enableAll = function()
	if not _G.S2.heartbeatConnection then
		_G.S2.heartbeatConnection = RunService.Heartbeat:Connect(updateAllPlayerESPThrottled)
	end
end
_G.S2.disableAll = function()
	for plr, espData in pairs(_G.S2.playerObjects) do
		if espData.highlight then espData.highlight.Enabled = false end
		if espData.billboard then espData.billboard.Enabled = false end
	end
end
local function enablePlayerESP()
	_G.S2.enableAll()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then _G.S2.createPlayerESP(plr) end
	end
end
local function disablePlayerESP()
	_G.S2.disableAll()
end
-- Only connect ESP heartbeat if ESP features are enabled at startup
if config.playerESPEnabled or config.nameESPEnabled then
	_G.S2.heartbeatConnection = RunService.Heartbeat:Connect(updateAllPlayerESPThrottled)
end
task.spawn(function()
	task.wait(2)
	local players = Players:GetPlayers()
	for i, plr in ipairs(players) do
		if plr ~= player then
			task.defer(function()
				_G.S2.createPlayerESP(plr)
			end)
			if i % 3 == 0 then task.wait() end
		end
	end
	Players.PlayerAdded:Connect(function(plr)
		task.wait(1.5)
		if config.playerESPEnabled or config.nameESPEnabled then
			task.defer(function() _G.S2.createPlayerESP(plr) end)
		end
	end)
	Players.PlayerRemoving:Connect(function(plr) _G.S2.destroyPlayerESP(plr) end)
end)

_G.S2.timerCreated = {}
_G.S2.createTimer = function(timerGui)
	if not timerGui or not timerGui.Parent then return end
	local mainPart = timerGui.Parent
	if not mainPart or not mainPart:IsA("BasePart") then return end
	if _G.S2.timerCreated[timerGui] then return end
	local remainingTimeLabel = timerGui:FindFirstChild("RemainingTime", true)
	if not remainingTimeLabel then return end
	_G.S2.timerCreated[timerGui] = { billboard = nil, textLabel = nil, sourceLabel = remainingTimeLabel, mainPart = mainPart }
	if config.timerESPEnabled then
		local espBillboard = Instance.new("BillboardGui")
		espBillboard.Name = GUI_NAMES.timer
		espBillboard.Size = UDim2.new(0, 150, 0, 40)
		espBillboard.StudsOffset = Vector3.new(0, 3, 0)
		espBillboard.AlwaysOnTop = true
		espBillboard.MaxDistance = math.huge
		espBillboard.Adornee = mainPart
		espBillboard.Parent = mainPart
		local timerText = Instance.new("TextLabel")
		timerText.Size = UDim2.new(1, 0, 1, 0)
		timerText.BackgroundTransparency = 1
		timerText.TextColor3 = Color3.fromRGB(255, 200, 0)
		timerText.Font = Enum.Font.GothamBold
		timerText.TextSize = 18
		timerText.TextStrokeTransparency = 0
		timerText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		timerText.Text = remainingTimeLabel.Text or "..."
		timerText.Parent = espBillboard
		_G.S2.timerCreated[timerGui].billboard = espBillboard
		_G.S2.timerCreated[timerGui].textLabel = timerText
	end
end
_G.S2.updateTimers = function()
	for gui, data in pairs(_G.S2.timerCreated) do
		if not gui or not gui.Parent then
			if data.billboard then data.billboard:Destroy() end
			_G.S2.timerCreated[gui] = nil
		elseif data.billboard and data.textLabel and data.sourceLabel then
			local text = data.sourceLabel.Text
			if text == "" or text == "0" or text == "0s" then
				data.textLabel.Text = "UNLOCKED"
				data.textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			else
				data.textLabel.Text = text
				data.textLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
			end
		end
	end
end
_G.S2.enableTimers = function()
	_G.S2.scanTimers()
	for gui, data in pairs(_G.S2.timerCreated) do
		if not data.billboard and data.mainPart and data.mainPart.Parent then
			local espBillboard = Instance.new("BillboardGui")
			espBillboard.Name = GUI_NAMES.timer
			espBillboard.Size = UDim2.new(0, 150, 0, 40)
			espBillboard.StudsOffset = Vector3.new(0, 3, 0)
			espBillboard.AlwaysOnTop = true
			espBillboard.MaxDistance = math.huge
			espBillboard.Adornee = data.mainPart
			espBillboard.Parent = data.mainPart
			local timerText = Instance.new("TextLabel")
			timerText.Size = UDim2.new(1, 0, 1, 0)
			timerText.BackgroundTransparency = 1
			timerText.TextColor3 = Color3.fromRGB(255, 200, 0)
			timerText.Font = Enum.Font.GothamBold
			timerText.TextSize = 18
			timerText.TextStrokeTransparency = 0
			timerText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
			timerText.Text = data.sourceLabel and data.sourceLabel.Text or "..."
			timerText.Parent = espBillboard
			data.billboard = espBillboard
			data.textLabel = timerText
		elseif data.billboard then
			data.billboard.Enabled = true
		end
	end
end
_G.S2.disableTimers = function()
	for gui, data in pairs(_G.S2.timerCreated) do
		if data.billboard then data.billboard.Enabled = false end
	end
end
_G.S2.scanTimers = function()
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return end
	for _, plot in ipairs(plots:GetChildren()) do
		local purchases = plot:FindFirstChild("Purchases")
		if purchases then
			for _, purchase in ipairs(purchases:GetChildren()) do
				local plotBlock = purchase:FindFirstChild("PlotBlock")
				if plotBlock then
					local main = plotBlock:FindFirstChild("Main")
					if main and main:IsA("BasePart") then
						for _, child in ipairs(main:GetChildren()) do
							if child:IsA("BillboardGui") and not _G.S2.timerCreated[child] then
								local remainingTime = child:FindFirstChild("RemainingTime", true)
								if remainingTime then _G.S2.createTimer(child) end
							end
						end
					end
				end
				for _, child in ipairs(purchase:GetDescendants()) do
					if child:IsA("BillboardGui") and not _G.S2.timerCreated[child] then
						local remainingTime = child:FindFirstChild("RemainingTime", true)
						if remainingTime and child.Parent and child.Parent:IsA("BasePart") then
							_G.S2.createTimer(child)
						end
					end
				end
			end
		end
		local floor = plot:FindFirstChild("Floor")
		if floor then
			for _, child in ipairs(floor:GetDescendants()) do
				if child:IsA("BillboardGui") and not _G.S2.timerCreated[child] then
					local remainingTime = child:FindFirstChild("RemainingTime", true)
					if remainingTime and child.Parent and child.Parent:IsA("BasePart") then
						_G.S2.createTimer(child)
					end
				end
			end
		end
	end
end
local function enableAllTimerESP() _G.S2.enableTimers() end
local function destroyAllTimerESP() _G.S2.disableTimers() end
task.spawn(function()
	task.wait(3)
	_G.S2.scanTimers()
	task.spawn(function() while true do task.wait(3) if config.timerESPEnabled then _G.S2.scanTimers() end end end)
	-- Throttle timer updates - only connect if enabled
	if config.timerESPEnabled then
		local lastTimerUpdate = 0
		_G.S2.timerHeartbeat = RunService.Heartbeat:Connect(function()
			if not config.timerESPEnabled then return end
			local now = tick()
			if now - lastTimerUpdate > 0.1 then
				lastTimerUpdate = now
				_G.S2.updateTimers()
			end
		end)
	end
end)
_G.S2.petLabels = {}
_G.S2.highestPetModel = nil
_G.S2.parsePetMPS = function(text)
	if not text then return 0 end
	text = text:gsub("%$", ""):gsub("/s", ""):gsub(" ", ""):upper()
	local m = 1
	if text:find("T") then m = 1e12 text = text:gsub("T", "")
	elseif text:find("B") then m = 1e9 text = text:gsub("B", "")
	elseif text:find("M") then m = 1e6 text = text:gsub("M", "")
	elseif text:find("K") then m = 1e3 text = text:gsub("K", "") end
	return (tonumber(text) or 0) * m
end
_G.S2.parseMinMPS = function(input)
	if not input or input == "" then return 10e6 end
	input = input:upper():gsub(" ", "")
	local m = 1
	if input:find("T") then m = 1e12 input = input:gsub("T", "")
	elseif input:find("B") then m = 1e9 input = input:gsub("B", "")
	elseif input:find("M") then m = 1e6 input = input:gsub("M", "")
	elseif input:find("K") then m = 1e3 input = input:gsub("K", "") end
	return (tonumber(input) or 10) * m
end
_G.S2.clearPetESP = function()
	for obj, data in pairs(_G.S2.petLabels) do
		if data.labelPart then pcall(function() data.labelPart:Destroy() end) end
	end
	_G.S2.petLabels = {}
	if _G.S2.highestPetModel then
		for _, d in ipairs(_G.S2.highestPetModel:GetDescendants()) do
			if d:IsA("Highlight") and d.Name == "PH1" then d:Destroy() end
		end
		_G.S2.highestPetModel = nil
	end
	for _, p in ipairs(Workspace:GetChildren()) do
		if p.Name:find("PL_") then p:Destroy() end
	end
	local debris = Workspace:FindFirstChild("Debris")
	if debris then
		for _, p in ipairs(debris:GetChildren()) do
			if p.Name:find("PL_") then p:Destroy() end
		end
	end
end
_G.S2.createPetLabel = function(obj, name, mpsText, mpsVal, isHighest)
	if _G.S2.petLabels[obj] then return end
	local pos
	if obj:IsA("BasePart") then
		pos = obj.Position
	elseif obj:IsA("BillboardGui") then
		local att = obj.Parent
		if att and att:IsA("Attachment") then
			pos = att.WorldPosition
		elseif att and att:IsA("BasePart") then
			pos = att.Position
		end
	end
	if not pos then return end
	local lp = nil
	if config.petESPEnabled then
		local uname = "PL_" .. name:gsub(" ", "_") .. "_" .. math.floor(pos.X) .. "_" .. math.floor(pos.Z)
		local ex = Workspace:FindFirstChild(uname)
		if ex then ex:Destroy() end
		lp = Instance.new("Part")
		lp.Name, lp.Size, lp.Position = uname, Vector3.new(0.1,0.1,0.1), pos + Vector3.new(0, 3, 0)
		lp.Anchored, lp.CanCollide, lp.Transparency, lp.Parent = true, false, 1, Workspace
		local bb = Instance.new("BillboardGui", lp)
		bb.Name, bb.Size, bb.AlwaysOnTop, bb.MaxDistance = "PE1", UDim2.new(0,180,0,60), true, 1000
		local nl = Instance.new("TextLabel", bb)
		nl.Size, nl.Position, nl.BackgroundTransparency = UDim2.new(1,0,0,25), UDim2.new(0,0,0,0), 1
		nl.Text, nl.TextColor3 = name, isHighest and Color3.fromRGB(255,255,0) or Color3.fromRGB(111, 167, 254)
		nl.TextSize, nl.Font, nl.TextStrokeTransparency, nl.TextScaled = 14, Enum.Font.GothamBold, 0, true
		local ml = Instance.new("TextLabel", bb)
		ml.Size, ml.Position, ml.BackgroundTransparency = UDim2.new(1,0,0,28), UDim2.new(0,0,0,25), 1
		ml.Text, ml.TextColor3 = mpsText, isHighest and Color3.fromRGB(255,255,0) or Color3.fromRGB(111, 167, 254)
		ml.TextSize, ml.Font, ml.TextStrokeTransparency, ml.TextScaled = 16, Enum.Font.GothamBold, 0, true
	end
	_G.S2.petLabels[obj] = {labelPart = lp, mpsValue = mpsVal}
	if isHighest then
		if config.petESPHighlight then
			local plots = Workspace:FindFirstChild("Plots")
			if plots then
				for _, plot in ipairs(plots:GetChildren()) do
					local podiums = plot:FindFirstChild("AnimalPodiums")
					if podiums then
						for _, podium in ipairs(podiums:GetChildren()) do
							if podium:IsA("Model") then
								local dist = (podium:GetPivot().Position - pos).Magnitude
								if dist < 15 then
									for _, child in ipairs(podium:GetDescendants()) do
										if child:IsA("Model") and child.Name ~= "Base" then
											if _G.S2.highestPetModel and _G.S2.highestPetModel ~= child then
												for _, d in ipairs(_G.S2.highestPetModel:GetDescendants()) do
													if d:IsA("Highlight") and d.Name == "PH1" then d:Destroy() end
												end
											end
											_G.S2.highestPetModel = child
											for _, d in ipairs(child:GetDescendants()) do
												if d:IsA("BasePart") and not d:FindFirstChild("PH1") then
													local h = Instance.new("Highlight", d)
													h.Name, h.Adornee = "PH1", d
													h.FillColor, h.OutlineColor = Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 200, 0)
													h.FillTransparency, h.OutlineTransparency = 0.5, 0
													h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
												end
											end
											break
										end
									end
									break
								end
							end
						end
					end
				end
			end
		end
	end
	obj.AncestryChanged:Connect(function()
		if not obj:IsDescendantOf(Workspace) then
			if lp and lp.Parent then lp:Destroy() end
			_G.S2.petLabels[obj] = nil
		end
	end)
end
_G.S2.scanPets = function()
	if not config.petESPEnabled then return end
	_G.S2.clearPetESP()
	local highest, highestObj, highestName, highestGenText = 0, nil, nil, nil
	local myPlots = {}
	local plots = Workspace:FindFirstChild("Plots")
	if plots then
		for _, plot in ipairs(plots:GetChildren()) do
			local channel = Synchronizer:Get(plot.Name)
			if channel then
				local owner = channel:Get("Owner")
				if owner and owner.Name == player.Name then
					myPlots[plot.Name] = true
				end
			end
		end
	end
	local debris = Workspace:FindFirstChild("Debris")
	if debris then
		for _, o in ipairs(debris:GetChildren()) do
			if o.Name == "FastOverheadTemplate" and o:IsA("BasePart") then
				local gui = o:FindFirstChild("GUI")
				if not gui then continue end
				local gen = gui:FindFirstChild("Generation")
				local displayName = gui:FindFirstChild("DisplayName")
				local stolen = gui:FindFirstChild("Stolen")
				local mutation = gui:FindFirstChild("Mutation")
				if gen and gen:IsA("TextLabel") then
					if stolen and stolen:IsA("TextLabel") and stolen.Visible then
						continue
					end
					local isFusing = false
					if mutation and mutation:IsA("TextLabel") then
						local mutText = mutation.Text:lower()
						if mutText:find("fusing") or mutText:find("fuse") then
							isFusing = true
						end
					end
					if gen.Text:lower():find("fusing") or gen.Text:lower():find("fuse") then
						isFusing = true
					end
					if isFusing then continue end
					local overheadPos = o.Position
					local isOurPet = false
					if plots then
						for _, plot in ipairs(plots:GetChildren()) do
							if myPlots[plot.Name] then
								local podiums = plot:FindFirstChild("AnimalPodiums")
								if podiums then
									for _, podium in ipairs(podiums:GetChildren()) do
										if podium:IsA("Model") then
											local dist = (podium:GetPivot().Position - overheadPos).Magnitude
											if dist < 15 then
												isOurPet = true
												break
											end
										end
									end
								end
							end
							if isOurPet then break end
						end
					end
					if isOurPet then continue end
					local m = _G.S2.parsePetMPS(gen.Text)
					local petName = displayName and displayName:IsA("TextLabel") and displayName.Text or "Pet"
					if m > highest then
						highest = m
						highestObj = o
						highestName = petName
						highestGenText = gen.Text
					end
				end
			end
		end
		if highestObj and not _G.S2.petLabels[highestObj] then
			_G.S2.createPetLabel(highestObj, highestName, highestGenText, highest, true)
		end
	end
end
local function clearPetESP() _G.S2.clearPetESP() end
local function scanAndLabelPets() _G.S2.scanPets() end
local function enablePetESP() _G.S2.clearPetESP() _G.S2.scanPets() end
local function disablePetESP() _G.S2.clearPetESP() end
task.spawn(function()
	task.wait(3)
	while true do
		if config.petESPEnabled then
			pcall(_G.S2.scanPets)
		end
		task.wait(1.5)
	end
end)
Workspace.DescendantAdded:Connect(function(obj)
	if obj.Name == "FastOverheadTemplate" and obj:IsA("BasePart") then
		task.wait(0.3)
		local S = _G.S1
		if S and S.scanFromOverheadTemplates then pcall(S.scanFromOverheadTemplates) end
		if config.petESPEnabled then
			pcall(_G.S2.scanPets)
		end
	end
end)
local debris = Workspace:FindFirstChild("Debris")
if debris then
	debris.ChildAdded:Connect(function(obj)
		if obj.Name == "FastOverheadTemplate" and obj:IsA("BasePart") then
			task.wait(0.3)
			local S = _G.S1
			if S and S.scanFromOverheadTemplates then pcall(S.scanFromOverheadTemplates) end
			if config.petESPEnabled then
				pcall(_G.S2.scanPets)
			end
		end
	end)
end
end
do
local tpFirstCoords = {
	Vector3.new(-357.10, 18.64, -48.56),
	Vector3.new(-476.43, 22.14, -47.05),
	Vector3.new(-453.73, 16.82, 57.93),
	Vector3.new(-358.33, 17.93, 61.44),
	Vector3.new(-359.16, 15.52, 167.74),
	Vector3.new(-452.11, 15.13, 167.18),
}

local tpFloor1Coords = {
	Vector3.new(-333.20, -2.15, -76.36),
	Vector3.new(-332.28, -2.22, -17.41),
	Vector3.new(-487.70, -2.15, -76.36),
	Vector3.new(-485.23, -2.98, -17.61),
	Vector3.new(-488.50, -2.15, 30.61),
	Vector3.new(-484.97, -2.90, 89.40),
	Vector3.new(-486.31, -4.10, 137.83),
	Vector3.new(-485.47, -2.20, 196.59),
	Vector3.new(-333.29, -2.20, 196.55),
	Vector3.new(-334.23, -2.16, 137.63),
	Vector3.new(-334.05, -2.14, 89.49),
	Vector3.new(-333.09, -2.20, 30.66),
}

local tpFloor2Coords = {
	Vector3.new(-334.03, 14.11, -76.15),
	Vector3.new(-331.22, 14.65, -17.46),
	Vector3.new(-489.85, 14.11, -75.82),
	Vector3.new(-486.47, 14.65, -17.44),
	Vector3.new(-333.21, 13.40, 30.73),
	Vector3.new(-334.18, 14.11, 89.25),
	Vector3.new(-333.70, 14.11, 138.97),
	Vector3.new(-329.87, 14.65, 196.59),
	Vector3.new(-485.98, 14.11, 195.81),
	Vector3.new(-487.88, 14.11, 139.05),
	Vector3.new(-486.77, 14.11, 88.68),
	Vector3.new(-487.50, 14.05, 30.89),
}

local tpHighestCoordinates = {}
for _, coord in ipairs(tpFloor1Coords) do table.insert(tpHighestCoordinates, coord) end
for _, coord in ipairs(tpFloor2Coords) do table.insert(tpHighestCoordinates, coord) end

State.tpFirstCoords = tpFirstCoords
State.tpFloor1Coords = tpFloor1Coords
State.tpFloor2Coords = tpFloor2Coords
State.tpWallCoords = tpHighestCoordinates
State.baseMiddles = tpFirstCoords
State.tpV2WallApproach = tpHighestCoordinates
State.tpV2HighMiddles = tpFirstCoords
State.tpV2Middles = tpFirstCoords
State.tpHighestBusy = false
State.tpHighestBusyTime = 0

local AutoBackIntoBrainrot = {
	enabled = false,
	wasStealingBefore = false,
	lastStealingPet = nil,
	lastStealingPlot = nil,
	connection = nil,
	cooldown = false
}

local BASE_BOUNDARIES = {
	{minX = -360, maxX = -316, minZ = 69, maxZ = 113},
	{minX = -315, maxX = -271, minZ = 69, maxZ = 113},
	{minX = -315, maxX = -271, minZ = 114, maxZ = 158},
	{minX = -360, maxX = -316, minZ = 114, maxZ = 158},
	{minX = -359, maxX = -315, minZ = -38, maxZ = 6},
	{minX = -315, maxX = -271, minZ = -38, maxZ = 6},
	{minX = -315, maxX = -271, minZ = 7, maxZ = 51},
	{minX = -359, maxX = -315, minZ = 7, maxZ = 51},
	{minX = -359, maxX = -315, minZ = -145, maxZ = -101},
	{minX = -315, maxX = -271, minZ = -145, maxZ = -101},
	{minX = -315, maxX = -271, minZ = -100, maxZ = -56},
	{minX = -359, maxX = -315, minZ = -100, maxZ = -56},
	{minX = -504, maxX = -460, minZ = -100, maxZ = -56},
	{minX = -548, maxX = -504, minZ = -100, maxZ = -56},
	{minX = -548, maxX = -504, minZ = -145, maxZ = -101},
	{minX = -504, maxX = -460, minZ = -145, maxZ = -101},
	{minX = -504, maxX = -460, minZ = 7, maxZ = 51},
	{minX = -548, maxX = -504, minZ = 7, maxZ = 51},
	{minX = -548, maxX = -504, minZ = -38, maxZ = 6},
	{minX = -504, maxX = -460, minZ = -38, maxZ = 6},
	{minX = -548, maxX = -504, minZ = 69, maxZ = 113},
	{minX = -504, maxX = -460, minZ = 69, maxZ = 113},
	{minX = -504, maxX = -460, minZ = 114, maxZ = 158},
	{minX = -548, maxX = -504, minZ = 114, maxZ = 158},
	{minX = -504, maxX = -460, minZ = 221, maxZ = 265},
	{minX = -548, maxX = -504, minZ = 221, maxZ = 265},
	{minX = -548, maxX = -504, minZ = 176, maxZ = 220},
	{minX = -504, maxX = -460, minZ = 176, maxZ = 220},
	{minX = -359, maxX = -315, minZ = 176, maxZ = 220},
	{minX = -315, maxX = -271, minZ = 176, maxZ = 220},
	{minX = -315, maxX = -271, minZ = 221, maxZ = 265},
	{minX = -359, maxX = -315, minZ = 221, maxZ = 265},
}

local function isInsideAnyBase(position)
	local x, z = position.X, position.Z
	local y = position.Y
	if y < -5 or y > 35 then
		return false
	end
	for _, bounds in ipairs(BASE_BOUNDARIES) do
		if x >= bounds.minX and x <= bounds.maxX and z >= bounds.minZ and z <= bounds.maxZ then
			return true
		end
	end
	return false
end

local function isInsideBaseBoundaryXZ(position)
	local x, z = position.X, position.Z
	for _, bounds in ipairs(BASE_BOUNDARIES) do
		if x >= bounds.minX and x <= bounds.maxX and z >= bounds.minZ and z <= bounds.maxZ then
			return true
		end
	end
	return false
end

local function getDistanceToPlot(plotName)
	local char = player.Character
	if not char then return 999 end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return 999 end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return 999 end
	local plot = plots:FindFirstChild(plotName)
	if not plot then return 999 end
	local base = plot:FindFirstChild("Base")
	if base then
		return (hrp.Position - base.Position).Magnitude
	end
	return 999
end

local function startAutoBackIntoBrainrot()
	if AutoBackIntoBrainrot.connection then return end
	AutoBackIntoBrainrot.enabled = true
	AutoBackIntoBrainrot.wasStealingBefore = player:GetAttribute("Stealing") == true

	AutoBackIntoBrainrot.connection = player:GetAttributeChangedSignal("Stealing"):Connect(function()
		local isStealingNow = player:GetAttribute("Stealing") == true

		if AutoBackIntoBrainrot.wasStealingBefore and not isStealingNow then
			task.wait(0.1)

			if config.autoBackIntoBrainrot and not AutoBackIntoBrainrot.cooldown then
				AutoBackIntoBrainrot.cooldown = true

				task.spawn(function()
					local char = player.Character
					if not char then AutoBackIntoBrainrot.cooldown = false return end
					local hrp = char:FindFirstChild("HumanoidRootPart")
					if not hrp then AutoBackIntoBrainrot.cooldown = false return end

					local insideBase = isInsideAnyBase(hrp.Position)

					if insideBase then
						if State.teleportToPet then
							State.teleportToPet()
						end
					else
						if State.tpHighest then
							State.tpHighest()
						end
					end

					task.wait(0.5)
					AutoBackIntoBrainrot.cooldown = false
				end)
			end
		end

		if isStealingNow then
			local S = _G.S1
			if S and S.allAnimalsCache then
				for _, petData in ipairs(S.allAnimalsCache) do
					local ownerInServer = petData.owner and Players:FindFirstChild(petData.owner)
					if petData.owner ~= player.Name and ownerInServer then
						AutoBackIntoBrainrot.lastStealingPet = petData
						AutoBackIntoBrainrot.lastStealingPlot = petData.plot
						break
					end
				end
			end
		end

		AutoBackIntoBrainrot.wasStealingBefore = isStealingNow
	end)
end

local function stopAutoBackIntoBrainrot()
	if AutoBackIntoBrainrot.connection then
		AutoBackIntoBrainrot.connection:Disconnect()
		AutoBackIntoBrainrot.connection = nil
	end
	AutoBackIntoBrainrot.enabled = false
	AutoBackIntoBrainrot.wasStealingBefore = false
	AutoBackIntoBrainrot.cooldown = false
end

local function toggleAutoBackIntoBrainrot()
	if AutoBackIntoBrainrot.enabled then
		stopAutoBackIntoBrainrot()
	else
		startAutoBackIntoBrainrot()
	end
	return AutoBackIntoBrainrot.enabled
end

State.startAutoBackIntoBrainrot = startAutoBackIntoBrainrot
State.stopAutoBackIntoBrainrot = stopAutoBackIntoBrainrot
State.toggleAutoBackIntoBrainrot = toggleAutoBackIntoBrainrot
State.AutoBackIntoBrainrot = AutoBackIntoBrainrot

if config.autoBackIntoBrainrot then
	task.spawn(function()
		task.wait(1)
		startAutoBackIntoBrainrot()
	end)
end

-- ============================================
-- INVIS ON STEAL V1 (Semi-Invis)
-- Activates when Stealing attribute = true
-- Works with autosteal
-- ============================================
-- ============================================
-- INVIS ON STEAL V1 - Complete Rewrite
-- Instant lagback recovery, control lock during swap
-- ============================================
local InvisOnStealV1 = {
	enabled = false,
	DEPTH = 0.05, X_OFFSET = 0, Z_OFFSET = 0, ROTATION = 210,
	SYNC_VELOCITY = true, CLONE_VISIBLE = false, LAGBACK_THRESHOLD = 15,
	semiInvisEnabled = false, semiClone = nil, semiOldRoot = nil, semiHip = nil,
	semiAnimTrack = nil, semiConnection = nil, semiCharConnection = nil,
	semiConnections = {},
	healthConnection = nil, stateConnection = nil,
	healthRestorePending = false, lastKnownHealth = 100,
	lagbackGui = nil, lastSetOldRootPos = nil, lastClonePos = nil,
	autoRotateEnabled = true, autoOnSteal = true, autoRecoverLagback = true,
	autoStealConn = nil,
	needsRecover = false, recoverLoopRunning = false, stealPaused = false,
	lagbackCount = 0, totalRecovers = 0,
	statusText = "IDLE",
}
local InvisStealGui = { gui = nil, isInvisActive = false, statusLabel = nil }

-- Dynamic auto rotation: adjusts while moving based on velocity + pet direction
local PET_DEPTH_PRESETS = {
	["skibidi"]=0.05,["titan"]=0.04,["cameraman"]=0.05,
	["speaker"]=0.05,["toilet"]=0.05,["scientist"]=0.04,
	["astro"]=0.04,["clock"]=0.04,["tv"]=0.05,
	["drill"]=0.04,["laser"]=0.04,["ninja"]=0.03,
	["rocket"]=0.05,["nuclear"]=0.04,["money"]=0.04,
	["puggy"]=0.03,["upgraded"]=0.05,["gman"]=0.05,
	["camerawoman"]=0.04,["speakerwoman"]=0.05,["plunger"]=0.05,
	["agent"]=0.04,["spider"]=0.03,["dark"]=0.05,
	["corrupted"]=0.04,["infected"]=0.04,["buzzsaw"]=0.04,
	["glitch"]=0.05,["giant"]=0.03,["mech"]=0.04,
}

local function getAutoDepth()
	local function check(name)
		local n = name:lower()
		for kw, d in pairs(PET_DEPTH_PRESETS) do if n:find(kw) then return d end end
		return nil
	end
	local char = player.Character
	if char then
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("Tool") then local d = check(child.Name); if d then return d end end
		end
	end
	local bp = player:FindFirstChild("Backpack")
	if bp then
		for _, child in ipairs(bp:GetChildren()) do
			if child:IsA("Tool") then local d = check(child.Name); if d then return d end end
		end
	end
	for _, attr in ipairs({"StealingIndex", "Stealing"}) do
		local val = player:GetAttribute(attr)
		if val and typeof(val) == "string" and #val > 0 then local d = check(val); if d then return d end end
	end
	return 0.05
end

-- Get current steal target pet position for rotation calc
local function getRotationTargetPos()
	local S = _G.S1
	if not S then return nil end
	local targets
	if S.getPriorityStealTargets then targets = S.getPriorityStealTargets() end
	if not targets or #targets == 0 then
		if S.getTopStealTargets then targets = S.getTopStealTargets() end
	end
	if not targets or #targets == 0 then return nil end
	local idx = math.min(State.selectedStealIndex or 1, #targets)
	if idx < 1 then return nil end
	local target = targets[idx]
	if not target or not target.animalData then return nil end
	local pd = target.animalData
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local plot = plots:FindFirstChild(pd.plot)
	if not plot then return nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if not podiums then return nil end
	local podium = podiums:FindFirstChild(tostring(pd.slot))
	if not podium then return nil end
	return podium:GetPivot().Position
end


State.InvisOnStealV1 = InvisOnStealV1
State.InvisStealGui = InvisStealGui
State.debris = debris
State.getAutoDepth = getAutoDepth
State.getTopStealTargets = getTopStealTargets
State.isInsideBaseBoundaryXZ = isInsideBaseBoundaryXZ
State.isInsideAnyBase = isInsideAnyBase
end -- do/end scope block

do -- scope block to reduce local register count
local InvisOnStealV1 = State.InvisOnStealV1
local InvisStealGui = State.InvisStealGui
local debris = State.debris
local getAutoDepth = State.getAutoDepth
local isInsideBaseBoundaryXZ = State.isInsideBaseBoundaryXZ
local isInsideAnyBase = State.isInsideAnyBase

-- Calculates optimal rotation dynamically while moving
local _lastAutoR = 210
local _autoR_nextChange = 0
local function getAutoRotation()
	local depth = getAutoDepth()
	local now = tick()
	if now >= _autoR_nextChange then
		_lastAutoR = math.random(200, 220)
		_autoR_nextChange = now + 0.3 + math.random() * 0.4
	end
	return depth, _lastAutoR
end

local function updateInvisStatus(text)
	InvisOnStealV1.statusText = text
	pcall(function() if InvisStealGui.statusLabel then InvisStealGui.statusLabel.Text = text end end)
end

local function showLagbackGui(method)
	pcall(function() if InvisOnStealV1.lagbackGui then InvisOnStealV1.lagbackGui:Destroy() end end)
	InvisOnStealV1.lagbackGui = nil
	local pg = pgui; if not pg then return end
	local gui = Instance.new("ScreenGui"); gui.Name = "LagWarn"; gui.ResetOnSpawn = false; gui.DisplayOrder = 99999; gui.Parent = pg
	InvisOnStealV1.lagbackGui = gui
	local main = Instance.new("TextLabel", gui)
	main.Size = UDim2.new(1, 0, 0, 36); main.Position = UDim2.new(0, 0, 0.5, -25)
	main.BackgroundTransparency = 1; main.Text = "LAGBACK DETECTED"
	main.TextColor3 = Color3.fromRGB(255, 60, 60); main.Font = Enum.Font.GothamBold
	main.TextSize = 28; main.TextStrokeTransparency = 0.3; main.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	local sub = Instance.new("TextLabel", gui)
	sub.Size = UDim2.new(1, 0, 0, 20); sub.Position = UDim2.new(0, 0, 0.5, 10)
	sub.BackgroundTransparency = 1; sub.Font = Enum.Font.GothamBold; sub.TextSize = 13
	sub.TextStrokeTransparency = 0.3; sub.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	if InvisOnStealV1.autoRecoverLagback then
		sub.Text = "INSTANT RECOVERING [" .. (method or "") .. "]"
		sub.TextColor3 = Color3.fromRGB(111, 167, 254)
	else
		sub.Text = "DISABLE INVIS OR YOU WILL RESET"
		sub.TextColor3 = Color3.fromRGB(255, 200, 0)
	end
	task.delay(3, function() pcall(function() if gui and gui.Parent then gui:Destroy() end end) end)
end

-- ============================================
-- CORE CLONE FUNCTIONS
-- ============================================
local function v1RemoveFolders()
	local pf = Workspace:FindFirstChild(player.Name); if not pf then return end
	pcall(function() local d = pf:FindFirstChild("DoubleRig"); if d then d:Destroy() end end)
	pcall(function() local c = pf:FindFirstChild("Constraints"); if c then c:Destroy() end end)
	local conn = pf.ChildAdded:Connect(function(child)
		if child.Name == "DoubleRig" or child.Name == "Constraints" then pcall(function() child:Destroy() end) end
	end)
	table.insert(InvisOnStealV1.semiConnections, conn)
end

local function v1DoClone()
	local char = player.Character
	if not char then return false end
	local hum = char:FindFirstChild("Humanoid")
	if not hum or hum.Health <= 0 then return false end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp or not hrp.Parent then return false end
	InvisOnStealV1.semiHip = hum.HipHeight
	InvisOnStealV1.semiOldRoot = hrp
	pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false); hum.BreakJointsOnDeath = false; hum.Health = hum.MaxHealth end)
	local tmp = Instance.new("Model"); tmp.Parent = game
	pcall(function() hum.Health = hum.MaxHealth end)
	char.Parent = tmp
	pcall(function() if hum and hum.Parent then hum.Health = hum.MaxHealth; hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end end)
	InvisOnStealV1.semiClone = hrp:Clone()
	InvisOnStealV1.semiClone.Parent = char
	hrp.Parent = Workspace.CurrentCamera
	InvisOnStealV1.semiClone.CFrame = hrp.CFrame
	InvisOnStealV1.semiClone.CanCollide = true
	InvisOnStealV1.semiClone.Transparency = 0
	char.PrimaryPart = InvisOnStealV1.semiClone
	char.Parent = Workspace
	pcall(function() if hum and hum.Parent then hum.Health = hum.MaxHealth end end)
	for _, v in pairs(char:GetDescendants()) do
		if v:IsA("Weld") or v:IsA("Motor6D") then
			if v.Part0 == hrp then v.Part0 = InvisOnStealV1.semiClone end
			if v.Part1 == hrp then v.Part1 = InvisOnStealV1.semiClone end
		end
	end
	tmp:Destroy()
	pcall(function() if hum and hum.Parent then hum.Health = hum.MaxHealth end end)
	return true
end

local function v1RevertClone()
	if not InvisOnStealV1.semiOldRoot then return false end
	if not InvisOnStealV1.semiOldRoot:IsDescendantOf(Workspace) and not InvisOnStealV1.semiOldRoot:IsDescendantOf(Workspace.CurrentCamera) then return false end
	if not player.Character then return false end
	local hum = player.Character:FindFirstChild("Humanoid"); if not hum then return false end
	pcall(function() hum.Health = hum.MaxHealth; hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false); hum.BreakJointsOnDeath = false end)
	local tmp = Instance.new("Model"); tmp.Parent = game
	pcall(function() hum.Health = hum.MaxHealth end)
	player.Character.Parent = tmp
	pcall(function() if hum and hum.Parent then hum.Health = hum.MaxHealth; hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end end)
	InvisOnStealV1.semiOldRoot.Parent = player.Character
	player.Character.PrimaryPart = InvisOnStealV1.semiOldRoot
	player.Character.Parent = Workspace
	pcall(function() if hum and hum.Parent then hum.Health = hum.MaxHealth end end)
	InvisOnStealV1.semiOldRoot.CanCollide = true
	for _, v in pairs(player.Character:GetDescendants()) do
		if v:IsA("Weld") or v:IsA("Motor6D") then
			if v.Part0 == InvisOnStealV1.semiClone then v.Part0 = InvisOnStealV1.semiOldRoot end
			if v.Part1 == InvisOnStealV1.semiClone then v.Part1 = InvisOnStealV1.semiOldRoot end
		end
	end
	pcall(function() if hum and hum.Parent then hum.Health = hum.MaxHealth end end)
	if InvisOnStealV1.semiClone then
		local cf = InvisOnStealV1.semiClone.CFrame
		pcall(function() InvisOnStealV1.semiClone:Destroy() end)
		InvisOnStealV1.semiClone = nil
		InvisOnStealV1.semiOldRoot.CFrame = cf
	end
	InvisOnStealV1.semiOldRoot = nil
	if player.Character and hum and hum.Parent then hum.HipHeight = InvisOnStealV1.semiHip or 0; hum.Health = hum.MaxHealth end
	tmp:Destroy()
	return true
end

local function v1AnimTrick()
	if not player.Character then return end
	local hum = player.Character:FindFirstChild("Humanoid"); if not hum or hum.Health <= 0 then return end
	local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://18537363391"
	local animator = hum:FindFirstChild("Animator") or Instance.new("Animator", hum)
	InvisOnStealV1.semiAnimTrack = animator:LoadAnimation(anim)
	InvisOnStealV1.semiAnimTrack.Priority = Enum.AnimationPriority.Action4
	InvisOnStealV1.semiAnimTrack.Looped = true
	InvisOnStealV1.semiAnimTrack:Play(0, 1, 0)
	anim:Destroy()
	local animConn = InvisOnStealV1.semiAnimTrack.Stopped:Connect(function()
		if InvisOnStealV1.semiInvisEnabled then task.wait(0.05); v1AnimTrick() end
	end)
	table.insert(InvisOnStealV1.semiConnections, animConn)
	task.delay(0, function()
		if InvisOnStealV1.semiAnimTrack then
			InvisOnStealV1.semiAnimTrack.TimePosition = 0.7
			task.delay(1, function() if InvisOnStealV1.semiAnimTrack then pcall(function() InvisOnStealV1.semiAnimTrack:AdjustSpeed(math.huge) end) end end)
		end
	end)
end

local function v1StartAntiDie()
	local char = player.Character; if not char then return end
	local hum = char:FindFirstChild("Humanoid"); if not hum then return end
	InvisOnStealV1.healthRestorePending = false
	InvisOnStealV1.lastKnownHealth = hum.Health
	InvisOnStealV1.stealPaused = false
	pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false); hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false); hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) end)
	if InvisOnStealV1.stateConnection then pcall(function() InvisOnStealV1.stateConnection:Disconnect() end) end
	InvisOnStealV1.stateConnection = hum.StateChanged:Connect(function(old, new)
		if not InvisOnStealV1.semiInvisEnabled then return end
		if new == Enum.HumanoidStateType.Dead then
			pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false); hum:ChangeState(Enum.HumanoidStateType.GettingUp); hum.Health = hum.MaxHealth end)
		end
	end)
	table.insert(InvisOnStealV1.semiConnections, InvisOnStealV1.stateConnection)
	if InvisOnStealV1.healthConnection then pcall(function() InvisOnStealV1.healthConnection:Disconnect() end) end
	InvisOnStealV1.healthConnection = RunService.Heartbeat:Connect(function()
		if not InvisOnStealV1.semiInvisEnabled then return end
		pcall(function()
			pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false); hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false); hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) end)
			if hum.Health < InvisOnStealV1.lastKnownHealth or hum.Health <= 0 then
				hum.Health = hum.MaxHealth
			end
			InvisOnStealV1.lastKnownHealth = hum.Health
		end)
	end)
	table.insert(InvisOnStealV1.semiConnections, InvisOnStealV1.healthConnection)
end

local function v1StopAntiDie()
	InvisOnStealV1.healthRestorePending = false
	InvisOnStealV1.stealPaused = false
	if InvisOnStealV1.stateConnection then pcall(function() InvisOnStealV1.stateConnection:Disconnect() end); InvisOnStealV1.stateConnection = nil end
	if InvisOnStealV1.healthConnection then pcall(function() InvisOnStealV1.healthConnection:Disconnect() end); InvisOnStealV1.healthConnection = nil end
	pcall(function() local c = player.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h.Health = math.max(h.Health, h.MaxHealth); h:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end end end)
end

-- ============================================
-- ENABLE - with control lock during swap
-- ============================================
local function enableV1SemiInvis()
	if InvisOnStealV1.semiInvisEnabled then return true end
	local char = player.Character
	if not char then player.CharacterAdded:Wait(); char = player.Character; task.wait(0.5) end
	local hum = char and char:FindFirstChild("Humanoid"); if not hum or hum.Health <= 0 then return false end
	local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return false end

	updateInvisStatus("LOCKING...")

	-- CONTROL LOCK: freeze during swap - longer hold for stability
	local savedWS, savedJP, savedJH = hum.WalkSpeed, hum.JumpPower, hum.JumpHeight
	local savedCF = hrp.CFrame
	pcall(function() hum.WalkSpeed = 0; hum.JumpPower = 0; hum.JumpHeight = 0; hrp.Anchored = true end)
	task.wait(0.15)
	pcall(function() hrp.Anchored = true; hrp.CFrame = savedCF end)

	updateInvisStatus("ENABLING...")
	v1StartAntiDie()
	v1RemoveFolders()
	pcall(function() hrp.Anchored = false end)
	task.wait(0.15)

	-- Retry clone up to 3 times
	local success = false
	for attempt = 1, 3 do
		success = v1DoClone()
		if success then break end
		task.wait(0.15 * attempt)
	end
	if not success then
		pcall(function() hum.WalkSpeed = savedWS; hum.JumpPower = savedJP; hum.JumpHeight = savedJH; hrp.Anchored = false end)
		v1StopAntiDie(); updateInvisStatus("FAILED"); return false
	end

	task.wait(0.2)
	v1AnimTrick()

	-- UNLOCK controls - longer settle time
	task.wait(0.15)
	pcall(function()
		local c = player.Character; if c then
			local h = c:FindFirstChild("Humanoid"); local r = c.PrimaryPart or c:FindFirstChild("HumanoidRootPart")
			if h then h.WalkSpeed = savedWS > 0 and savedWS or 16; h.JumpPower = savedJP > 0 and savedJP or 50; h.JumpHeight = savedJH > 0 and savedJH or 7.2; h.AutoRotate = true end
			if r then r.Anchored = false; r.AssemblyLinearVelocity = Vector3.zero; r.AssemblyAngularVelocity = Vector3.zero end
			if InvisOnStealV1.semiClone then InvisOnStealV1.semiClone.Anchored = false; InvisOnStealV1.semiClone.AssemblyLinearVelocity = Vector3.zero end
			if InvisOnStealV1.semiOldRoot then InvisOnStealV1.semiOldRoot.Anchored = false; InvisOnStealV1.semiOldRoot.AssemblyLinearVelocity = Vector3.zero end
		end
	end)

	InvisOnStealV1.lastSetOldRootPos = nil
	InvisOnStealV1.lastClonePos = nil
	local graceUntil = tick() + 3.0

	-- PreSimulation loop
	InvisOnStealV1.semiConnection = RunService.PreSimulation:Connect(function()
		if not InvisOnStealV1.semiInvisEnabled then return end
		if InvisOnStealV1.needsRecover then return end
		local oldRoot = InvisOnStealV1.semiOldRoot
		local clone = InvisOnStealV1.semiClone
		if not oldRoot then InvisOnStealV1.needsRecover = true; return end
		if not clone or not clone.Parent then InvisOnStealV1.needsRecover = true; return end
		local c = player.Character; local h = c and c:FindFirstChild("Humanoid")
		if not c or not h then InvisOnStealV1.needsRecover = true; return end
		local root = c.PrimaryPart or c:FindFirstChild("HumanoidRootPart")
		if not root or not root.Parent then InvisOnStealV1.needsRecover = true; return end

		-- Force oldRoot into camera every frame
		if oldRoot.Parent ~= Workspace.CurrentCamera then
			pcall(function() oldRoot.Parent = Workspace.CurrentCamera end)
			if oldRoot.Parent ~= Workspace.CurrentCamera then
				showLagbackGui("REPARENT"); InvisOnStealV1.lagbackCount = InvisOnStealV1.lagbackCount + 1
				if InvisOnStealV1.autoRecoverLagback then InvisOnStealV1.needsRecover = true end; return
			end
		end

		-- Lagback detection (skip during grace)
		if tick() > graceUntil then
			if InvisOnStealV1.lastSetOldRootPos then
				local dist = (oldRoot.Position - InvisOnStealV1.lastSetOldRootPos).Magnitude
				if dist > InvisOnStealV1.LAGBACK_THRESHOLD then
					showLagbackGui("POS:" .. math.floor(dist)); InvisOnStealV1.lagbackCount = InvisOnStealV1.lagbackCount + 1
					if InvisOnStealV1.autoRecoverLagback then InvisOnStealV1.needsRecover = true; return end
				end
			end
			if InvisOnStealV1.lastClonePos and clone.Parent then
				local cd = (clone.Position - InvisOnStealV1.lastClonePos).Magnitude
				if cd > 30 then
					showLagbackGui("CLONE:" .. math.floor(cd))
					if InvisOnStealV1.autoRecoverLagback then InvisOnStealV1.needsRecover = true; return end
				end
			end
		end
		if clone.Parent then InvisOnStealV1.lastClonePos = clone.Position end

		local useD, useR = InvisOnStealV1.DEPTH, InvisOnStealV1.ROTATION
		if InvisOnStealV1.autoRotateEnabled then useD, useR = getAutoRotation() end
		useD = math.clamp(useD, 0, 0.09)
		local cf = root.CFrame - Vector3.new(InvisOnStealV1.X_OFFSET, h.HipHeight + (root.Size.Y / 2) - 1 + useD, InvisOnStealV1.Z_OFFSET)
		oldRoot.CFrame = cf * CFrame.Angles(math.rad(useR), 0, 0)
		oldRoot.Velocity = InvisOnStealV1.SYNC_VELOCITY and root.Velocity or Vector3.zero
		oldRoot.AssemblyLinearVelocity = root.AssemblyLinearVelocity
		oldRoot.CanCollide = false
		oldRoot.Transparency = InvisOnStealV1.CLONE_VISIBLE and 0.3 or 1
		InvisOnStealV1.lastSetOldRootPos = oldRoot.Position
		if clone.Parent then clone.CanCollide = true end
	end)
	table.insert(InvisOnStealV1.semiConnections, InvisOnStealV1.semiConnection)

	InvisOnStealV1.semiCharConnection = player.CharacterAdded:Connect(function()
		InvisOnStealV1.healthRestorePending = false; InvisOnStealV1.needsRecover = false
		pcall(function() if InvisOnStealV1.semiAnimTrack then InvisOnStealV1.semiAnimTrack:Stop(); InvisOnStealV1.semiAnimTrack:Destroy() end end)
		InvisOnStealV1.semiAnimTrack = nil
		pcall(function() if InvisOnStealV1.semiConnection then InvisOnStealV1.semiConnection:Disconnect() end end)
		InvisOnStealV1.semiConnection = nil; InvisOnStealV1.semiClone = nil; InvisOnStealV1.semiOldRoot = nil
		v1StopAntiDie()
		for _, conn in ipairs(InvisOnStealV1.semiConnections) do if conn then pcall(function() conn:Disconnect() end) end end
		InvisOnStealV1.semiConnections = {}; InvisOnStealV1.semiInvisEnabled = false; InvisStealGui.isInvisActive = false
		updateInvisStatus("RESPAWNED")
	end)
	table.insert(InvisOnStealV1.semiConnections, InvisOnStealV1.semiCharConnection)
	InvisOnStealV1.semiInvisEnabled = true; updateInvisStatus("ACTIVE"); return true
end

-- ============================================
-- DISABLE
-- ============================================
local function disableV1SemiInvis()
	InvisOnStealV1.healthRestorePending = false; InvisOnStealV1.needsRecover = false
	InvisOnStealV1.stealPaused = false
	local char = player.Character; local hum = char and char:FindFirstChild("Humanoid")
	local valid = char and hum and hum.Parent and hum.Health > 0
	local protActive = true
	if valid then task.spawn(function() while protActive do pcall(function() local c = player.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h:SetStateEnabled(Enum.HumanoidStateType.Dead, false); if h.Health <= 0 then h.Health = h.MaxHealth end end end end); task.wait() end end) end
	pcall(function() if InvisOnStealV1.semiAnimTrack then InvisOnStealV1.semiAnimTrack:Stop(); InvisOnStealV1.semiAnimTrack:Destroy() end end); InvisOnStealV1.semiAnimTrack = nil
	pcall(function() if InvisOnStealV1.semiConnection then InvisOnStealV1.semiConnection:Disconnect() end end); InvisOnStealV1.semiConnection = nil
	pcall(function() if InvisOnStealV1.semiCharConnection then InvisOnStealV1.semiCharConnection:Disconnect() end end); InvisOnStealV1.semiCharConnection = nil
	if valid then
		pcall(function() hum.Health = hum.MaxHealth; hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false); hum.BreakJointsOnDeath = false end)
		v1RevertClone(); v1RemoveFolders()
		pcall(function() local c = player.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h.Health = h.MaxHealth end end end)
	else InvisOnStealV1.semiClone = nil; InvisOnStealV1.semiOldRoot = nil end
	v1StopAntiDie(); protActive = false
	for _, conn in ipairs(InvisOnStealV1.semiConnections) do if conn then pcall(function() conn:Disconnect() end) end end
	InvisOnStealV1.semiConnections = {}; InvisOnStealV1.semiInvisEnabled = false
	InvisOnStealV1.lastSetOldRootPos = nil; InvisOnStealV1.lastClonePos = nil
	pcall(function() local c = player.Character; if c then local h = c:FindFirstChild("Humanoid"); if h then h.WalkSpeed = 16 end end end)
	pcall(function() if InvisOnStealV1.lagbackGui then InvisOnStealV1.lagbackGui:Destroy(); InvisOnStealV1.lagbackGui = nil end end)
	-- Steal cache cleanup handled by steal engine itself (don't reset mid-cycle)
	updateInvisStatus("DISABLED")
end

-- ============================================
-- INSTANT RECOVERY WATCHER
-- No backoff, no delay - immediately re-enable
-- ============================================
local function startRecoveryWatcher()
	if InvisOnStealV1.recoverLoopRunning then return end
	InvisOnStealV1.recoverLoopRunning = true
	task.spawn(function()
		while InvisOnStealV1.recoverLoopRunning do
			if InvisOnStealV1.needsRecover and InvisOnStealV1.semiInvisEnabled then
				InvisOnStealV1.needsRecover = false
				InvisOnStealV1.totalRecovers = InvisOnStealV1.totalRecovers + 1
				updateInvisStatus("RECOVERING #" .. InvisOnStealV1.totalRecovers)
				-- Disable
				InvisStealGui.isInvisActive = false
				pcall(disableV1SemiInvis)
				task.wait(0.2)
				-- Reset velocities
				pcall(function()
					local c = player.Character
					if c then
						local r = c:FindFirstChild("HumanoidRootPart")
						if r then r.AssemblyLinearVelocity = Vector3.zero; r.AssemblyAngularVelocity = Vector3.zero end
					end
				end)
				-- Only re-enable if still stealing
				local stillStealing = player:GetAttribute("Stealing") == true
				local ch = player.Character
				local canEnable = ch and ch:FindFirstChild("Humanoid") and ch:FindFirstChild("HumanoidRootPart")
				if stillStealing and canEnable and InvisOnStealV1.autoOnSteal then
					InvisStealGui.isInvisActive = true
					local ok = pcall(enableV1SemiInvis)
					if not ok or not InvisOnStealV1.semiInvisEnabled then
						task.wait(0.2); pcall(enableV1SemiInvis)
					end
					updateInvisStatus(InvisOnStealV1.semiInvisEnabled and "RECOVERED" or "FAILED")
				else
					InvisStealGui.isInvisActive = false
					updateInvisStatus("READY")
				end
				task.wait(0.5)
			end
			task.wait(0.1)
		end
	end)
end

local function stopRecoveryWatcher()
	InvisOnStealV1.recoverLoopRunning = false; InvisOnStealV1.needsRecover = false
end

-- ============================================
-- INVIS GUI - Clean themed style
-- ============================================
local function createInvisStealGui()
	if InvisStealGui.gui then return end
	InvisStealGui.isInvisActive = false; InvisOnStealV1.semiInvisEnabled = false; pcall(disableV1SemiInvis)
	if config.invisDepth then InvisOnStealV1.DEPTH = math.clamp(config.invisDepth, 0, 0.09) end
	if config.invisRotation then InvisOnStealV1.ROTATION = config.invisRotation end
	if config.invisAutoRotate ~= nil then InvisOnStealV1.autoRotateEnabled = config.invisAutoRotate end
	if config.invisAutoOnSteal ~= nil then InvisOnStealV1.autoOnSteal = config.invisAutoOnSteal else InvisOnStealV1.autoOnSteal = true end
	if config.invisAutoRecover ~= nil then InvisOnStealV1.autoRecoverLagback = config.invisAutoRecover else InvisOnStealV1.autoRecoverLagback = true end
	local pg = pgui; if not pg then return end
	local gui = Instance.new("ScreenGui"); gui.Name = "NordicInvis"; gui.ResetOnSpawn = false; gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gui.Parent = pg
	InvisStealGui.gui = gui; UI.invisStealGui = gui

	local c = Instance.new("Frame", gui); c.Name = "InvisContainer"
	c.Size = UDim2.new(0, 260, 0, 330); c.BackgroundColor3 = Color3.fromRGB(15, 15, 22); c.BackgroundTransparency = 0.2
	c.BorderSizePixel = 0; c.ZIndex = 50
	Instance.new("UICorner", c).CornerRadius = UDim.new(0, 12)
	local cStroke = Instance.new("UIStroke", c); cStroke.Color = Color3.fromRGB(45, 45, 65); cStroke.Transparency = 0.2; cStroke.Thickness = 1.5; cStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	if config.invisStealGuiPosX and config.invisStealGuiPosY then c.Position = UDim2.new(0, config.invisStealGuiPosX, 0, config.invisStealGuiPosY)
	else c.Position = UDim2.new(0.5, -130, 0.5, -165) end
	DragSystem.makeDraggable(c, c, "invisStealGuiPosX", "invisStealGuiPosY")

	local title = Instance.new("TextLabel", c); title.Size = UDim2.new(1, -90, 0, 30); title.Position = UDim2.new(0, 10, 0, 0)
	title.BackgroundTransparency = 1; title.Text = "Invis Panel"; title.Font = Enum.Font.GothamBold
	title.TextColor3 = Color3.fromRGB(255, 255, 255); title.TextSize = 14; title.TextXAlignment = Enum.TextXAlignment.Left; title.ZIndex = 52

	local status = Instance.new("TextLabel", c); status.Size = UDim2.new(0, 80, 0, 30)
	status.Position = UDim2.new(1, -90, 0, 0); status.BackgroundTransparency = 1
	status.Text = "DISABLED"; status.TextColor3 = Color3.fromRGB(255, 80, 80); status.Font = Enum.Font.GothamBold
	status.TextSize = 10; status.TextXAlignment = Enum.TextXAlignment.Right; status.ZIndex = 52
	InvisStealGui.statusLabel = status

	local function mkToggle(yPos, txt, isOn, callback)
		local btn = Instance.new("TextButton", c); btn.Size = UDim2.new(0, 240, 0, 30)
		btn.Position = UDim2.new(0, 10, 0, yPos); btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		btn.BackgroundTransparency = isOn and 0.3 or 0.5; btn.BorderSizePixel = 0; btn.Text = ""; btn.AutoButtonColor = false; btn.ZIndex = 51
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
		local lbl = Instance.new("TextLabel", btn); lbl.Size = UDim2.new(1, -50, 1, 0); lbl.Position = UDim2.new(0, 10, 0, 0)
		lbl.BackgroundTransparency = 1; lbl.Text = txt; lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
		lbl.TextSize = 11; lbl.Font = Enum.Font.GothamBold; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.ZIndex = 52
		local ind = Instance.new("TextLabel", btn); ind.Size = UDim2.new(0, 32, 1, 0); ind.Position = UDim2.new(1, -38, 0, 0)
		ind.BackgroundTransparency = 1; ind.Text = isOn and "ON" or "OFF"
		ind.TextColor3 = isOn and Color3.fromRGB(111, 167, 254) or Color3.fromRGB(255, 80, 80)
		ind.TextSize = 10; ind.Font = Enum.Font.GothamBold; ind.ZIndex = 52
		local togState = isOn
		btn.MouseButton1Click:Connect(function()
			togState = not togState
			btn.BackgroundTransparency = togState and 0.2 or 0.4
			ind.Text = togState and "ON" or "OFF"
			ind.TextColor3 = togState and Color3.fromRGB(111, 167, 254) or Color3.fromRGB(255, 80, 80)
			callback(togState)
		end)
	end
	mkToggle(35, "Auto During Steal", InvisOnStealV1.autoOnSteal, function(v) InvisOnStealV1.autoOnSteal = v; config.invisAutoOnSteal = v; pcall(saveConfig) end)
	mkToggle(70, "Auto Recover Lagback", InvisOnStealV1.autoRecoverLagback, function(v) InvisOnStealV1.autoRecoverLagback = v; config.invisAutoRecover = v; pcall(saveConfig) end)
	mkToggle(105, "Auto Rotate", InvisOnStealV1.autoRotateEnabled, function(v) InvisOnStealV1.autoRotateEnabled = v; config.invisAutoRotate = v; pcall(saveConfig) end)

	local eb = Instance.new("TextButton", c); eb.Size = UDim2.new(0, 115, 0, 30); eb.Position = UDim2.new(0, 10, 0, 145)
	eb.BackgroundColor3 = Color3.fromRGB(50, 100, 180); eb.BackgroundTransparency = 0.15; eb.Text = "Enable"
	eb.TextColor3 = Color3.fromRGB(255, 255, 255); eb.Font = Enum.Font.GothamBold; eb.TextSize = 13
	eb.AutoButtonColor = false; eb.BorderSizePixel = 0; eb.ZIndex = 51; Instance.new("UICorner", eb).CornerRadius = UDim.new(0, 8)
	local db = Instance.new("TextButton", c); db.Size = UDim2.new(0, 115, 0, 30); db.Position = UDim2.new(0, 135, 0, 145)
	db.BackgroundColor3 = Color3.fromRGB(160, 30, 30); db.BackgroundTransparency = 0.15; db.Text = "Disable"
	db.TextColor3 = Color3.fromRGB(255, 255, 255); db.Font = Enum.Font.GothamBold; db.TextSize = 13
	db.AutoButtonColor = false; db.BorderSizePixel = 0; db.ZIndex = 51; Instance.new("UICorner", db).CornerRadius = UDim.new(0, 8)

	eb.MouseButton1Click:Connect(function() if not InvisStealGui.isInvisActive then InvisStealGui.isInvisActive = true; pcall(enableV1SemiInvis) end end)
	db.MouseButton1Click:Connect(function() if InvisStealGui.isInvisActive then InvisStealGui.isInvisActive = false; pcall(disableV1SemiInvis) end end)

	local svDb = nil
	local function ds() if svDb then return end; svDb = true; task.delay(0.5, function() svDb = nil; pcall(saveConfig) end) end

	local function mkSlider(yP, lbl, mn, mx, cur, sfx, onC, isDecimal)
		local r = Instance.new("Frame", c); r.Size = UDim2.new(0, 240, 0, 38); r.Position = UDim2.new(0, 10, 0, yP)
		r.BackgroundTransparency = 1; r.ZIndex = 51
		local lb = Instance.new("TextLabel", r); lb.Size = UDim2.new(0, 100, 0, 14); lb.BackgroundTransparency = 1
		lb.Text = lbl; lb.TextColor3 = Color3.fromRGB(200, 200, 200); lb.Font = Enum.Font.GothamBold; lb.TextSize = 11
		lb.TextXAlignment = Enum.TextXAlignment.Left; lb.ZIndex = 52
		local vl = Instance.new("TextLabel", r); vl.Size = UDim2.new(0, 60, 0, 14); vl.Position = UDim2.new(1, -60, 0, 0)
		vl.BackgroundTransparency = 1; vl.TextColor3 = Color3.fromRGB(111, 167, 254)
		vl.Font = Enum.Font.GothamBold; vl.TextSize = 11; vl.TextXAlignment = Enum.TextXAlignment.Right; vl.ZIndex = 52
		if isDecimal then vl.Text = string.format("%.3f", cur) .. (sfx or "")
		else vl.Text = tostring(math.floor(cur)) .. (sfx or "") end
		local tr = Instance.new("Frame", r); tr.Size = UDim2.new(1, 0, 0, 6); tr.Position = UDim2.new(0, 0, 0, 22)
		tr.BackgroundColor3 = Color3.fromRGB(40, 40, 55); tr.BorderSizePixel = 0; tr.ZIndex = 52
		Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
		local fl = Instance.new("Frame", tr); fl.Size = UDim2.new(math.clamp((cur - mn) / (mx - mn), 0, 1), 0, 1, 0)
		fl.BackgroundColor3 = Color3.fromRGB(111, 167, 254); fl.BorderSizePixel = 0; fl.ZIndex = 53
		Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)
		local kn = Instance.new("Frame", tr); kn.Size = UDim2.new(0, 14, 0, 14)
		kn.Position = UDim2.new(math.clamp((cur - mn) / (mx - mn), 0, 1), -7, 0.5, -7)
		kn.BackgroundColor3 = Color3.fromRGB(255, 255, 255); kn.BorderSizePixel = 0; kn.ZIndex = 54
		Instance.new("UICorner", kn).CornerRadius = UDim.new(1, 0)
		local dragging = false
		local ha = Instance.new("TextButton", tr); ha.Size = UDim2.new(1, 0, 1, 14); ha.Position = UDim2.new(0, 0, 0, -7)
		ha.BackgroundTransparency = 1; ha.Text = ""; ha.ZIndex = 55
		local function upd(ix)
			local rl = math.clamp((ix - tr.AbsolutePosition.X) / tr.AbsoluteSize.X, 0, 1)
			local v
			if isDecimal then
				v = mn + rl * (mx - mn); v = math.floor(v * 1000 + 0.5) / 1000
				v = math.clamp(v, mn, mx); vl.Text = string.format("%.3f", v) .. (sfx or "")
			else
				v = math.floor(mn + rl * (mx - mn)); vl.Text = tostring(v) .. (sfx or "")
			end
			fl.Size = UDim2.new(rl, 0, 1, 0); kn.Position = UDim2.new(rl, -7, 0.5, -7); onC(v)
		end
		ha.MouseButton1Down:Connect(function() dragging = true end)
		UserInputService.InputEnded:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end
		end)
		UserInputService.InputChanged:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then upd(inp.Position.X) end
		end)
		ha.MouseButton1Click:Connect(function() upd(player:GetMouse().X) end)
		return {r = r, vl = vl, fl = fl, kn = kn, tr = tr, mn = mn, mx = mx, sfx = sfx, dragging = function() return dragging end}
	end

	local degSym = string.char(194, 176)
	local rotSlider = mkSlider(190, "Rotation", 0, 360, InvisOnStealV1.ROTATION, degSym, function(v) InvisOnStealV1.ROTATION = v; config.invisRotation = v; ds() end, false)
	task.spawn(function()
		local lastShown = -1
		local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		while rotSlider.r and rotSlider.r.Parent and InvisStealGui.gui and InvisStealGui.gui.Parent do
			if InvisOnStealV1.autoRotateEnabled and not rotSlider.dragging() then
				local cur = math.floor(_lastAutoR)
				if cur ~= lastShown then
					lastShown = cur
					local rl = math.clamp((cur - rotSlider.mn) / (rotSlider.mx - rotSlider.mn), 0, 1)
					rotSlider.vl.Text = tostring(cur) .. rotSlider.sfx
					TweenService:Create(rotSlider.fl, tweenInfo, {Size = UDim2.new(rl, 0, 1, 0)}):Play()
					TweenService:Create(rotSlider.kn, tweenInfo, {Position = UDim2.new(rl, -7, 0.5, -7)}):Play()
				end
			else lastShown = -1 end
			task.wait(0.08)
		end
	end)

	mkSlider(235, "Depth", 0, 0.09, math.clamp(InvisOnStealV1.DEPTH, 0, 0.09), "", function(v) InvisOnStealV1.DEPTH = v; config.invisDepth = v; ds() end, true)
	startRecoveryWatcher()
end

local function destroyInvisStealGui()
	pcall(function() if InvisStealGui.gui then InvisStealGui.gui:Destroy() end end)
	InvisStealGui.gui = nil; InvisStealGui.statusLabel = nil; UI.invisStealGui = nil
	InvisStealGui.isInvisActive = false; InvisOnStealV1.semiInvisEnabled = false
	pcall(disableV1SemiInvis); stopRecoveryWatcher()
end

local function startInvisOnStealV1()
	createInvisStealGui(); InvisOnStealV1.enabled = true
	if InvisOnStealV1.autoStealConn then pcall(function() InvisOnStealV1.autoStealConn:Disconnect() end) end
	InvisOnStealV1.autoStealConn = player:GetAttributeChangedSignal("Stealing"):Connect(function()
		if not InvisOnStealV1.enabled or not InvisOnStealV1.autoOnSteal then return end
		if InvisOnStealV1.needsRecover then return end
		local isStealing = player:GetAttribute("Stealing") == true
		if isStealing and not InvisStealGui.isInvisActive then
			local ch = player.Character
			if ch and ch:FindFirstChild("Humanoid") and ch:FindFirstChild("HumanoidRootPart") then
				InvisStealGui.isInvisActive = true; pcall(enableV1SemiInvis)
			end
		elseif not isStealing and InvisStealGui.isInvisActive then
			InvisStealGui.isInvisActive = false; pcall(disableV1SemiInvis)
		end
	end)
end

local function stopInvisOnStealV1()
	if InvisOnStealV1.autoStealConn then pcall(function() InvisOnStealV1.autoStealConn:Disconnect() end); InvisOnStealV1.autoStealConn = nil end
	destroyInvisStealGui(); InvisOnStealV1.enabled = false; InvisOnStealV1.needsRecover = false
	InvisStealGui.isInvisActive = false; InvisOnStealV1.semiInvisEnabled = false; pcall(disableV1SemiInvis)
end

State.startInvisOnStealV1 = startInvisOnStealV1
State.stopInvisOnStealV1 = stopInvisOnStealV1
State.InvisOnStealV1 = InvisOnStealV1
State.InvisStealGui = InvisStealGui
State.createInvisStealGui = createInvisStealGui
State.enableV1SemiInvis = enableV1SemiInvis
State.disableV1SemiInvis = disableV1SemiInvis

InvisStealGui.isInvisActive = false; InvisOnStealV1.semiInvisEnabled = false; pcall(disableV1SemiInvis)
if config.invisOnStealEnabled then task.spawn(function() task.wait(1); startInvisOnStealV1() end) end

-- Auto Destroy Turret on Steal System
local AutoDestroyTurretOnSteal = {
	enabled = false,
	connection = nil,
	wasStealingBefore = false,
}

local function startAutoDestroyTurretOnSteal()
	if AutoDestroyTurretOnSteal.connection then return end
	AutoDestroyTurretOnSteal.enabled = true
	AutoDestroyTurretOnSteal.wasStealingBefore = player:GetAttribute("Stealing") == true
	
	-- If already stealing, start turret destroyer
	if AutoDestroyTurretOnSteal.wasStealingBefore and config.autoDestroyTurretOnSteal then
		if State.startAntiSentry then
			pcall(State.startAntiSentry)
		end
	end
	
	AutoDestroyTurretOnSteal.connection = player:GetAttributeChangedSignal("Stealing"):Connect(function()
		local isStealingNow = player:GetAttribute("Stealing") == true
		
		if config.autoDestroyTurretOnSteal then
			if isStealingNow and not AutoDestroyTurretOnSteal.wasStealingBefore then
				-- Started stealing - activate turret destroyer
				if State.startAntiSentry then
					pcall(State.startAntiSentry)
				end
			elseif not isStealingNow and AutoDestroyTurretOnSteal.wasStealingBefore then
				-- Stopped stealing - deactivate turret destroyer
				if State.stopAntiSentry then
					pcall(State.stopAntiSentry)
				end
			end
		end
		
		AutoDestroyTurretOnSteal.wasStealingBefore = isStealingNow
	end)
end

local function stopAutoDestroyTurretOnSteal()
	if AutoDestroyTurretOnSteal.connection then
		AutoDestroyTurretOnSteal.connection:Disconnect()
		AutoDestroyTurretOnSteal.connection = nil
	end
	AutoDestroyTurretOnSteal.enabled = false
	AutoDestroyTurretOnSteal.wasStealingBefore = false
	-- Stop turret destroyer when disabling
	if State.stopAntiSentry then
		pcall(State.stopAntiSentry)
	end
end

State.startAutoDestroyTurretOnSteal = startAutoDestroyTurretOnSteal
State.stopAutoDestroyTurretOnSteal = stopAutoDestroyTurretOnSteal
State.AutoDestroyTurretOnSteal = AutoDestroyTurretOnSteal

-- Start auto destroy turret on steal if enabled
task.spawn(function()
	task.wait(1.5)
	if config.autoDestroyTurretOnSteal then
		startAutoDestroyTurretOnSteal()
	end
end)

local AutoKickAfterSteal = {
	enabled = false,
	connections = {},
	STEAL_KEYWORD = "you stole",
	KICK_MESSAGE = "Stole a brainrot! ;)"
}

local function hasStealKeyword(text)
	if typeof(text) ~= "string" then return false end
	return string.find(string.lower(text), AutoKickAfterSteal.STEAL_KEYWORD) ~= nil
end

local function kickPlayerAfterSteal()
	pcall(function()
		game:Shutdown()
	end)
end

local function scanGuiForSteal(parent)
	for _, obj in ipairs(parent:GetDescendants()) do
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			if hasStealKeyword(obj.Text) then
				kickPlayerAfterSteal()
				return true
			end
			local conn = obj:GetPropertyChangedSignal("Text"):Connect(function()
				if AutoKickAfterSteal.enabled and hasStealKeyword(obj.Text) then
					kickPlayerAfterSteal()
				end
			end)
			table.insert(AutoKickAfterSteal.connections, conn)
		end
	end
	return false
end

local function setupGuiWatcherForSteal(gui)
	local conn = gui.DescendantAdded:Connect(function(desc)
		if not AutoKickAfterSteal.enabled then return end
		if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
			if hasStealKeyword(desc.Text) then
				kickPlayerAfterSteal()
			end
			local textConn = desc:GetPropertyChangedSignal("Text"):Connect(function()
				if AutoKickAfterSteal.enabled and hasStealKeyword(desc.Text) then
					kickPlayerAfterSteal()
				end
			end)
			table.insert(AutoKickAfterSteal.connections, textConn)
		end
	end)
	table.insert(AutoKickAfterSteal.connections, conn)
end

local function startAutoKickAfterSteal()
	if AutoKickAfterSteal.enabled then return end
	AutoKickAfterSteal.enabled = true

	for _, gui in ipairs(pgui:GetChildren()) do
		setupGuiWatcherForSteal(gui)
		scanGuiForSteal(gui)
	end

	local conn = pgui.ChildAdded:Connect(function(gui)
		if not AutoKickAfterSteal.enabled then return end
		setupGuiWatcherForSteal(gui)
		scanGuiForSteal(gui)
	end)
	table.insert(AutoKickAfterSteal.connections, conn)
end

local function stopAutoKickAfterSteal()
	if not AutoKickAfterSteal.enabled then return end
	AutoKickAfterSteal.enabled = false

	for _, conn in ipairs(AutoKickAfterSteal.connections) do
		if typeof(conn) == "RBXScriptConnection" then
			pcall(function() conn:Disconnect() end)
		end
	end
	AutoKickAfterSteal.connections = {}
end

State.startAutoKickAfterSteal = startAutoKickAfterSteal
State.stopAutoKickAfterSteal = stopAutoKickAfterSteal
State.AutoKickAfterSteal = AutoKickAfterSteal

if config.autoKickAfterSteal then
	task.spawn(function()
		task.wait(1)
		startAutoKickAfterSteal()
	end)
end

State.BODY_SWAP_DURATION = 1.2
State.BODY_SWAP_DISTANCE = 50
local function stopBodySwap()
	if State.bodySwapConnection then
		State.bodySwapConnection:Disconnect()
		State.bodySwapConnection = nil
	end
	State.bodySwapActive = false
end
local function hasBodySwapPotion()
	return player.Backpack:FindFirstChild("Body Swap Potion") or
	       (player.Character and player.Character:FindFirstChild("Body Swap Potion"))
end
local function isPetInMyPlot(petPos)
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return false end
	for _, plot in ipairs(plots:GetChildren()) do
		local sign = plot:FindFirstChild("PlotSign")
		if sign then
			local surfaceGui = sign:FindFirstChildWhichIsA("SurfaceGui", true)
			if surfaceGui then
				local label = surfaceGui:FindFirstChildWhichIsA("TextLabel", true)
				if label then
					local text = label.Text:lower()
					local isMyPlot = text:find(player.DisplayName:lower()) or text:find(player.Name:lower())
					if isMyPlot then
						local plotPivot = plot:GetPivot().Position
						local distToPlot = math.sqrt((petPos.X - plotPivot.X)^2 + (petPos.Z - plotPivot.Z)^2)
						if distToPlot < 35 then
							return true
						end
					end
				end
			end
		end
	end
	return false
end
local function findPlayerNearPet(petPos, ownerName)
	if petPos.Y > 25 then return nil end
	if petPos.X > -280 or petPos.X < -520 then return nil end
	if not ownerName then return nil end
	local ownerPlayer = Players:FindFirstChild(ownerName)
	if not ownerPlayer or not ownerPlayer.Character then return nil end
	local pHRP = ownerPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not pHRP then return nil end
	local pPos = pHRP.Position
	local petFloor = petPos.Y < 10 and 1 or 2
	local pFloor = pPos.Y < 10 and 1 or 2
	local playerInPlots = pPos.X < -280 and pPos.X > -520
	if pFloor == petFloor and playerInPlots then
		local dist = math.sqrt((pPos.X - petPos.X)^2 + (pPos.Z - petPos.Z)^2)
		if dist < 60 then
			return ownerPlayer
		end
	end
	return nil
end
local function bodySwapToPlayer(targetPlayer)
	if not targetPlayer or not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
		return false
	end
	local char = player.Character
	if not char then return false end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	local potion = player.Backpack:FindFirstChild("Body Swap Potion") or char:FindFirstChild("Body Swap Potion")
	if potion and potion.Parent == player.Backpack then
		hum:EquipTool(potion)
	end
	task.wait(0.2)
	local equipped = char:FindFirstChild("Body Swap Potion")
	if not equipped then return false end
	for wave = 1, 8 do
		if not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
			break
		end
		local targetHRP = targetPlayer.Character.HumanoidRootPart
		hrp.CFrame = targetHRP.CFrame * CFrame.new(0, 0, 2)
		for i = 1, 30 do
			pcall(function() equipped:Activate() end)
		end
		task.wait()
	end
	return true
end
local lastBodySwapTime = 0
State.BODY_SWAP_COOLDOWN = 3

local FlightHold = {
	enabled = false,
	bodyPosition = nil,
	updateConnection = nil,
	targetIndex = nil,
	lastCheckedIndex = nil,
	character = nil,
	holdY = 23,
}

local function flightHoldGetTargetPosition(targetIndex)
	local S = _G.S1
	if not S then return nil end

	if S.getTopStealTargets then
		local targets = S.getTopStealTargets()
		if targets and #targets > 0 then
			local index = targetIndex or 1
			if index >= 1 and index <= #targets then
				local target = targets[index]
				if target and target.animalData then
					local petData = target.animalData
					local plots = Workspace:FindFirstChild("Plots")
					if plots then
						local plot = plots:FindFirstChild(petData.plot)
						if plot then
							local podiums = plot:FindFirstChild("AnimalPodiums")
							if podiums then
								local podium = podiums:FindFirstChild(tostring(petData.slot))
								if podium then
									return podium:GetPivot().Position
								end
							end
						end
					end
				end
			end
		end
	end

	return nil
end

local function flightHoldDestroy()
	FlightHold.enabled = false
	FlightHold.targetIndex = nil
	FlightHold.lastCheckedIndex = nil
	FlightHold.character = nil

	if FlightHold.updateConnection then
		pcall(function() FlightHold.updateConnection:Disconnect() end)
		FlightHold.updateConnection = nil
	end

	if FlightHold.bodyPosition and FlightHold.bodyPosition.Parent then
		pcall(function() FlightHold.bodyPosition:Destroy() end)
		FlightHold.bodyPosition = nil
	end

	local ch = player.Character
	if ch and ch.PrimaryPart then
		local bp = ch.PrimaryPart:FindFirstChild("FlightHold")
		if bp then pcall(function() bp:Destroy() end) end
	end

	if _G.hideFlightHoldStop then
		_G.hideFlightHoldStop()
	end
end

_G.destroyFlightHold = flightHoldDestroy

local function flightHoldCreate(targetPosition, baseBoundaryCheckFn, upperFloorCheckFn)
	local ch = player.Character
	if not ch or not ch.PrimaryPart then return end

	if baseBoundaryCheckFn and not baseBoundaryCheckFn(ch.PrimaryPart.Position) then
		return
	end

	flightHoldDestroy()

	FlightHold.bodyPosition = Instance.new("BodyPosition")
	FlightHold.bodyPosition.Name = "FlightHold"
	FlightHold.bodyPosition.P = 10000
	FlightHold.bodyPosition.D = 500
	FlightHold.bodyPosition.MaxForce = Vector3.new(6000, 40000, 6000)
	FlightHold.bodyPosition.Position = targetPosition
	FlightHold.bodyPosition.Parent = ch.PrimaryPart

	FlightHold.enabled = true
	FlightHold.character = ch
	FlightHold.targetIndex = State.selectedStealIndex or 1
	FlightHold.lastCheckedIndex = FlightHold.targetIndex

	if _G.showFlightHoldStop then
		_G.showFlightHoldStop(flightHoldDestroy)
	end

	FlightHold.updateConnection = RunService.Heartbeat:Connect(function()
		if not FlightHold.enabled then
			flightHoldDestroy()
			return
		end

		if not FlightHold.bodyPosition or not FlightHold.bodyPosition.Parent then
			flightHoldDestroy()
			return
		end

		if player:GetAttribute("Stealing") == true then
			flightHoldDestroy()
			return
		end

		local currentChar = player.Character
		if not currentChar or currentChar ~= FlightHold.character then
			flightHoldDestroy()
			return
		end

		local hrp = currentChar:FindFirstChild("HumanoidRootPart")
		if not hrp then
			flightHoldDestroy()
			return
		end

		if baseBoundaryCheckFn and not baseBoundaryCheckFn(hrp.Position) then
			flightHoldDestroy()
			return
		end

		local currentIndex = State.selectedStealIndex or 1
		if currentIndex ~= FlightHold.lastCheckedIndex then
			FlightHold.lastCheckedIndex = currentIndex

			local newPos = flightHoldGetTargetPosition(currentIndex)
			if newPos then
				local isUpper = upperFloorCheckFn and upperFloorCheckFn(newPos.Y) or (newPos.Y > 15)
				local inBase = baseBoundaryCheckFn and baseBoundaryCheckFn(newPos) or true

				if isUpper and inBase then
					local newHoldPos = Vector3.new(newPos.X, FlightHold.holdY, newPos.Z)
					FlightHold.bodyPosition.Position = newHoldPos
					FlightHold.targetIndex = currentIndex
				else
					flightHoldDestroy()
					return
				end
			end
		end
	end)
end

_G.flightHoldCreate = flightHoldCreate

-- Synchronizer-based fresh scan: use Get() for fast bulk refresh of all plot channels
local function refreshAnimalsFromSynchronizer()
	local S = _G.S1
	if not S then return end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return end
	local freshCache = {}
	for _, plot in ipairs(plots:GetChildren()) do
		pcall(function()
			-- Use Get() for fast non-blocking lookup (won't hang on missing channels)
			local channel = Synchronizer:Get(plot.Name)
			if not channel then return end
			-- Use Get() to pull data keys from channel
			local owner = channel:Get("Owner")
			if not owner or not Players:FindFirstChild(owner.Name) then return end
			local ownerName = owner.Name
			if ownerName == player.Name then return end
			local animalList = channel:Get("AnimalList")
			if not animalList then return end
			-- Get podium positions directly from workspace
			local podiums = plot:FindFirstChild("AnimalPodiums")
			for slot, animalData in pairs(animalList) do
				if type(animalData) == "table" then
					local isFusing = animalData.Fusing or animalData.IsFusing or animalData.FusingWith
					if animalData.FuseEndTime then
						local now = workspace:GetServerTimeNow()
						if animalData.FuseEndTime > now then isFusing = true end
					end
					if not isFusing then
						local animalName = animalData.Index
						local animalInfo = AnimalsData[animalName]
						if animalInfo then
							local mutation = animalData.Mutation or "None"
							local genValue = AnimalsShared:GetGeneration(animalName, animalData.Mutation, animalData.Traits, nil)
							local genText = "$" .. NumberUtils:ToString(genValue) .. "/s"
							-- Get XYZ position directly from podium
							local podiumPos = nil
							if podiums then
								local podium = podiums:FindFirstChild(tostring(slot))
								if podium then
									podiumPos = podium:GetPivot().Position
								end
							end
							table.insert(freshCache, {
								name = animalInfo.DisplayName or animalName,
								genText = genText,
								genValue = genValue,
								mutation = mutation,
								owner = ownerName,
								plot = plot.Name,
								slot = tostring(slot),
								uid = plot.Name .. "_" .. tostring(slot),
								isFusing = false,
								position = podiumPos, -- XYZ from podium
							})
						end
					end
				end
			end
		end)
	end
	-- Sort by value descending and replace cache
	table.sort(freshCache, function(a, b) return a.genValue > b.genValue end)
	if #freshCache > 0 then
		S.allAnimalsCache = freshCache
		allAnimalsCache = freshCache
	end
end

-- Get pet position using Synchronizer Wait()/Get() + podium lookup (targeted, single plot)
local function getPetPositionFromChannel(plotName, slotNum)
	-- Wait() yields until channel exists - safe for single targeted lookup
	local channel = Synchronizer:Wait(plotName)
	if not channel then return nil end
	-- Verify slot still exists in channel data
	local animalList = channel:Get("AnimalList")
	if not animalList or not animalList[tonumber(slotNum)] then return nil end
	-- Get XYZ from podium
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local plot = plots:FindFirstChild(plotName)
	if not plot then return nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if not podiums then return nil end
	local podium = podiums:FindFirstChild(tostring(slotNum))
	if not podium then return nil end
	return podium:GetPivot().Position
end

-- Floor detection and TP position helpers (from BKS)
local function getFloorFromHeight(y)
	if y >= 27 then return 3 end
	if y >= 10 then return 2 end
	return 1
end
local function getMargin(floor)
	if floor == 3 then return 2.2 end
	if floor == 2 then return 2.2 end
	return 5
end
local function getTeleportY(floor, rawY)
	if floor == 3 then return 21 end
	if floor == 2 then return 15 end
	return (rawY or 0) + 1.5 -- target Y + 1.5 studs
end

-- Get accurate pet position by averaging all BaseParts in podium slot (from BKS)
local function getAnimalPositionFromPlot(plot, slotId)
	local podiums = plot:FindFirstChild("AnimalPodiums")
	local folder = podiums and podiums:FindFirstChild(slotId)
	if not folder then return nil end
	local total, count = Vector3.zero, 0
	for _, child in ipairs(folder:GetDescendants()) do
		if child:IsA("BasePart") then
			total = total + child.Position
			count = count + 1
		end
	end
	return count > 0 and (total / count) or nil
end

-- Calculate TP position outside the plot's StealHitbox (from BKS)
local function getOutsideHitboxPosition(plot, targetPos, fromPos)
	local hitbox = plot:FindFirstChild("StealHitbox")
	if not hitbox or not hitbox:IsA("BasePart") then
		return targetPos
	end
	local hbPos = hitbox.Position
	local hbSize = hitbox.Size
	local halfX, halfZ = hbSize.X * 0.5, hbSize.Z * 0.5
	local floor = getFloorFromHeight(targetPos.Y)
	local margin = getMargin(floor)
	local dir
	if config.newTeleportSystem then
		local deliveryHitbox = plot:FindFirstChild("DeliveryHitbox")
		if deliveryHitbox and deliveryHitbox:IsA("BasePart") then
			dir = Vector3.new(deliveryHitbox.Position.X - hbPos.X, 0, deliveryHitbox.Position.Z - hbPos.Z)
		else
			dir = fromPos and Vector3.new(fromPos.X - hbPos.X, 0, fromPos.Z - hbPos.Z) or Vector3.new(0, 0, 1)
		end
	else
		dir = fromPos and Vector3.new(fromPos.X - hbPos.X, 0, fromPos.Z - hbPos.Z) or Vector3.new(targetPos.X - hbPos.X, 0, targetPos.Z - hbPos.Z)
	end
	if dir.Magnitude < 0.01 then
		dir = Vector3.new(0, 0, 1)
	end
	local dirUnit = dir.Unit
	local tx = dirUnit.X ~= 0 and ((dirUnit.X > 0 and halfX or -halfX) / dirUnit.X) or math.huge
	local tz = dirUnit.Z ~= 0 and ((dirUnit.Z > 0 and halfZ or -halfZ) / dirUnit.Z) or math.huge
	local tExit = math.min(tx, tz)
	if tExit == math.huge then tExit = 5 end
	local exitPoint = hbPos + (dirUnit * (tExit + margin))
	local finalY = getTeleportY(floor, targetPos.Y)
	return Vector3.new(exitPoint.X, finalY, exitPoint.Z)
end

-- Anti-die during TP sequence
local _tpAntiDieConns = {}
local _tpForceField = nil
local _tpOrigMaxHealth = nil
local function tpAntiDie()
	for _, conn in ipairs(_tpAntiDieConns) do pcall(function() conn:Disconnect() end) end
	_tpAntiDieConns = {}
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	hum.BreakJointsOnDeath = false
	hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
	hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
	_tpOrigMaxHealth = hum.MaxHealth
	hum.MaxHealth = 999999
	hum.Health = 999999
	pcall(function()
		if _tpForceField and _tpForceField.Parent then _tpForceField:Destroy() end
		_tpForceField = Instance.new("ForceField")
		_tpForceField.Visible = false
		_tpForceField.Parent = char
	end)
	table.insert(_tpAntiDieConns, RunService.Heartbeat:Connect(function()
		if not hum or not hum.Parent then return end
		if hum.Health < 1 then hum.Health = 999999 end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp and hrp.Parent and hrp.Position.Y < -50 then
			hrp.CFrame = CFrame.new(0, 50, 0)
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
	end))
	table.insert(_tpAntiDieConns, hum:GetPropertyChangedSignal("Health"):Connect(function()
		if hum.Health < 1 then hum.Health = 999999 end
	end))
	table.insert(_tpAntiDieConns, hum.StateChanged:Connect(function(_, new)
		if new == Enum.HumanoidStateType.Dead then
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			hum.Health = 999999
		end
	end))
end
local function tpStopAntiDie()
	for _, conn in ipairs(_tpAntiDieConns) do pcall(function() conn:Disconnect() end) end
	_tpAntiDieConns = {}
	pcall(function()
		if _tpForceField and _tpForceField.Parent then _tpForceField:Destroy() end
		_tpForceField = nil
	end)
	local char = player.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
			hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			if _tpOrigMaxHealth then
				hum.MaxHealth = _tpOrigMaxHealth
				hum.Health = _tpOrigMaxHealth
				_tpOrigMaxHealth = nil
			end
		end
	end
end

-- Freeze HRP: zero velocity + hold CFrame for N frames (non-persistent, won't fight clone)
local _freezeConn = nil
local _freezeTimeout = nil
local function stopFreezeHRP()
	if _freezeConn then
		pcall(function() _freezeConn:Disconnect() end)
		_freezeConn = nil
	end
	if _freezeTimeout then
		pcall(task.cancel, _freezeTimeout)
		_freezeTimeout = nil
	end
end
local function freezeHRP(hrp)
	stopFreezeHRP()
	if not hrp or not hrp.Parent then return end
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
	local targetCF = hrp.CFrame
	local framesLeft = 60 -- ~1 second
	_freezeConn = RunService.Heartbeat:Connect(function()
		if framesLeft <= 0 or not hrp or not hrp.Parent then
			if _freezeConn then _freezeConn:Disconnect() _freezeConn = nil end
			return
		end
		framesLeft = framesLeft - 1
		hrp.CFrame = targetCF
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
	end)
end

-- Face the plot hitbox so clone works without issues
local function getCFrameFacingHitbox(position, targetPlotRef)
	local hitbox = targetPlotRef and targetPlotRef:FindFirstChild("StealHitbox")
	if hitbox and hitbox:IsA("BasePart") then
		local hbPos = hitbox.Position
		return CFrame.new(position, Vector3.new(hbPos.X, position.Y, hbPos.Z))
	end
	return CFrame.new(position)
end

local function teleportToHighestMPS()
	if State.tpHighestBusy and State.tpHighestBusyTime and (tick() - State.tpHighestBusyTime) > 1.5 then
		State.tpHighestBusy = false
	end
	if State.tpHighestBusy then return false end
	
	-- Don't TP if turret destroyer is actively attacking a target
	if State.AntiSentry and State.AntiSentry.enabled and State.AntiSentry.target and State.AntiSentry.target.Parent then
		return false
	end
	
	-- Don't TP if already inside any base
	local char = player.Character
	if char then
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp and isInsideAnyBase(hrp.Position) then
			return false
		end
	end
	
	State.tpHighestBusy = true
	State.tpHighestBusyTime = tick()

	if SmartManager then SmartManager.onTeleportStart() end

	local S = _G.S1
	if not S then State.tpHighestBusy = false if SmartManager then SmartManager.onTeleportEnd() end return false end

	-- Refresh animal data from Synchronizer channels (fast, reliable)
	pcall(refreshAnimalsFromSynchronizer)
	-- Fallback: also try overhead scan if cache still empty
	local allAnimalsCache = S.allAnimalsCache or {}
	if #allAnimalsCache == 0 then
		if S.scanFromOverheadTemplates then pcall(S.scanFromOverheadTemplates) end
		allAnimalsCache = S.allAnimalsCache or {}
		if #allAnimalsCache == 0 then
			State.tpHighestBusy = false
			if SmartManager then SmartManager.onTeleportEnd() end
			return false
		end
	end

	local char = player.Character
	if not char then State.tpHighestBusy = false if SmartManager then SmartManager.onTeleportEnd() end return false end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then State.tpHighestBusy = false if SmartManager then SmartManager.onTeleportEnd() end return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then State.tpHighestBusy = false if SmartManager then SmartManager.onTeleportEnd() end return false end
	if hum.Health < hum.MaxHealth * 0.5 then
		State.tpHighestBusy = false
		if SmartManager then SmartManager.onTeleportEnd() end
		return false
	end
	local spawnTime = char:GetAttribute("SpawnTime") or 0
	if tick() - spawnTime < 2 then
		State.tpHighestBusy = false
		if SmartManager then SmartManager.onTeleportEnd() end
		return false
	end
	local velocity = hrp.AssemblyLinearVelocity
	if math.abs(velocity.Y) > 50 then
		State.tpHighestBusy = false
		if SmartManager then SmartManager.onTeleportEnd() end
		return false
	end

	local cachedTarget = nil
	local cachedTargetIndex = nil
	if (config.autoStealTarget or config.stealTargetPriority) and State.selectedStealIndex then
		local targets
		if config.stealTargetPriority then
			targets = S.getPriorityStealTargets and S.getPriorityStealTargets() or {}
		else
			targets = S.getTopStealTargets and S.getTopStealTargets() or {}
		end
		cachedTargetIndex = math.min(State.selectedStealIndex, #targets)
		if cachedTargetIndex > 0 and targets[cachedTargetIndex] then
			cachedTarget = targets[cachedTargetIndex].animalData
		end
	end

	local allAnimalsCache = S.allAnimalsCache or {}
	if #allAnimalsCache == 0 then
		if S.scanFromOverheadTemplates then S.scanFromOverheadTemplates() end
		allAnimalsCache = S.allAnimalsCache or {}
		if #allAnimalsCache == 0 then
			State.tpHighestBusy = false
			if SmartManager then SmartManager.onTeleportEnd() end
			return false
		end
	end

	local minTPValue = config.minTPValue or 10000000

	local stealablePets = {}
	for _, petData in ipairs(allAnimalsCache) do
		local ownerInServer = petData.owner and Players:FindFirstChild(petData.owner)
		local isFusing = S.isAnimalFusing and S.isAnimalFusing(petData) or petData.isFusing
		local meetsMinValue = petData.genValue and petData.genValue >= minTPValue
		if petData.owner ~= player.Name and ownerInServer and not isFusing and meetsMinValue then
			table.insert(stealablePets, petData)
		end
	end
	if #stealablePets == 0 then
		State.tpHighestBusy = false
		if SmartManager then SmartManager.onTeleportEnd() end
		return false
	end
	local function matchesPriority(petName, priorityName)
		if not petName or not priorityName then return false end
		local lowerPet = petName:lower()
		local lowerPrio = priorityName:lower()
		return lowerPet == lowerPrio or lowerPet:find(lowerPrio, 1, true) or lowerPrio:find(lowerPet, 1, true)
	end
	local targetIndex = 1
	local bestPet = nil

	if config.stealTargetPriority and cachedTarget and config.priorityPets and #config.priorityPets > 0 then
		for _, priorityName in ipairs(config.priorityPets) do
			if matchesPriority(cachedTarget.name, priorityName) then
				bestPet = cachedTarget
				break
			end
		end
	end

	if not bestPet and config.tpPriorityEnabled and config.priorityPets and #config.priorityPets > 0 then
		for priorityRank, priorityName in ipairs(config.priorityPets) do
			for _, petData in ipairs(stealablePets) do
				if matchesPriority(petData.name, priorityName) then
					bestPet = petData
					break
				end
			end
			if bestPet then break end
		end
		if not bestPet and config.tpPriorityEnabled then
			State.tpHighestBusy = false
			return false
		end
	end

	if not bestPet and cachedTarget then
		local meetsMinValue = cachedTarget.genValue and cachedTarget.genValue >= minTPValue
		if meetsMinValue then
			bestPet = cachedTarget
		end
	end

	if not bestPet then
		bestPet = stealablePets[1]
	end
	if not bestPet then State.tpHighestBusy = false return false end
	-- Get plot object for position calculations
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then State.tpHighestBusy = false if SmartManager then SmartManager.onTeleportEnd() end return false end
	local targetPlot = plots:FindFirstChild(bestPet.plot)
	if not targetPlot then State.tpHighestBusy = false if SmartManager then SmartManager.onTeleportEnd() end return false end
	-- Get accurate pet position by averaging all BaseParts in podium slot
	local petPos = getAnimalPositionFromPlot(targetPlot, bestPet.slot)
	if not petPos then
		-- Fallback: cached position from Synchronizer scan
		petPos = bestPet.position
	end
	if not petPos then
		-- Last resort: channel Wait() + podium GetPivot
		local ok, pos = pcall(getPetPositionFromChannel, bestPet.plot, bestPet.slot)
		if ok and pos then petPos = pos end
	end
	if not petPos then State.tpHighestBusy = false if SmartManager then SmartManager.onTeleportEnd() end return false end
	local petOwnerName = bestPet.owner
	local isSecondFloor = petPos.Y > 5
	local groundY = -6.5
	local flightItemName = config.tpFlightItem == "Carpet" and "Flying Carpet" or config.tpFlightItem == "Sleigh" and "Santa's Sleigh" or "Witch's Broom"
	if config.bodySwapEnabled and hasBodySwapPotion() then
		if tick() - lastBodySwapTime >= State.BODY_SWAP_COOLDOWN then
			local targetPlayer = findPlayerNearPet(petPos, petOwnerName)
			if targetPlayer then
				local swapSuccess = bodySwapToPlayer(targetPlayer)
				if swapSuccess then
					lastBodySwapTime = tick()
					State.tpHighestBusy = false
					return true
				end
			end
		end
	end
	local equippedPotion = char:FindFirstChild("Body Swap Potion")
	if equippedPotion then
		equippedPotion.Parent = player.Backpack
	end
	local flightItem = player.Backpack:FindFirstChild(flightItemName) or char:FindFirstChild(flightItemName)
	if flightItem and flightItem:IsA("Tool") then
		flightItem.Parent = char
	end

	-- Calculate TP position outside the plot's StealHitbox (not directly on pet)
	local TP_TARGET = getOutsideHitboxPosition(targetPlot, petPos, hrp.Position)

	local function verifyPosition(expectedPos, tolerance)
		if not hrp or not hrp.Parent then return false end
		local dist = (hrp.Position - expectedPos).Magnitude
		return dist < (tolerance or 50)
	end

	-- Face toward pet from current position
	local CAMERA_DOWN_OFFSET = Vector3.new(0, -0.35, 0)
	local FACE_DELAY = 0.15

	local function facePet()
		local c = player.Character
		if not c then return end
		local h = c:FindFirstChild("HumanoidRootPart")
		if not h then return end
		local camera = Workspace.CurrentCamera
		-- Face the plot hitbox, not the pet
		local hitbox = targetPlot and targetPlot:FindFirstChild("StealHitbox")
		local faceTarget = (hitbox and hitbox:IsA("BasePart")) and hitbox.Position or petPos
		local dir = (faceTarget - h.Position)
		if dir.Magnitude < 0.1 then dir = Vector3.new(0, 0, -1) end
		dir = Vector3.new(dir.X, 0, dir.Z).Unit
		h.CFrame = CFrame.new(h.Position, h.Position + dir)
		local camPos = camera.CFrame.Position
		local lookDir = (dir + CAMERA_DOWN_OFFSET).Unit
		camera.CFrame = CFrame.new(camPos, camPos + lookDir)
	end

	-- ============================================================
	-- TP EXECUTION: jump + velocity launch + CFrame to target
	-- ============================================================
	local petFloor = getFloorFromHeight(petPos.Y)
	tpAntiDie()
	task.wait(0.05)

	local humState = hum:GetState()
	if humState ~= Enum.HumanoidStateType.Jumping and humState ~= Enum.HumanoidStateType.Freefall then
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
		task.wait(0.05)
	end
	hrp.Velocity = Vector3.new(hrp.Velocity.X, 700, hrp.Velocity.Z)
	task.wait(0.1)

	-- CFrame to target with retry (server can rubber-band after first set)
	local atTarget = false
	for _tpAttempt = 1, 3 do
		hrp.CFrame = getCFrameFacingHitbox(TP_TARGET, targetPlot)
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
		-- Active position hold during settle (5 frames)
		local holdCF = getCFrameFacingHitbox(TP_TARGET, targetPlot)
		for _f = 1, 5 do
			task.wait(0.016)
			if hrp and hrp.Parent then
				hrp.CFrame = holdCF
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end
		end
		-- Check if we stuck
		if hrp and hrp.Parent then
			local distToTarget = (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(TP_TARGET.X, 0, TP_TARGET.Z)).Magnitude
			if distToTarget < 15 then
				atTarget = true
				break
			end
		end
	end
	if not atTarget then
		stopFreezeHRP()
		tpStopAntiDie()
		State.tpHighestBusy = false
		if SmartManager then SmartManager.onTeleportEnd() end
		return false
	end

	-- Force humanoid to grounded state IMMEDIATELY after TP
	-- Velocity launch leaves humanoid in Freefall; EquipTool silently fails during Freefall
	hrp.CFrame = getCFrameFacingHitbox(TP_TARGET, targetPlot)
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
	pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landed) end)
	task.wait(0.03)
	pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
	task.wait(0.07)

	local tpSuccess = true
	if tpSuccess and char and char.Parent then
		local RAYCAST_SPAM_DURATION = 3
		local RAYCAST_CHECK_INTERVAL = 0.01
		local LOWER_FLOOR_THRESHOLD = 10
		local MID_FLOOR_THRESHOLD = 26
		local LOWER_FLOOR_Y = 4.5
		local MID_FLOOR_Y = 15
		local UPPER_FLOOR_Y = 21
		local UPPER_FLOOR_HOLD_Y = 23
		local Y_OFFSET = 0
		local flightHoldEnabled = false
		local currentBP = nil
		local flightHoldUpdateConn = nil
		local currentHoldTargetIndex = nil
		local flightHoldCharacter = nil
		local lastCheckedIndex = nil
		local currentHoldFloorY = nil

		local function getStealTargetPositionForHold(targetIndex)
			local S = _G.S1
			if not S then return nil end
			if S.getTopStealTargets then
				local targets = S.getTopStealTargets()
				if targets and #targets > 0 then
					local index = targetIndex or 1
					if index >= 1 and index <= #targets then
						local target = targets[index]
						if target and target.animalData then
							local petData = target.animalData
							local plots = Workspace:FindFirstChild("Plots")
							if plots then
								local plot = plots:FindFirstChild(petData.plot)
								if plot then
									local pos = getAnimalPositionFromPlot(plot, petData.slot)
									if pos then return pos end
								end
							end
							if petData.position then return petData.position end
							local ok, pos = pcall(getPetPositionFromChannel, petData.plot, petData.slot)
							if ok and pos then return pos end
						end
					end
				end
			end
			return nil
		end

		local function getFloorLevel(y)
			if y >= MID_FLOOR_THRESHOLD then return 3 end
			if y >= LOWER_FLOOR_THRESHOLD then return 2 end
			return 1
		end
		local function getHoldYForFloor(floorLevel)
			if floorLevel == 3 then return UPPER_FLOOR_HOLD_Y end
			if floorLevel == 2 then return MID_FLOOR_Y end
			return LOWER_FLOOR_Y + 2
		end

		local function destroyFlightHold()
			flightHoldEnabled = false
			currentHoldTargetIndex = nil
			flightHoldCharacter = nil
			lastCheckedIndex = nil
			currentHoldFloorY = nil
			if flightHoldUpdateConn then
				pcall(function() flightHoldUpdateConn:Disconnect() end)
				flightHoldUpdateConn = nil
			end
			if currentBP and currentBP.Parent then
				pcall(function() currentBP:Destroy() end)
				currentBP = nil
			end
			local ch = player.Character
			if ch and ch.PrimaryPart then
				local bp = ch.PrimaryPart:FindFirstChild("FlightHold")
				if bp then pcall(function() bp:Destroy() end) end
			end
			if _G.hideFlightHoldStop then
				_G.hideFlightHoldStop()
			end
		end
		_G.destroyFlightHold = destroyFlightHold

		local function createFlightHold(targetPosition)
			local ch = player.Character
			if not ch or not ch.PrimaryPart then return end
			if not isInsideBaseBoundaryXZ(ch.PrimaryPart.Position) then return end
			destroyFlightHold()
			local floorLevel = getFloorLevel(targetPosition.Y)
			local holdY = getHoldYForFloor(floorLevel)
			local holdPosition = Vector3.new(targetPosition.X, holdY, targetPosition.Z)
			currentBP = Instance.new("BodyPosition")
			currentBP.Name = "FlightHold"
			currentBP.P = 10000
			currentBP.D = 500
			currentBP.MaxForce = Vector3.new(6000, 40000, 6000)
			currentBP.Position = holdPosition
			currentBP.Parent = ch.PrimaryPart
			flightHoldEnabled = true
			flightHoldCharacter = ch
			currentHoldTargetIndex = State.selectedStealIndex or 1
			lastCheckedIndex = currentHoldTargetIndex
			currentHoldFloorY = holdY
			if _G.showFlightHoldStop then
				_G.showFlightHoldStop(function() destroyFlightHold() end)
			end
			flightHoldUpdateConn = RunService.Heartbeat:Connect(function()
				if not flightHoldEnabled then
					if flightHoldUpdateConn then pcall(function() flightHoldUpdateConn:Disconnect() end) flightHoldUpdateConn = nil end
					return
				end
				if not currentBP or not currentBP.Parent then destroyFlightHold() return end
				if player:GetAttribute("Stealing") == true then destroyFlightHold() return end
				local currentChar = player.Character
				if not currentChar or currentChar ~= flightHoldCharacter then destroyFlightHold() return end
				local hrp2 = currentChar:FindFirstChild("HumanoidRootPart")
				if not hrp2 or not isInsideBaseBoundaryXZ(hrp2.Position) then destroyFlightHold() return end
				local currentSelectedIndex = State.selectedStealIndex or 1
				if currentSelectedIndex ~= lastCheckedIndex then
					lastCheckedIndex = currentSelectedIndex
					local newPetPos = getStealTargetPositionForHold(currentSelectedIndex)
					if newPetPos then
						local inBase = isInsideBaseBoundaryXZ(newPetPos)
						if inBase then
							local newFloorLevel = getFloorLevel(newPetPos.Y)
							local newHoldY = getHoldYForFloor(newFloorLevel)
							currentBP.Position = Vector3.new(newPetPos.X, newHoldY, newPetPos.Z)
							currentHoldTargetIndex = currentSelectedIndex
							currentHoldFloorY = newHoldY
						else
							destroyFlightHold()
							return
						end
					end
				end
			end)
		end

		local function buildRaycastFilter()
			local filterList = {}
			local ch = player.Character
			if ch then table.insert(filterList, ch) end
			for _, otherPlayer in ipairs(Players:GetPlayers()) do
				if otherPlayer.Character then table.insert(filterList, otherPlayer.Character) end
			end
			local debris = Workspace:FindFirstChild("Debris")
			if debris then table.insert(filterList, debris) end
			local animals = Workspace:FindFirstChild("Animals")
			if animals then table.insert(filterList, animals) end
			local plots = Workspace:FindFirstChild("Plots")
			if plots then
				for _, plot in ipairs(plots:GetChildren()) do
					if plot:IsA("Model") then
						for _, child in ipairs(plot:GetChildren()) do
							if child:IsA("Model") and not child.Name:match("^[A-Za-z]+Panel$") and
							   child.Name ~= "CashPad" and child.Name ~= "FriendPanel" and
							   child.Name ~= "AnimalPodiums" then
								table.insert(filterList, child)
							end
						end
					end
				end
			end
			return filterList
		end
		local function hasLineOfSight(fromPos, toPos)
			local direction = toPos - fromPos
			local distance = direction.Magnitude
			if distance < 1 then return true end
			local rayParams = RaycastParams.new()
			rayParams.FilterType = Enum.RaycastFilterType.Exclude
			rayParams.FilterDescendantsInstances = buildRaycastFilter()
			local result = Workspace:Raycast(fromPos, direction.Unit * distance, rayParams)
			if not result then return true end
			return (result.Position - toPos).Magnitude < 3
		end
		local function getTeleportY(petY)
			if petY < LOWER_FLOOR_THRESHOLD then
				return (petY + 1.5) - Y_OFFSET
			elseif petY < MID_FLOOR_THRESHOLD then
				return MID_FLOOR_Y - Y_OFFSET
			else
				return UPPER_FLOOR_Y - Y_OFFSET
			end
		end
		local function isUpperFloor(petY)
			return petY >= MID_FLOOR_THRESHOLD
		end
		local function destroyAllClones()
			for _, object in pairs(Workspace:GetDescendants()) do
				if object.Name:match("_Clone") then
					pcall(function() object:Destroy() end)
				end
			end
		end
		local function startCloneDestroyer(duration)
			task.spawn(function()
				local endTime = tick() + duration
				while tick() < endTime do
					destroyAllClones()
					task.wait(0.1)
				end
			end)
		end

		-- Pre-clone cleanup
		destroyAllClones()

		-- Active position hold during settle (12 frames ≈ 0.2s)
		local holdCF2 = getCFrameFacingHitbox(TP_TARGET, targetPlot)
		for _f = 1, 12 do
			task.wait(0.016)
			if hrp and hrp.Parent then
				hrp.CFrame = holdCF2
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end
		end

		-- Verify still at target
		local stillAtTarget = false
		if hrp and hrp.Parent then
			local distToTarget = (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(TP_TARGET.X, 0, TP_TARGET.Z)).Magnitude
			stillAtTarget = distToTarget < 15
		end
		if not stillAtTarget then
			stopFreezeHRP()
			tpStopAntiDie()
			State.tpHighestBusy = false
			if SmartManager then SmartManager.onTeleportEnd() end
			return false
		end

		-- Final re-position with hold (6 frames ≈ 0.1s)
		for _f = 1, 6 do
			task.wait(0.016)
			if hrp and hrp.Parent then
				hrp.CFrame = holdCF2
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end
		end

		-- ============================================================
		-- QUANTUM CLONER
		-- Key fix: NO freezeHRP before clone. Freeze locked humanoid
		-- in Freefall state which made EquipTool silently fail on floor 1.
		-- ============================================================
		local cloneSuccess = false
		if config.tpHighestCloneIntoBase then
			stopFreezeHRP()

			-- Re-confirm humanoid is in Running state
			local curChar = player.Character
			local curHum = curChar and curChar:FindFirstChildOfClass("Humanoid")
			if curHum then
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
				pcall(function() curHum:ChangeState(Enum.HumanoidStateType.Landed) end)
				task.wait(0.03)
				pcall(function() curHum:ChangeState(Enum.HumanoidStateType.Running) end)
				task.wait(0.07)
			end

			do
				local c = player.Character
				local h = c and c:FindFirstChildOfClass("Humanoid")
				if c and h then
					-- Step 1: Move ALL tools from character to Backpack
					local toolsToMove = {}
					for _, child in ipairs(c:GetChildren()) do
						if child:IsA("Tool") then table.insert(toolsToMove, child) end
					end
					for _, tool in ipairs(toolsToMove) do
						tool.Parent = player.Backpack
					end
					if #toolsToMove > 0 then task.wait(0.1) end

					-- Step 2: Find cloner in Backpack
					local cloner = player.Backpack:FindFirstChild("Quantum Cloner")
					if cloner then
						-- Step 3: Equip cloner
						h:EquipTool(cloner)
						task.wait(0.15)
						if not c:FindFirstChild("Quantum Cloner") then
							cloner = player.Backpack:FindFirstChild("Quantum Cloner")
							if cloner then cloner.Parent = c; task.wait(0.15) end
						end

						local clonerInChar = c:FindFirstChild("Quantum Cloner")
						if clonerInChar then
							-- Step 4: Fire UseItem through game's own script (no direct remotes)
							-- firesignal triggers QuantumClonerScript Activated handler
							-- firesignal triggers the game handler which processes the item use
							pcall(function()
								if firesignal then firesignal(clonerInChar.Activated) end
							end)
							pcall(function() clonerInChar:Activate() end)

							-- Step 5: Wait then fire OnTeleport through game's GUI button
							local cloneHoldCF = hrp and hrp.Parent and hrp.CFrame
							for _f = 1, 30 do
								task.wait(0.016)
								if hrp and hrp.Parent and cloneHoldCF then
									hrp.CFrame = cloneHoldCF
									hrp.AssemblyLinearVelocity = Vector3.zero
									hrp.AssemblyAngularVelocity = Vector3.zero
								end
							end
							pcall(function()
								local tpBtn = player.PlayerGui:FindFirstChild("ToolsFrames")
								tpBtn = tpBtn and tpBtn:FindFirstChild("QuantumCloner")
								tpBtn = tpBtn and tpBtn:FindFirstChild("TeleportToClone")
								if tpBtn then
									if firesignal then firesignal(tpBtn.MouseButton1Up) end
									if fireclick then fireclick(tpBtn) end
								end
							end)
							for _f = 1, 15 do
								task.wait(0.016)
								if hrp and hrp.Parent and cloneHoldCF then
									hrp.CFrame = cloneHoldCF
									hrp.AssemblyLinearVelocity = Vector3.zero
									hrp.AssemblyAngularVelocity = Vector3.zero
								end
							end

							-- Unequip cloner
							local clonerTool = c:FindFirstChild("Quantum Cloner")
							if clonerTool then clonerTool.Parent = player.Backpack end

							-- Check if we made it inside
							local hrpCheck = c:FindFirstChild("HumanoidRootPart")
							if hrpCheck and isInsideBaseBoundaryXZ(hrpCheck.Position) then
								cloneSuccess = true
							end

							if config.carpetFlyToPet and cloneSuccess then
								local ftName = config.tpFlightItem == "Carpet" and "Flying Carpet" or config.tpFlightItem == "Sleigh" and "Santa's Sleigh" or "Witch's Broom"
								local ft = player.Backpack:FindFirstChild(ftName)
								if ft then ft.Parent = c end
							end
						end
					end
				end
			end
		end

		-- Start clone destroyer AFTER clone fires
		startCloneDestroyer(1)

		-- ============================================================
		-- TP TO PET
		-- ============================================================
		do
			if config.tpHighestCloneIntoBase then task.wait(0.15) end
			local c = player.Character
			if c then
				local h = c:FindFirstChild("HumanoidRootPart")
				if h then
					local petPosition = petPos
					if petPosition then
						local teleportY = getTeleportY(petPosition.Y)
						local teleportPosition = Vector3.new(petPosition.X, teleportY, petPosition.Z)
						local isUpper = isUpperFloor(petPosition.Y)
						local ftName = config.tpFlightItem == "Carpet" and "Flying Carpet" or config.tpFlightItem == "Sleigh" and "Santa's Sleigh" or "Witch's Broom"
						local flightTool = player.Backpack:FindFirstChild(ftName) or c:FindFirstChild(ftName)
						if flightTool and flightTool:IsA("Tool") then flightTool.Parent = c end
						-- CFrame with retry (server can override after clone)
						for _attempt = 1, 3 do
							h.CFrame = getCFrameFacingHitbox(teleportPosition, targetPlot)
							h.AssemblyLinearVelocity = Vector3.zero
							h.AssemblyAngularVelocity = Vector3.zero
							task.wait(0.05)
							if h.Parent and (h.Position - teleportPosition).Magnitude < 10 then break end
						end
						-- Freeze ONLY after clone is done (was before clone, breaking floor 1)
						if petFloor == 1 then
							freezeHRP(h)
						end
						task.wait(0.02)
						if isUpper then
							if isInsideBaseBoundaryXZ(h.Position) then
								createFlightHold(petPosition)
							end
						end
					end
				end
			end
		end

		-- Release antidie
		tpStopAntiDie()
	else
		tpStopAntiDie()
	end
	State.tpHighestBusy = false
	if SmartManager then SmartManager.onTeleportEnd() end
	return tpSuccess
end
State.tpHighest = teleportToHighestMPS
State.tpToPetBusy = false
local function teleportToPet()
	if State.tpToPetBusy then return false end
	State.tpToPetBusy = true
	local char = player.Character
	if not char then State.tpToPetBusy = false return false end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then State.tpToPetBusy = false return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then State.tpToPetBusy = false return false end

	if not isInsideAnyBase(hrp.Position) then
		State.tpToPetBusy = false
		return false
	end

	local S = _G.S1
	if not S then State.tpToPetBusy = false return false end
	local allAnimalsCache = S.allAnimalsCache or {}
	if #allAnimalsCache == 0 then
		if S.scanFromOverheadTemplates then pcall(S.scanFromOverheadTemplates) end
		allAnimalsCache = S.allAnimalsCache or {}
		if #allAnimalsCache == 0 then State.tpToPetBusy = false return false end
	end

	local bestPet = nil
	if (config.autoStealTarget or config.stealTargetPriority) and State.selectedStealIndex then
		local S = _G.S1
		if S then
			local targets
			if config.stealTargetPriority and S.getPriorityStealTargets then
				targets = S.getPriorityStealTargets()
			elseif S.getTopStealTargets then
				targets = S.getTopStealTargets()
			end
			if targets and #targets > 0 then
				local targetIndex = math.min(State.selectedStealIndex, #targets)
				if targetIndex > 0 and targets[targetIndex] then
					bestPet = targets[targetIndex].animalData
				end
			end
		end
	end

	if not bestPet then
		for _, petData in ipairs(allAnimalsCache) do
			local ownerInServer = petData.owner and Players:FindFirstChild(petData.owner)
			if petData.owner ~= player.Name and ownerInServer then
				bestPet = petData
				break
			end
		end
	end

	if not bestPet then State.tpToPetBusy = false return false end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then State.tpToPetBusy = false return false end
	local plot = plots:FindFirstChild(bestPet.plot)
	if not plot then State.tpToPetBusy = false return false end
	-- Get accurate pet position by averaging all BaseParts
	local petPos = getAnimalPositionFromPlot(plot, bestPet.slot)
	if not petPos then
		-- Fallback: podium GetPivot
		local podiums = plot:FindFirstChild("AnimalPodiums")
		if podiums then
			local podium = podiums:FindFirstChild(bestPet.slot)
			if podium then petPos = podium:GetPivot().Position end
		end
	end
	if not petPos then State.tpToPetBusy = false return false end

	local LOWER_FLOOR_THRESHOLD = 10
	local MID_FLOOR_THRESHOLD = 26
	local LOWER_FLOOR_Y = 1.5 -- brainrot Y (3) + 1.5 studs
	local MID_FLOOR_Y = 17
	local UPPER_FLOOR_Y = 17
	local UPPER_FLOOR_HOLD_Y = 23

	local function getTeleportY(petY)
		if petY < LOWER_FLOOR_THRESHOLD then
			return petY + 1.5 -- target Y + 1.5 studs
		elseif petY < MID_FLOOR_THRESHOLD then
			return MID_FLOOR_Y
		else
			return UPPER_FLOOR_Y
		end
	end

	local function isUpperFloor(petY)
		return petY >= MID_FLOOR_THRESHOLD
	end

	local flightItemName = config.tpFlightItem == "Carpet" and "Flying Carpet" or config.tpFlightItem == "Sleigh" and "Santa's Sleigh" or "Witch's Broom"
	local flightItem = player.Backpack:FindFirstChild(flightItemName) or char:FindFirstChild(flightItemName)
	if flightItem and flightItem:IsA("Tool") then
		flightItem.Parent = char
		task.wait(0.05)
	end

	local teleportY = getTeleportY(petPos.Y)
	local teleportPosition = Vector3.new(petPos.X, teleportY, petPos.Z)
	local isUpper = isUpperFloor(petPos.Y)

	for _attempt = 1, 3 do
		hrp.CFrame = getCFrameFacingHitbox(teleportPosition, plot)
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
		task.wait(0.05)
		if hrp.Parent and (hrp.Position - teleportPosition).Magnitude < 10 then break end
	end

	if isUpper then
		if not isInsideBaseBoundaryXZ(hrp.Position) then
			State.tpToPetBusy = false
			return true
		end

		local currentBP = nil
		local function createTpPetHold(targetPosition)
			local ch = player.Character
			if not ch or not ch.PrimaryPart then return end

			if not isInsideBaseBoundaryXZ(ch.PrimaryPart.Position) then return end

			local existing = ch.PrimaryPart:FindFirstChild("FlightHold")
			if existing then existing:Destroy() end

			currentBP = Instance.new("BodyPosition")
			currentBP.Name = "FlightHold"
			currentBP.P = 10000
			currentBP.D = 500
			currentBP.MaxForce = Vector3.new(6000, 40000, 6000)
			currentBP.Position = targetPosition
			currentBP.Parent = ch.PrimaryPart

			if _G.showFlightHoldStop then
				_G.showFlightHoldStop(function()
					if currentBP and currentBP.Parent then currentBP:Destroy() end
					if _G.hideFlightHoldStop then _G.hideFlightHoldStop() end
				end)
			end

			task.spawn(function()
				while currentBP and currentBP.Parent do
					task.wait(0.1)
					if player:GetAttribute("Stealing") == true then
						if currentBP and currentBP.Parent then currentBP:Destroy() end
						if _G.hideFlightHoldStop then _G.hideFlightHoldStop() end
						break
					end
				end
				if _G.hideFlightHoldStop then _G.hideFlightHoldStop() end
			end)
		end

		local holdPosition = Vector3.new(petPos.X, UPPER_FLOOR_HOLD_Y, petPos.Z)
		createTpPetHold(holdPosition)
	end

	State.tpToPetBusy = false
	return true
end
State.teleportToHighestMPS = teleportToHighestMPS
State.teleportToPet = teleportToPet
State.stopBodySwap = stopBodySwap
end
do
local AntiRagdoll = {
	running = false,
	connections = {},
	cachedCharData = {}
}

local WHITELISTED_BODY_MOVERS = {
	["FlightHold"] = true,
	["FlightVelocity"] = true,
}

local function arDisconnectAll()
	for _, conn in ipairs(AntiRagdoll.connections) do
		if typeof(conn) == "RBXScriptConnection" then
			pcall(function() conn:Disconnect() end)
		end
	end
	AntiRagdoll.connections = {}
end

local function arCacheCharacterData()
	local char = player.Character
	if not char then return false end

	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")

	if not hum or not root then return false end

	AntiRagdoll.cachedCharData = {
		character = char,
		humanoid = hum,
		root = root,
	}

	return true
end

local function arIsMagicCarpetEquipped()
	local char = player.Character
	if not char then return false end

	for _, child in pairs(char:GetChildren()) do
		if child:IsA("Tool") and (child.Name == "Flying Carpet" or child.Name == "Witch's Broom" or child.Name == "Santa's Sleigh") then
			return true
		end
	end
	return false
end


State.FlightHold = FlightHold
State.arCacheCharacterData = arCacheCharacterData
State.arIsMagicCarpetEquipped = arIsMagicCarpetEquipped
State.getCFrameFacingHitbox = getCFrameFacingHitbox
State.getTeleportY = getTeleportY
State.hasStealKeyword = hasStealKeyword
State.AntiRagdoll = AntiRagdoll
State.WHITELISTED_BODY_MOVERS = WHITELISTED_BODY_MOVERS
State.arDisconnectAll = arDisconnectAll
end -- do/end scope block

do -- scope block to reduce local register count
local FlightHold = State.FlightHold
local arCacheCharacterData = State.arCacheCharacterData
local arIsMagicCarpetEquipped = State.arIsMagicCarpetEquipped
local hasStealKeyword = State.hasStealKeyword
local AntiRagdoll = State.AntiRagdoll
local WHITELISTED_BODY_MOVERS = State.WHITELISTED_BODY_MOVERS
local arDisconnectAll = State.arDisconnectAll

local function arIsRagdolled()
	if not AntiRagdoll.cachedCharData.humanoid then return false end

	local hum = AntiRagdoll.cachedCharData.humanoid
	local state = hum:GetState()

	local ragdollStates = {
		[Enum.HumanoidStateType.Physics] = true,
		[Enum.HumanoidStateType.Ragdoll] = true,
		[Enum.HumanoidStateType.FallingDown] = true,
		[Enum.HumanoidStateType.PlatformStanding] = true,
	}

	if ragdollStates[state] then
		return true
	end

	local endTime = player:GetAttribute("RagdollEndTime")
	if endTime then
		local now = Workspace:GetServerTimeNow()
		if (endTime - now) > 0 then
			return true
		end
	end

	if hum.PlatformStand then
		return true
	end

	return false
end

local function arRemoveRagdollConstraints()
	if not AntiRagdoll.cachedCharData.character then return end

	for _, descendant in ipairs(AntiRagdoll.cachedCharData.character:GetDescendants()) do
		local className = descendant.ClassName

		if className == "BallSocketConstraint" or
		   className == "NoCollisionConstraint" or
		   className == "HingeConstraint" then
			pcall(function() descendant:Destroy() end)
		end

		if className == "Attachment" then
			if descendant.Name == "A" or descendant.Name == "B" or (descendant.Name and descendant.Name:find("Ragdoll")) then
				pcall(function() descendant:Destroy() end)
			end
		end

		if className == "BodyVelocity" or
		   className == "BodyPosition" or
		   className == "BodyGyro" or
		   className == "BodyForce" or
		   className == "BodyThrust" or
		   className == "BodyAngularVelocity" or
		   className == "LinearVelocity" or
		   className == "AlignPosition" or
		   className == "AlignOrientation" or
		   className == "VectorForce" then
			if not WHITELISTED_BODY_MOVERS[descendant.Name] then
				pcall(function() descendant:Destroy() end)
			end
		end
	end

	for _, motor in ipairs(AntiRagdoll.cachedCharData.character:GetDescendants()) do
		if motor.ClassName == "Motor6D" then
			pcall(function() motor.Enabled = true end)
		end
	end
end

local function arForceExitRagdoll()
	if not AntiRagdoll.cachedCharData.humanoid or not AntiRagdoll.cachedCharData.root then return end

	local hum = AntiRagdoll.cachedCharData.humanoid
	local root = AntiRagdoll.cachedCharData.root

	pcall(function()
		local now = Workspace:GetServerTimeNow()
		player:SetAttribute("RagdollEndTime", now)
	end)

	pcall(function()
		hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
	end)

	pcall(function()
		hum.PlatformStand = false
		hum.Sit = false
	end)

	if hum.Health > 0 then
		hum:ChangeState(Enum.HumanoidStateType.GettingUp)
		task.delay(0.05, function()
			if AntiRagdoll.cachedCharData.humanoid then
				AntiRagdoll.cachedCharData.humanoid:ChangeState(Enum.HumanoidStateType.Running)
			end
		end)
	end

	pcall(function()
		root.Anchored = false
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end)
end

local function arSetupCameraBinding()
	if not AntiRagdoll.cachedCharData.humanoid then return end

	local conn = RunService.RenderStepped:Connect(function()
		if not AntiRagdoll.running then return end

		local cam = Workspace.CurrentCamera
		if cam and AntiRagdoll.cachedCharData.humanoid and cam.CameraSubject ~= AntiRagdoll.cachedCharData.humanoid then
			cam.CameraSubject = AntiRagdoll.cachedCharData.humanoid
		end
	end)

	table.insert(AntiRagdoll.connections, conn)
end

local function arSetupDescendantHook()
	if not AntiRagdoll.cachedCharData.character then return end

	local conn = AntiRagdoll.cachedCharData.character.DescendantAdded:Connect(function(obj)
		if not AntiRagdoll.running then return end

		local carpetEquipped = arIsMagicCarpetEquipped()
		local currentlyRagdolled = arIsRagdolled()

		if carpetEquipped and not currentlyRagdolled then
			return
		end

		local className = obj.ClassName

		if className == "BallSocketConstraint" or
		   className == "NoCollisionConstraint" or
		   className == "HingeConstraint" then
			task.defer(function()
				pcall(function()
					if obj and obj.Parent then
						obj:Destroy()
					end
				end)
			end)
		end

		if className == "Attachment" then
			if obj.Name == "A" or obj.Name == "B" or (obj.Name and obj.Name:find("Ragdoll")) then
				task.defer(function()
					pcall(function()
						if obj and obj.Parent then
							obj:Destroy()
						end
					end)
				end)
			end
		end

		if className == "BodyVelocity" or
		   className == "BodyPosition" or
		   className == "BodyGyro" or
		   className == "BodyForce" or
		   className == "LinearVelocity" or
		   className == "AlignPosition" or
		   className == "VectorForce" then
			if not WHITELISTED_BODY_MOVERS[obj.Name] then
				task.defer(function()
					pcall(function()
						if obj and obj.Parent then
							obj:Destroy()
						end
					end)
				end)
			end
		end
	end)

	table.insert(AntiRagdoll.connections, conn)
end

local function arAntiRagdollLoop()
	while AntiRagdoll.running and AntiRagdoll.cachedCharData.humanoid do
		task.wait()

		local carpetEquipped = arIsMagicCarpetEquipped()
		local currentlyRagdolled = arIsRagdolled()

		if carpetEquipped and not currentlyRagdolled then
			continue
		end

		if currentlyRagdolled then
			arRemoveRagdollConstraints()
			arForceExitRagdoll()
		end
	end
end

local function arOnCharacterAdded(char)
	task.wait(0.5)

	if not AntiRagdoll.running then return end

	if arCacheCharacterData() then
		arSetupCameraBinding()
		arSetupDescendantHook()

		if AntiRagdoll.cachedCharData.humanoid then
			local platformConn = AntiRagdoll.cachedCharData.humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function()
				if not AntiRagdoll.running then return end

				if AntiRagdoll.cachedCharData.humanoid.PlatformStand then
					task.defer(function()
						pcall(function()
							AntiRagdoll.cachedCharData.humanoid.PlatformStand = false
						end)
					end)
				end
			end)
			table.insert(AntiRagdoll.connections, platformConn)

			local stateConn = AntiRagdoll.cachedCharData.humanoid.StateChanged:Connect(function(oldState, newState)
				if not AntiRagdoll.running then return end

				local isRagdollState = newState == Enum.HumanoidStateType.Ragdoll or
				                       newState == Enum.HumanoidStateType.FallingDown or
				                       newState == Enum.HumanoidStateType.Physics or
				                       newState == Enum.HumanoidStateType.PlatformStanding

				if isRagdollState then
					arRemoveRagdollConstraints()
					arForceExitRagdoll()
				end
			end)
			table.insert(AntiRagdoll.connections, stateConn)
		end

		task.spawn(arAntiRagdollLoop)
	end
end

function State.startAntiRagdoll()
	if AntiRagdoll.running then return end

	if not arCacheCharacterData() then
		player.CharacterAdded:Wait()
		task.wait(0.5)
		arCacheCharacterData()
	end

	AntiRagdoll.running = true

	local charConn = player.CharacterAdded:Connect(arOnCharacterAdded)
	table.insert(AntiRagdoll.connections, charConn)

	arSetupCameraBinding()
	arSetupDescendantHook()

	if AntiRagdoll.cachedCharData.humanoid then
		local platformConn = AntiRagdoll.cachedCharData.humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function()
			if not AntiRagdoll.running then return end

			if AntiRagdoll.cachedCharData.humanoid.PlatformStand then
				task.defer(function()
					pcall(function()
						AntiRagdoll.cachedCharData.humanoid.PlatformStand = false
					end)
				end)
			end
		end)
		table.insert(AntiRagdoll.connections, platformConn)

		local stateConn = AntiRagdoll.cachedCharData.humanoid.StateChanged:Connect(function(oldState, newState)
			if not AntiRagdoll.running then return end

			local isRagdollState = newState == Enum.HumanoidStateType.Ragdoll or
			                       newState == Enum.HumanoidStateType.FallingDown or
			                       newState == Enum.HumanoidStateType.Physics or
			                       newState == Enum.HumanoidStateType.PlatformStanding

			if isRagdollState then
				arRemoveRagdollConstraints()
				arForceExitRagdoll()
			end
		end)
		table.insert(AntiRagdoll.connections, stateConn)
	end

	task.spawn(arAntiRagdollLoop)
end

function State.stopAntiRagdoll()
	AntiRagdoll.running = false
	arDisconnectAll()
	AntiRagdoll.cachedCharData = {}
end
local ServerFullClear = { enabled = false, connection = nil }
local function startServerFullClear()
	if ServerFullClear.enabled then return end
	ServerFullClear.enabled = true

	ServerFullClear.connection = _G.Svc.GuiService.ErrorMessageChanged:Connect(function()
		if _G.Svc.GuiService:GetErrorMessage() ~= "" then
			pcall(function()
				_G.Svc.GuiService:ClearError()
			end)

			pcall(function()
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
			end)
		end
	end)
end
local function stopServerFullClear()
	ServerFullClear.enabled = false
	if ServerFullClear.connection then
		pcall(function() ServerFullClear.connection:Disconnect() end)
		ServerFullClear.connection = nil
	end
end
local FOV_MANAGER = {
	activeCount = 0,
	conn = nil,
	forcedFOV = 70,
}
function FOV_MANAGER:Start()
	if self.conn then return end
	self.conn = RunService.RenderStepped:Connect(function()
		local cam = workspace.CurrentCamera
		if cam and cam.FieldOfView ~= self.forcedFOV then
			cam.FieldOfView = self.forcedFOV
		end
	end)
end
function FOV_MANAGER:Stop()
	if self.conn then
		self.conn:Disconnect()
		self.conn = nil
	end
end
function FOV_MANAGER:Push()
	self.activeCount = self.activeCount + 1
	self:Start()
end
function FOV_MANAGER:Pop()
	if self.activeCount > 0 then
		self.activeCount = self.activeCount - 1
	end
	if self.activeCount == 0 then
		self:Stop()
	end
end
local originalMoveFunction = nil
local controlsProtected = false
local BAD_LIGHTING_NAMES = {
	Blue = true,
	DiscoEffect = true,
	BeeBlur = true,
	ColorCorrection = true,
	PointLight = true,
	SpotLight = true,
	SurfaceLight = true,
	ColorCorrectionEffect = true,
	BloomEffect = true,
}
local function antiBeeDiscoNuke(obj)
	if not obj or not obj.Parent then return end
	if BAD_LIGHTING_NAMES[obj.Name] or BAD_LIGHTING_NAMES[obj.ClassName] then
		pcall(function() obj:Destroy() end)
	end
end
local function protectControls()
	if controlsProtected then return end
	pcall(function()
		local PlayerScripts = player.PlayerScripts
		local PlayerModule = PlayerScripts:FindFirstChild("PlayerModule")
		if not PlayerModule then return end
		local Controls = require(PlayerModule):GetControls()
		if not Controls then return end
		if not originalMoveFunction then
			originalMoveFunction = Controls.moveFunction
		end
		local function protectedMoveFunction(self, moveVector, relativeToCamera)
			if originalMoveFunction then
				originalMoveFunction(self, moveVector, relativeToCamera)
			end
		end
		local controlCheckConn = RunService.Heartbeat:Connect(function()
			if not State.antiBeeDiscoRunning or not config.antiBeeDiscoEnabled then return end
			if Controls.moveFunction ~= protectedMoveFunction then
				Controls.moveFunction = protectedMoveFunction
			end
		end)
		table.insert(State.antiBeeDiscoConns, controlCheckConn)
		Controls.moveFunction = protectedMoveFunction
		controlsProtected = true
	end)
end
local function restoreControls()
	if not controlsProtected then return end
	pcall(function()
		local PlayerScripts = player.PlayerScripts
		local PlayerModule = PlayerScripts:FindFirstChild("PlayerModule")
		if not PlayerModule then return end
		local Controls = require(PlayerModule):GetControls()
		if not Controls or not originalMoveFunction then return end
		Controls.moveFunction = originalMoveFunction
		controlsProtected = false
	end)
end
local function blockBuzzingSound()
	pcall(function()
		local PlayerScripts = player.PlayerScripts
		local beeScript = PlayerScripts:FindFirstChild("Bee", true)
		if beeScript then
			local buzzing = beeScript:FindFirstChild("Buzzing")
			if buzzing and buzzing:IsA("Sound") then
				buzzing:Stop()
				buzzing.Volume = 0
			end
		end
	end)
end
local function startAntiBeeDisc()
	if State.antiBeeDiscoRunning then return end
	State.antiBeeDiscoRunning = true
	for _, inst in ipairs(Lighting:GetDescendants()) do
		antiBeeDiscoNuke(inst)
	end
	table.insert(State.antiBeeDiscoConns, Lighting.DescendantAdded:Connect(function(obj)
		if not State.antiBeeDiscoRunning or not config.antiBeeDiscoEnabled then return end
		antiBeeDiscoNuke(obj)
	end))
	protectControls()
	table.insert(State.antiBeeDiscoConns, RunService.Heartbeat:Connect(function()
		if not State.antiBeeDiscoRunning or not config.antiBeeDiscoEnabled then return end
		blockBuzzingSound()
	end))
	table.insert(State.antiBeeDiscoConns, RunService.RenderStepped:Connect(function()
		if not State.antiBeeDiscoRunning then return end
		pcall(function()
			Lighting.Ambient = Color3.fromRGB(127, 127, 127)
			Lighting.Brightness = 2
			Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
		end)
	end))
	FOV_MANAGER:Push()
end
local function stopAntiBeeDisc()
	if not State.antiBeeDiscoRunning then return end
	State.antiBeeDiscoRunning = false
	restoreControls()
	for _, c in ipairs(State.antiBeeDiscoConns) do
		if typeof(c) == "RBXScriptConnection" then c:Disconnect() end
	end
	State.antiBeeDiscoConns = {}
	FOV_MANAGER:Pop()
end
local ANTI_LAG = {
	running = false,
	connections = {},
	cleanedCharacters = {}
}
local function destroyCharacterClutter(character)
	if not character then return end
	if not config.antiLagEnabled then return end
	task.spawn(function()
		pcall(function()
			local skipNames = {StealHighlight=true, BaseBeam=true, BeamAttach_Player=true, BeamAttach_Base=true, PH1=true, HighestBeam=true, HighestBeamAtt0=true, HighestBeamAtt1=true, LineToStealBeam=true, LineToStealAtt0=true, LineToStealAtt1=true}
			local count = 0
			for _, child in ipairs(character:GetChildren()) do
				if child:IsA("Accessory") or child:IsA("Hat") then
					child:Destroy()
				end
				count = count + 1
				if count % 10 == 0 then task.wait() end
			end
			for _, child in ipairs(character:GetChildren()) do
				if child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
					child:Destroy()
				end
			end
			local bodyColors = character:FindFirstChildOfClass("BodyColors")
			if bodyColors then bodyColors:Destroy() end
			for _, child in ipairs(character:GetChildren()) do
				if child:IsA("CharacterMesh") then child:Destroy() end
			end
			task.wait()
			for _, child in ipairs(character:GetDescendants()) do
				if child.ClassName == "LayeredClothing" or child.ClassName == "WrapLayer" then
					child:Destroy()
				end
			end
			for _, child in ipairs(character:GetChildren()) do
				if child:IsA("BasePart") then
					local mesh = child:FindFirstChildOfClass("SpecialMesh")
					if mesh then mesh:Destroy() end
				end
			end
			task.wait()
			count = 0
			for _, desc in ipairs(character:GetDescendants()) do
				if skipNames[desc.Name] then continue end
				if desc:IsA("ParticleEmitter") or desc:IsA("Trail") or desc:IsA("Beam") then
					desc:Destroy()
				elseif desc:IsA("PointLight") or desc:IsA("SpotLight") or desc:IsA("SurfaceLight") then
					desc:Destroy()
				elseif desc:IsA("Fire") or desc:IsA("Smoke") or desc:IsA("Sparkles") then
					desc:Destroy()
				elseif desc:IsA("Highlight") then
					desc:Destroy()
				elseif desc:IsA("Decal") or desc:IsA("Texture") then
					if not (desc.Name == "face" and desc.Parent and desc.Parent.Name == "Head") then
						desc:Destroy()
					end
				end
				count = count + 1
				if count % 15 == 0 then task.wait() end
			end
		end)
	end)
end
local function destroyBackpackClutter(plr)
	if not config.antiLagEnabled then return end
	task.spawn(function()
		pcall(function()
			local backpack = plr:FindFirstChild("Backpack")
			if backpack then
				for _, tool in ipairs(backpack:GetChildren()) do
					if tool:IsA("Tool") then
						for _, desc in ipairs(tool:GetDescendants()) do
							if desc:IsA("ParticleEmitter") or desc:IsA("Trail") or desc:IsA("Beam") or
							   desc:IsA("SpecialMesh") or desc:IsA("PointLight") or desc:IsA("SpotLight") or
							   desc:IsA("Fire") or desc:IsA("Smoke") or desc:IsA("Sparkles") then
								desc:Destroy()
							end
						end
					end
					task.wait()
				end
			end
		end)
	end)
end
local function destroyEquippedTools(character)
	if not character then return end
	if not config.antiLagEnabled then return end
	task.spawn(function()
		pcall(function()
			for _, tool in ipairs(character:GetChildren()) do
				if tool:IsA("Tool") then
					for _, desc in ipairs(tool:GetDescendants()) do
						if desc:IsA("ParticleEmitter") or desc:IsA("Trail") or desc:IsA("Beam") or
						   desc:IsA("SpecialMesh") or desc:IsA("PointLight") or desc:IsA("SpotLight") or
						   desc:IsA("Fire") or desc:IsA("Smoke") or desc:IsA("Sparkles") then
							desc:Destroy()
						end
					end
				end
			end
		end)
	end)
end
local function antiLagCleanCharacter(char)
	if not char then return end
	destroyCharacterClutter(char)
	destroyEquippedTools(char)
	ANTI_LAG.cleanedCharacters[char] = true
end
local function startAntiLag()
	if ANTI_LAG.running then return end
	ANTI_LAG.running = true

	task.spawn(function()
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr.Character then
				antiLagCleanCharacter(plr.Character)
				destroyBackpackClutter(plr)
			end
			if plr.Backpack then
				table.insert(ANTI_LAG.connections, plr.Backpack.ChildAdded:Connect(function()
					if ANTI_LAG.running and config.antiLagEnabled then
						task.wait(0.1)
						destroyBackpackClutter(plr)
					end
				end))
			end
			task.wait()
		end
	end)

	table.insert(ANTI_LAG.connections, Players.PlayerAdded:Connect(function(plr)
		task.spawn(function()
			table.insert(ANTI_LAG.connections, plr.CharacterAdded:Connect(function(char)
				if not ANTI_LAG.running then return end
				task.wait(0.5)
				antiLagCleanCharacter(char)
				destroyBackpackClutter(plr)
				table.insert(ANTI_LAG.connections, char.ChildAdded:Connect(function(child)
					if not ANTI_LAG.running or not config.antiLagEnabled then return end
					task.wait(0.1)
					if child:IsA("Accessory") or child:IsA("Hat") or child:IsA("Shirt") or
					   child:IsA("Pants") or child:IsA("ShirtGraphic") then
						child:Destroy()
					elseif child:IsA("Tool") then
						destroyEquippedTools(char)
					end
				end))
			end))
			if plr.Backpack then
				table.insert(ANTI_LAG.connections, plr.Backpack.ChildAdded:Connect(function()
					if ANTI_LAG.running and config.antiLagEnabled then
						task.wait(0.1)
						destroyBackpackClutter(plr)
					end
				end))
			end
		end)
	end))

	task.spawn(function()
		for _, plr in ipairs(Players:GetPlayers()) do
			table.insert(ANTI_LAG.connections, plr.CharacterAdded:Connect(function(char)
				if ANTI_LAG.running and config.antiLagEnabled then
					task.wait(0.5)
					antiLagCleanCharacter(char)
					destroyBackpackClutter(plr)
					table.insert(ANTI_LAG.connections, char.ChildAdded:Connect(function(child)
						if not ANTI_LAG.running or not config.antiLagEnabled then return end
						task.wait(0.1)
						if child:IsA("Accessory") or child:IsA("Hat") or child:IsA("Shirt") or
						   child:IsA("Pants") or child:IsA("ShirtGraphic") then
							child:Destroy()
						elseif child:IsA("Tool") then
							destroyEquippedTools(char)
						end
					end))
				end
			end))
			task.wait()
		end
	end)
	table.insert(ANTI_LAG.connections, task.spawn(function()
		while ANTI_LAG.running and config.antiLagEnabled do
			task.wait(3)
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr.Character and not ANTI_LAG.cleanedCharacters[plr.Character] then
					antiLagCleanCharacter(plr.Character)
					destroyBackpackClutter(plr)
				end
			end
		end
	end))
end
local function stopAntiLag()
	if not ANTI_LAG.running then return end
	ANTI_LAG.running = false
	for _, conn in ipairs(ANTI_LAG.connections) do
		if typeof(conn) == "RBXScriptConnection" then
			conn:Disconnect()
		end
	end
	ANTI_LAG.connections = {}
	ANTI_LAG.cleanedCharacters = {}
end
local OPTIMIZER = {
	running = false,
	threads = {},
	connections = {},
	originalSettings = {}
}
local PERFORMANCE_FFLAGS = {
	["DFIntTaskSchedulerTargetFps"] = 999,
	["FFlagDebugGraphicsPreferVulkan"] = true,
	["FFlagDebugGraphicsDisableDirect3D11"] = true,
	["FFlagDebugGraphicsPreferD3D11FL10"] = false,
	["DFFlagDebugRenderForceTechnologyVoxel"] = true,
	["FFlagDisablePostFx"] = true,
	["FIntRenderShadowIntensity"] = 0,
	["FIntRenderLocalLightUpdatesMax"] = 0,
	["FIntRenderLocalLightUpdatesMin"] = 0,
	["DFIntTextureCompositorActiveJobs"] = 1,
	["DFIntDebugFRMQualityLevelOverride"] = 1,
	["FFlagFixPlayerCollisionWhenSwimming"] = false,
	["DFIntMaxInterpolationSubsteps"] = 0,
	["DFIntS2PhysicsSenderRate"] = 15,
	["DFIntConnectionMTUSize"] = 1492,
	["DFIntHttpCurlConnectionCacheSize"] = 134217728,
	["DFIntCSGLevelOfDetailSwitchingDistance"] = 0,
	["DFIntCSGLevelOfDetailSwitchingDistanceL12"] = 0,
	["DFIntCSGLevelOfDetailSwitchingDistanceL23"] = 0,
	["DFIntCSGLevelOfDetailSwitchingDistanceL34"] = 0,
	["FFlagEnableInGameMenuChromeABTest3"] = false,
	["FFlagEnableInGameMenuModernization"] = false,
	["FFlagEnableReportAbuseMenuRoactABTest2"] = false,
	["FFlagDisableNewIGMinDUA"] = true,
	["FFlagEnableAccessoryValidation"] = false,
	["FFlagEnableV3MenuABTest3"] = false,
	["FIntRobloxGuiBlurIntensity"] = 0,
	["DFIntTimestepArbiterThresholdCFLThou"] = 10,
	["DFIntTextureQualityOverride"] = 1,
	["DFIntPerformanceControlTextureQualityBestUtility"] = 1,
	["DFIntTexturePoolSizeMB"] = 64,
	["DFIntMaxFrameBufferSize"] = 1,
	["FFlagDebugDisableParticleRendering"] = false,
	["DFIntParticleMaxCount"] = 100,
	["FFlagEnableWaterReflections"] = false,
	["DFIntWaterReflectionQuality"] = 0,
}
local function storeOriginalSettings()
	pcall(function()
		OPTIMIZER.originalSettings = {
			streamingEnabled = Workspace.StreamingEnabled,
			streamingMinRadius = Workspace.StreamingMinRadius,
			streamingTargetRadius = Workspace.StreamingTargetRadius,
			qualityLevel = settings().Rendering.QualityLevel,
			meshPartDetailLevel = settings().Rendering.MeshPartDetailLevel,
			globalShadows = _G.Svc.Lighting.GlobalShadows,
			brightness = _G.Svc.Lighting.Brightness,
			fogEnd = _G.Svc.Lighting.FogEnd,
			technology = _G.Svc.Lighting.Technology,
			environmentDiffuseScale = _G.Svc.Lighting.EnvironmentDiffuseScale,
			environmentSpecularScale = _G.Svc.Lighting.EnvironmentSpecularScale,
			decoration = Workspace.Terrain.Decoration,
			waterWaveSize = Workspace.Terrain.WaterWaveSize,
			waterWaveSpeed = Workspace.Terrain.WaterWaveSpeed,
			waterReflectance = Workspace.Terrain.WaterReflectance,
			waterTransparency = Workspace.Terrain.WaterTransparency,
		}
	end)
end
local function applyFFlags()
	local success = 0
	local failed = 0
	for flag, value in pairs(PERFORMANCE_FFLAGS) do
		local ok = pcall(function()
			setfflag(flag, tostring(value))
		end)
		if ok then success = success + 1 else failed = failed + 1 end
	end
end
local function nukeVisualEffects()
	task.spawn(function()
		pcall(function()
			local skipNames = {
				StealHighlight=true, BaseBeam=true, BeamAttach_Player=true, BeamAttach_Base=true,
				PH1=true, HighestBeam=true, HighestBeamAtt0=true, HighestBeamAtt1=true,
				LineToStealBeam=true, LineToStealAtt0=true, LineToStealAtt1=true,
				GlowTorso=true, GlowHead=true, GlowLArm=true, GlowRArm=true, GlowLLeg=true, GlowRLeg=true,
				BG=true,
				APEspLabel=true, FlightHold=true, FlightHoldStopUI=true, StopHoldFrame=true, StopButton=true
			}
			local function shouldSkip(obj)
				if skipNames[obj.Name] then return true end
				if obj:FindFirstAncestorOfClass("ScreenGui") then return true end
				if obj:FindFirstAncestorOfClass("PlayerGui") then return true end
				return false
			end
			for _, name in pairs(GUI_NAMES) do
				skipNames[name] = true
				skipNames[name .. "N"] = true
				skipNames[name .. "F"] = true
				skipNames[name .. "Info"] = true
				skipNames[name .. "TopBar"] = true
			end
			local count = 0
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if shouldSkip(obj) then continue end
				pcall(function()
					if obj:IsA("ParticleEmitter") then
						obj.Enabled = false
						obj.Rate = 0
						obj:Destroy()
					elseif obj:IsA("Trail") then
						obj.Enabled = false
						obj:Destroy()
					elseif obj:IsA("Beam") then
						if obj.Name ~= "BaseBeam" and obj.Name ~= "HighestBeam" and obj.Name ~= "LineToStealBeam" then
							obj.Enabled = false
							obj:Destroy()
						end
					elseif obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
						obj.Enabled = false
						obj.Brightness = 0
						obj:Destroy()
					elseif obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
						obj.Enabled = false
						obj:Destroy()
					elseif obj:IsA("Explosion") then
						obj:Destroy()
					elseif obj:IsA("SpecialMesh") then
						obj.TextureId = ""
					elseif obj:IsA("Decal") or obj:IsA("Texture") then
						if not (obj.Name == "face" and obj.Parent and obj.Parent.Name == "Head") then
							obj.Transparency = 1
						end
					elseif obj:IsA("BasePart") then
						obj.CastShadow = false
						obj.Material = Enum.Material.Plastic
						if obj.Reflectance > 0 then
							obj.Reflectance = 0
						end
					elseif obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
						if not obj:FindFirstAncestor("PlayerGui") then
							local shouldKeepGui = obj.Name:find("ESP") or obj.Name:find("Beam") or obj.Name:find("Highlight") or obj.Name:find("Label") or obj.Name:find("Timer") or obj.Name:find("Ghost") or shouldSkip(obj.Name)
							if not shouldKeepGui then
								obj.Enabled = false
							end
						end
					end
				end)
				count = count + 1
				if count % 50 == 0 then task.wait() end
			end
			task.wait()
			local mapFolder = Workspace:FindFirstChild("Map")
			if mapFolder then
				local carpet = mapFolder:FindFirstChild("Carpet")
				if carpet and carpet:IsA("BasePart") then
					carpet.CastShadow = false
					carpet.Material = Enum.Material.Plastic
					carpet.Reflectance = 0
					for _, child in ipairs(carpet:GetDescendants()) do
						if child:IsA("ParticleEmitter") or child:IsA("Trail") or child:IsA("PointLight") then
							child:Destroy()
						end
					end
				end
				for _, part in ipairs(mapFolder:GetDescendants()) do
					if part:IsA("BasePart") then
						part.CastShadow = false
						if part.Material == Enum.Material.Neon or part.Material == Enum.Material.Glass then
							part.Material = Enum.Material.Plastic
						end
					end
				end
			end
			task.wait()
			local plotsFolder = Workspace:FindFirstChild("Plots")
			if plotsFolder then
				for _, plot in ipairs(plotsFolder:GetChildren()) do
					for _, desc in ipairs(plot:GetDescendants()) do
						pcall(function()
							if desc:IsA("BasePart") then
								desc.CastShadow = false
								if desc.Material == Enum.Material.Neon then
									desc.Material = Enum.Material.Plastic
								end
							elseif desc:IsA("ParticleEmitter") or desc:IsA("Trail") then
								if not skipNames[desc.Name] then
									desc:Destroy()
								end
							end
						end)
					end
					task.wait()
				end
			end
		end)
	end)
end
local function optimizeCharacter(char)
	if not char then return end
	task.spawn(function()
		task.wait(0.5)
		pcall(function()
			local skipNames = {
				StealHighlight=true, BaseBeam=true, BeamAttach_Player=true, BeamAttach_Base=true,
				PH1=true, HighestBeam=true, HighestBeamAtt0=true, HighestBeamAtt1=true,
				LineToStealBeam=true, LineToStealAtt0=true, LineToStealAtt1=true,
				GlowTorso=true, GlowHead=true, GlowLArm=true, GlowRArm=true, GlowLLeg=true, GlowRLeg=true,
				BG=true,
				APEspLabel=true, FlightHold=true
			}
			local function shouldSkip(obj)
				if skipNames[obj.Name] then return true end
				if obj:IsA("Attachment") and skipNames[obj.Name] then return true end
				return false
			end
			for _, name in pairs(GUI_NAMES) do
				skipNames[name] = true
				skipNames[name .. "N"] = true
				skipNames[name .. "F"] = true
			end
			for _, part in ipairs(char:GetDescendants()) do
				if shouldSkip(part) then continue end
				pcall(function()
					if part:IsA("BasePart") then
						part.CastShadow = false
						part.Material = Enum.Material.Plastic
						part.Reflectance = 0
					elseif part:IsA("ParticleEmitter") or part:IsA("Trail") then
						part:Destroy()
					elseif part:IsA("Beam") then
						if part.Name ~= "BaseBeam" and part.Name ~= "HighestBeam" and part.Name ~= "LineToStealBeam" then
							part:Destroy()
						end
					elseif part:IsA("PointLight") or part:IsA("SpotLight") or part:IsA("SurfaceLight") then
						part:Destroy()
					elseif part:IsA("Fire") or part:IsA("Smoke") or part:IsA("Sparkles") then
						part:Destroy()
					end
				end)
			end
		end)
	end)
end
local function startOptimizer()
	if OPTIMIZER.running then return end
	OPTIMIZER.running = true
	storeOriginalSettings()
	pcall(applyFFlags)
	pcall(function()
		Workspace.StreamingEnabled = true
		Workspace.StreamingMinRadius = 64
		Workspace.StreamingTargetRadius = 256
		Workspace.StreamingIntegrityMode = Enum.StreamingIntegrityMode.MinimumRadiusPause
	end)
	pcall(function()
		local renderSettings = settings().Rendering
		renderSettings.QualityLevel = Enum.QualityLevel.Level01
		renderSettings.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
		renderSettings.EditQualityLevel = Enum.QualityLevel.Level01
		_G.Svc.Lighting.GlobalShadows = false
		_G.Svc.Lighting.Brightness = 2
		_G.Svc.Lighting.FogEnd = 9e9
		_G.Svc.Lighting.Technology = Enum.Technology.Compatibility
		_G.Svc.Lighting.EnvironmentDiffuseScale = 0.5
		_G.Svc.Lighting.EnvironmentSpecularScale = 0
		_G.Svc.Lighting.Ambient = Color3.fromRGB(140, 140, 140)
		_G.Svc.Lighting.OutdoorAmbient = Color3.fromRGB(140, 140, 140)
		_G.Svc.Lighting.ClockTime = 14
		for _, effect in ipairs(_G.Svc.Lighting:GetChildren()) do
			if effect:IsA("PostEffect") then
				pcall(function()
					effect.Enabled = false
					effect:Destroy()
				end)
			end
		end
		local atmo = _G.Svc.Lighting:FindFirstChildOfClass("Atmosphere")
		if atmo then atmo:Destroy() end
		for _, cls in ipairs({"BloomEffect", "BlurEffect", "ColorCorrectionEffect", "SunRaysEffect", "DepthOfFieldEffect"}) do
			local eff = _G.Svc.Lighting:FindFirstChildOfClass(cls)
			if eff then eff:Destroy() end
		end
	end)
	pcall(function()
		local physics = settings().Physics
		physics.AllowSleep = true
		physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Skip
		physics.ThrottleAdjustTime = 0
	end)
	pcall(function()
		Workspace.Terrain.WaterWaveSize = 0
		Workspace.Terrain.WaterWaveSpeed = 0
		Workspace.Terrain.WaterReflectance = 0
		Workspace.Terrain.WaterTransparency = 1
		Workspace.Terrain.Decoration = false
	end)
	table.insert(OPTIMIZER.threads, task.spawn(function()
		task.wait(1)
		nukeVisualEffects()
	end))
	table.insert(OPTIMIZER.connections, Workspace.DescendantAdded:Connect(function(obj)
		if not OPTIMIZER.running then return end
		if obj:IsA("ScreenGui") or obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then return end
		if obj:FindFirstAncestorOfClass("ScreenGui") then return end
		if obj:FindFirstAncestorOfClass("PlayerGui") then return end
		local skipNames = {StealHighlight=true, BaseBeam=true, BeamAttach_Player=true, BeamAttach_Base=true, PH1=true, HighestBeam=true, HighestBeamAtt0=true, HighestBeamAtt1=true, LineToStealBeam=true, LineToStealAtt0=true, LineToStealAtt1=true}
		if skipNames[obj.Name] then return end
		pcall(function()
			if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or
			   obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") or
			   obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("Explosion") then
				obj:Destroy()
			elseif obj:IsA("BasePart") then
				obj.CastShadow = false
				obj.Material = Enum.Material.Plastic
			end
		end)
	end))
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr.Character then
			optimizeCharacter(plr.Character)
		end
		table.insert(OPTIMIZER.connections, plr.CharacterAdded:Connect(function(char)
			if OPTIMIZER.running then
				optimizeCharacter(char)
			end
		end))
	end
	table.insert(OPTIMIZER.connections, Players.PlayerAdded:Connect(function(plr)
		table.insert(OPTIMIZER.connections, plr.CharacterAdded:Connect(function(char)
			if OPTIMIZER.running then
				optimizeCharacter(char)
			end
		end))
	end))
	table.insert(OPTIMIZER.threads, task.spawn(function()
		while OPTIMIZER.running do
			task.wait(15)
			pcall(function() collectgarbage("collect") end)
		end
	end))
	table.insert(OPTIMIZER.threads, task.spawn(function()
		while OPTIMIZER.running do
			task.wait(30)
			pcall(function()
				local mapFolder = Workspace:FindFirstChild("Map")
				if mapFolder then
					local carpet = mapFolder:FindFirstChild("Carpet")
					if carpet and carpet:IsA("BasePart") then
						carpet.CastShadow = false
						carpet.Material = Enum.Material.Plastic
						carpet.Reflectance = 0
					end
					for _, part in ipairs(mapFolder:GetDescendants()) do
						if part:IsA("BasePart") then
							part.CastShadow = false
						end
					end
				end
			end)
		end
	end))
	pcall(function() setfpscap(999) end)
	pcall(function()
		local cam = Workspace.CurrentCamera
		cam.FieldOfView = 70
	end)
end
local function stopOptimizer()
	if not OPTIMIZER.running then return end
	OPTIMIZER.running = false
	for _, thread in ipairs(OPTIMIZER.threads) do
		pcall(function() task.cancel(thread) end)
	end
	OPTIMIZER.threads = {}
	for _, conn in ipairs(OPTIMIZER.connections) do
		pcall(function() conn:Disconnect() end)
	end
	OPTIMIZER.connections = {}
	pcall(function()
		Workspace.StreamingEnabled = OPTIMIZER.originalSettings.streamingEnabled or true
		Workspace.StreamingMinRadius = OPTIMIZER.originalSettings.streamingMinRadius or 64
		Workspace.StreamingTargetRadius = OPTIMIZER.originalSettings.streamingTargetRadius or 1024
		settings().Rendering.QualityLevel = OPTIMIZER.originalSettings.qualityLevel or Enum.QualityLevel.Automatic
		settings().Rendering.MeshPartDetailLevel = OPTIMIZER.originalSettings.meshPartDetailLevel or Enum.MeshPartDetailLevel.DistanceBased
		_G.Svc.Lighting.GlobalShadows = OPTIMIZER.originalSettings.globalShadows ~= false
		_G.Svc.Lighting.Brightness = OPTIMIZER.originalSettings.brightness or 1
		_G.Svc.Lighting.FogEnd = OPTIMIZER.originalSettings.fogEnd or 100000
		_G.Svc.Lighting.Technology = OPTIMIZER.originalSettings.technology or Enum.Technology.ShadowMap
		_G.Svc.Lighting.EnvironmentDiffuseScale = OPTIMIZER.originalSettings.environmentDiffuseScale or 1
		_G.Svc.Lighting.EnvironmentSpecularScale = OPTIMIZER.originalSettings.environmentSpecularScale or 1
		Workspace.Terrain.WaterWaveSize = OPTIMIZER.originalSettings.waterWaveSize or 0.15
		Workspace.Terrain.WaterWaveSpeed = OPTIMIZER.originalSettings.waterWaveSpeed or 10
		Workspace.Terrain.WaterReflectance = OPTIMIZER.originalSettings.waterReflectance or 1
		Workspace.Terrain.WaterTransparency = OPTIMIZER.originalSettings.waterTransparency or 0.3
		Workspace.Terrain.Decoration = OPTIMIZER.originalSettings.decoration ~= false
	end)
end
State.startOptimizer = startOptimizer
State.stopOptimizer = stopOptimizer
local FLOOR_STEAL = {
	platform = nil,
	running = false,
	connection = nil
}
local function startFloorSteal()
	if FLOOR_STEAL.running then return end
	FLOOR_STEAL.running = true
	if FLOOR_STEAL.platform then FLOOR_STEAL.platform:Destroy() end
	FLOOR_STEAL.platform = Instance.new("Part")
	FLOOR_STEAL.platform.Name = GUI_NAMES.floorSteal
	FLOOR_STEAL.platform.Size = Vector3.new(6, 1, 6)
	FLOOR_STEAL.platform.Anchored = true
	FLOOR_STEAL.platform.CanCollide = true
	FLOOR_STEAL.platform.Transparency = 0.9
	FLOOR_STEAL.platform.Color = Color3.fromRGB(90, 145, 230)
	FLOOR_STEAL.platform.Material = Enum.Material.Neon
	FLOOR_STEAL.platform.Parent = Workspace
	FLOOR_STEAL.connection = RunService.Heartbeat:Connect(function()
		if not FLOOR_STEAL.running or not config.floorStealEnabled then return end
		local char = player.Character
		if not char then return end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp and FLOOR_STEAL.platform then
			FLOOR_STEAL.platform.Position = hrp.Position - Vector3.new(0, 3, 0)
		end
	end)
end
local function stopFloorSteal()
	if not FLOOR_STEAL.running then return end
	FLOOR_STEAL.running = false
	if FLOOR_STEAL.connection then
		FLOOR_STEAL.connection:Disconnect()
		FLOOR_STEAL.connection = nil
	end
	if FLOOR_STEAL.platform then
		FLOOR_STEAL.platform:Destroy()
		FLOOR_STEAL.platform = nil
	end
end
_G.S3 = {
	instances = {},
	bestUID = nil,
	running = false,
	connection = nil
}
local BRAINROT_ESP = _G.S3
local ESP_COLORS = {
	highlight = Color3.fromRGB(255, 255, 255),
	highlightOutline = Color3.fromRGB(255, 255, 255),
	nameGlow = Color3.fromRGB(200, 200, 200),
	valueCyan = Color3.fromRGB(255, 255, 255),
	background = Color3.fromRGB(0, 0, 0),
	border = Color3.fromRGB(0, 0, 0)
}
local function getPetWorldPart(animalData)
	if not animalData.plot or not animalData.slot then return nil end
	local plot = Workspace.Plots:FindFirstChild(animalData.plot)
	if not plot then return nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if not podiums then return nil end
	local podium = podiums:FindFirstChild(animalData.slot)
	if not podium then return nil end
	local base = podium:FindFirstChild("Base")
	if not base then return podium end
	local spawn = base:FindFirstChild("Spawn")
	return spawn or base or podium
end
local function clearBrainrotESPForUID(uid)
	local rec = BRAINROT_ESP.instances[uid]
	if not rec then return end
	if rec.highlight then pcall(function() rec.highlight:Destroy() end) end
	if rec.billboard then pcall(function() rec.billboard:Destroy() end) end
	BRAINROT_ESP.instances[uid] = nil
end
local function clearAllBrainrotESP()
	for uid in pairs(BRAINROT_ESP.instances) do
		clearBrainrotESPForUID(uid)
	end
	BRAINROT_ESP.bestUID = nil
end
local function refreshBrainrotESP()
	if not UI.gui then return end
	if not config.brainrotESPEnabled then
		clearAllBrainrotESP()
		return
	end
	local activeUIDs = {}
	local bestAnimal = nil
	local Scanner = _G.S1
	local cache = Scanner and Scanner.allAnimalsCache or {}
	for _, animalData in ipairs(cache) do
		if not Scanner.isMyBaseAnimal or not Scanner.isMyBaseAnimal(animalData) then
			if animalData.owner ~= player.Name then
				bestAnimal = animalData
				break
			end
		end
	end
	BRAINROT_ESP.bestUID = bestAnimal and bestAnimal.uid or nil
	local minValue = config.brainrotESPMinValue or 10000000
	for _, animalData in ipairs(cache) do
		if animalData.owner == player.Name then continue end
		if Scanner.isMyBaseAnimal and Scanner.isMyBaseAnimal(animalData) then continue end
		if (animalData.uid == BRAINROT_ESP.bestUID) or (animalData.genValue >= minValue) then
			local uid = animalData.uid
			activeUIDs[uid] = true
			local rec = BRAINROT_ESP.instances[uid]
			local model = getPetWorldPart(animalData)
			if not model then
				if rec then clearBrainrotESPForUID(uid) end
				BRAINROT_ESP.instances[uid] = nil
			else
				if not rec or rec.part ~= model then
					if rec then clearBrainrotESPForUID(uid) end
					rec = { part = model }
					local highlight = Instance.new("Highlight")
					highlight.Adornee = model
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.FillTransparency = 0.7
					highlight.FillColor = Color3.fromRGB(255, 255, 255)
					highlight.OutlineTransparency = 0.3
					highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
					highlight.Parent = UI.gui
					rec.highlight = highlight
					local bb = Instance.new("BillboardGui")
					bb.Name = GUI_NAMES.brainrot
					bb.Adornee = model
					bb.AlwaysOnTop = true
					bb.Size = UDim2.new(0, 150, 0, 40)
					bb.StudsOffset = Vector3.new(0, 3, 0)
					bb.Parent = UI.gui
					local nameLabel = Instance.new("TextLabel")
					nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
					nameLabel.Position = UDim2.new(0, 0, 0, 0)
					nameLabel.BackgroundTransparency = 1
					nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
					nameLabel.TextScaled = true
					nameLabel.Font = Enum.Font.GothamBold
					nameLabel.TextStrokeTransparency = 0
					nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
					nameLabel.Parent = bb
					local genLabel = Instance.new("TextLabel")
					genLabel.Size = UDim2.new(1, 0, 0.5, 0)
					genLabel.Position = UDim2.new(0, 0, 0.5, 0)
					genLabel.BackgroundTransparency = 1
					genLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
					genLabel.TextScaled = true
					genLabel.Font = Enum.Font.GothamBold
					genLabel.TextStrokeTransparency = 0
					genLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
					genLabel.Parent = bb
					rec.billboard = bb
					rec.labelName = nameLabel
					rec.labelGen = genLabel
					BRAINROT_ESP.instances[uid] = rec
				end
				rec.labelName.Text = animalData.name
				rec.labelGen.Text = animalData.genText
			end
		end
	end
	for uid in pairs(BRAINROT_ESP.instances) do
		if not activeUIDs[uid] then
			clearBrainrotESPForUID(uid)
		end
	end
end
local function startBrainrotESP()
	if BRAINROT_ESP.running then return end
	BRAINROT_ESP.running = true
	BRAINROT_ESP.connection = task.spawn(function()
		while BRAINROT_ESP.running and config.brainrotESPEnabled do
			refreshBrainrotESP()
			task.wait(0.5)
		end
	end)
end
local function stopBrainrotESP()
	if not BRAINROT_ESP.running then return end
	BRAINROT_ESP.running = false
	if BRAINROT_ESP.connection then
		pcall(function() task.cancel(BRAINROT_ESP.connection) end)
		BRAINROT_ESP.connection = nil
	end
	clearAllBrainrotESP()
end
State.startAntiLag = startAntiLag
State.stopAntiLag = stopAntiLag
State.startFloorSteal = startFloorSteal
State.stopFloorSteal = stopFloorSteal
State.startBrainrotESP = startBrainrotESP
State.stopBrainrotESP = stopBrainrotESP
State.refreshBrainrotESP = refreshBrainrotESP
local stealDetectorActive = false
local stealDetectorConnections = {}
local function extractPetFromStealText(text)
	local cleanText = text:gsub("<.->", "")
	local match = string.match(cleanText, "[Yy]ou stole a ([^!]+)!?")
		or string.match(cleanText, "[Yy]ou stole ([^!]+)!?")
	if match then
		match = match:gsub("^%s+", ""):gsub("%s+$", "")
		if #match > 0 and #match < 50 then
			return match
		end
	end
	local fontMatch = text:match("<font[^>]*>([^<]+)</font>")
	if fontMatch then
		return fontMatch:gsub("^%s+", ""):gsub("%s+$", "")
	end
	return "Unknown Pet"
end
local function hasStealKeyword(text)
	if typeof(text) ~= "string" then return false end
	return string.find(string.lower(text), "you stole") ~= nil
end

local function onStealDetected(text)
	if config.autoKickOnStealEnabled then
		game:Shutdown()
	end
end
local function scanGuiForSteals(parent)
	for _, obj in ipairs(parent:GetDescendants()) do
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			-- Check current text immediately
			if hasStealKeyword(obj.Text) then
				onStealDetected(obj.Text)
			end
			local conn = obj:GetPropertyChangedSignal("Text"):Connect(function()
				if stealDetectorActive and hasStealKeyword(obj.Text) then
					onStealDetected(obj.Text)
				end
			end)
			table.insert(stealDetectorConnections, conn)
		end
	end
end
local function setupStealGuiWatcher(gui)
	local conn = gui.DescendantAdded:Connect(function(desc)
		if not stealDetectorActive then return end
		if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
			if hasStealKeyword(desc.Text) then
				onStealDetected(desc.Text)
			end
			local textConn = desc:GetPropertyChangedSignal("Text"):Connect(function()
				if stealDetectorActive and hasStealKeyword(desc.Text) then
					onStealDetected(desc.Text)
				end
			end)
			table.insert(stealDetectorConnections, textConn)
		end
	end)
	table.insert(stealDetectorConnections, conn)
end
local function initStealDetector()
	if stealDetectorActive then return end
	stealDetectorActive = true
	for _, gui in ipairs(pgui:GetChildren()) do
		setupStealGuiWatcher(gui)
		scanGuiForSteals(gui)
	end
	local conn = pgui.ChildAdded:Connect(function(gui)
		if not stealDetectorActive then return end
		setupStealGuiWatcher(gui)
		scanGuiForSteals(gui)
	end)
	table.insert(stealDetectorConnections, conn)
end
State.initStealDetector = initStealDetector
local AntiSentry = {
	enabled = false,
	target = nil,
	connection = nil,
	PULL_DISTANCE = -5
}
State.AntiSentry = AntiSentry

local function antiSentryGetCharacter()
	return player.Character
end

local function antiSentryGetWeapon()
	local char = antiSentryGetCharacter()
	if not char then return nil end
	return player.Backpack:FindFirstChild("Bat") or char:FindFirstChild("Bat")
end

local function getSentryTimer(turret)
	for _, child in pairs(turret:GetDescendants()) do
		if child:IsA("TextLabel") or child:IsA("TextBox") then
			local number = child.Text:match("(%d+)s!") or child.Text:match("ready in (%d+)s") or child.Text:match("(%d+)s")
			if number then return tonumber(number) end
		end
	end
	return nil
end

local function antiSentryFindTarget()
	local char = antiSentryGetCharacter()
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	for _, obj in pairs(Workspace:GetChildren()) do
		if obj.Name:find("Sentry") and not obj.Name:lower():find("bullet") then
			local ownerId = obj.Name:match("Sentry_(%d+)")
			if ownerId and tonumber(ownerId) == player.UserId then
				continue
			end
			local part = obj:IsA("BasePart") and obj
				or obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart"))
			if part then
				local timer = getSentryTimer(obj)
				if timer == nil then
					return obj
				end
			end
		end
	end
end

local function antiSentryMoveTarget(obj)
	local char = antiSentryGetCharacter()
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	for _, part in pairs(obj:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = false
		end
	end
	local root = char.HumanoidRootPart
	local cf = root.CFrame * CFrame.new(0, 0, AntiSentry.PULL_DISTANCE)
	if obj:IsA("BasePart") then
		obj.CFrame = cf
	elseif obj:IsA("Model") then
		local main = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
		if main then
			main.CFrame = cf
		end
	end
end


State.antiSentryFindTarget = antiSentryFindTarget
State.antiSentryGetCharacter = antiSentryGetCharacter
State.antiSentryGetWeapon = antiSentryGetWeapon
State.antiSentryMoveTarget = antiSentryMoveTarget
State.getSentryTimer = getSentryTimer
State.startAntiBeeDisc = startAntiBeeDisc
State.startServerFullClear = startServerFullClear
State.stopAntiBeeDisc = stopAntiBeeDisc
State.stopServerFullClear = stopServerFullClear
State.AntiRagdoll = AntiRagdoll
end -- do/end scope block

do -- scope block to reduce local register count
local antiSentryFindTarget = State.antiSentryFindTarget
local antiSentryGetCharacter = State.antiSentryGetCharacter
local antiSentryGetWeapon = State.antiSentryGetWeapon
local antiSentryMoveTarget = State.antiSentryMoveTarget
local getSentryTimer = State.getSentryTimer
local AntiRagdoll = State.AntiRagdoll
local AntiSentry = State.AntiSentry

local function antiSentryAttack()
	local char = antiSentryGetCharacter()
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local weapon = antiSentryGetWeapon()
	if not weapon then return end
	if weapon.Parent == player.Backpack then
		hum:EquipTool(weapon)
		task.wait(0.1)
	end
	local handle = weapon:FindFirstChild("Handle")
	if handle then
		handle.CanCollide = false
	end
	pcall(function()
		weapon:Activate()
	end)
end

local function startAntiSentry()
	if AntiSentry.connection then return end
	AntiSentry.enabled = true
	AntiSentry.connection = RunService.Heartbeat:Connect(function()
		if not AntiSentry.enabled then return end
		if AntiSentry.target and AntiSentry.target.Parent == Workspace then
			local timer = getSentryTimer(AntiSentry.target)
			if timer == nil then
				antiSentryMoveTarget(AntiSentry.target)
				antiSentryAttack()
			end
		else
			AntiSentry.target = antiSentryFindTarget()
		end
	end)
end

local function stopAntiSentry()
	AntiSentry.enabled = false
	if AntiSentry.connection then
		AntiSentry.connection:Disconnect()
		AntiSentry.connection = nil
	end
	AntiSentry.target = nil
end

State.startAntiSentry = startAntiSentry
State.stopAntiSentry = stopAntiSentry

player.CharacterAdded:Connect(function()
	task.wait(0.5)
	if config.autoDestroySentry and AntiSentry.enabled then
		stopAntiSentry()
		task.wait(0.2)
		startAntiSentry()
	end
end)
local HitBrainrot = {
	enabled = false,
	connection = nil,
	originalHandleSize = nil,
	originalTransparency = nil,
}
local function startHitBrainrot()
	if HitBrainrot.enabled then return end
	HitBrainrot.enabled = true

	if SmartManager then SmartManager.onHitBrainrotStart() end

	local function equipBat()
		local char = player.Character
		if not char then return nil end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return nil end
		local bat = player.Backpack:FindFirstChild("Bat") or char:FindFirstChild("Bat")
		if bat then
			hum:EquipTool(bat)
			return bat
		end
		return nil
	end
	local bat = equipBat()
	if not bat then
		HitBrainrot.enabled = false
		if SmartManager then SmartManager.onHitBrainrotEnd() end
		return
	end
	local handle = bat:FindFirstChild("Handle")
	if handle then
		HitBrainrot.originalHandleSize = handle.Size
		HitBrainrot.originalTransparency = handle.Transparency
		handle.Size = Vector3.new(99991002, 190, 999922)
		handle.Transparency = 1
	end
	HitBrainrot.connection = RunService.Heartbeat:Connect(function()
		if not HitBrainrot.enabled then return end
		local char = player.Character
		if not char then return end
		local currentBat = char:FindFirstChild("Bat")
		if not currentBat then
			local backpackBat = player.Backpack:FindFirstChild("Bat")
			if backpackBat then
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then hum:EquipTool(backpackBat) end
			end
		else
			pcall(function() currentBat:Activate() end)
		end
	end)
end
local function stopHitBrainrot()
	HitBrainrot.enabled = false
	if HitBrainrot.connection then
		HitBrainrot.connection:Disconnect()
		HitBrainrot.connection = nil
	end
	local char = player.Character
	if char then
		local bat = char:FindFirstChild("Bat") or player.Backpack:FindFirstChild("Bat")
		if bat then
			local handle = bat:FindFirstChild("Handle")
			if handle and HitBrainrot.originalHandleSize then
				handle.Size = HitBrainrot.originalHandleSize
				handle.Transparency = HitBrainrot.originalTransparency or 0
			end
		end
	end
	HitBrainrot.originalHandleSize = nil
	HitBrainrot.originalTransparency = nil

	if SmartManager then SmartManager.onHitBrainrotEnd() end
end
local function findFloorUnlock(floorNumber)
	local char = player.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local nearestPlot, nearestDistance = nil, math.huge
	for _, plot in ipairs(plots:GetChildren()) do
		if plot:IsA("Model") then
			local plotPos = plot:GetPivot().Position
			local distance = (hrp.Position - plotPos).Magnitude
			if distance < nearestDistance then
				nearestDistance = distance
				nearestPlot = plot
			end
		end
	end
	if not nearestPlot then return nil end
	local unlockFolder = nearestPlot:FindFirstChild("Unlock")
	if not unlockFolder then return nil end
	local prompts = {}
	for _, obj in ipairs(unlockFolder:GetDescendants()) do
		if obj:IsA("ProximityPrompt") and obj.Name == "UnlockBase" then
			local parent = obj.Parent
			if parent then
				local yPos = parent:IsA("Model") and parent:GetPivot().Position.Y or parent.Position.Y
				table.insert(prompts, {prompt = obj, yPos = yPos})
			end
		end
	end
	table.sort(prompts, function(a, b) return a.yPos < b.yPos end)
	return prompts[floorNumber] and prompts[floorNumber].prompt
end
local function unlockFloor(floorNumber)
	local prompt = findFloorUnlock(floorNumber)
	if prompt then
		pcall(function() fireproximityprompt(prompt) end)
		return true
	end
	return false
end
local PlotTransparency = { enabled = false, connection = nil, originalTransparencies = {} }
local function isMyPlot(plot)
	local sign = plot:FindFirstChild("PlotSign")
	if not sign then return false end
	local surfaceGui = sign:FindFirstChildWhichIsA("SurfaceGui", true)
	if not surfaceGui then return false end
	local label = surfaceGui:FindFirstChildWhichIsA("TextLabel", true)
	if not label then return false end
	local text = label.Text:lower()
	return text:find(player.DisplayName:lower()) or text:find(player.Name:lower())
end
local function applyPlotTransparency()
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return end
	for _, plot in ipairs(plots:GetChildren()) do
		if not isMyPlot(plot) then
			for _, desc in ipairs(plot:GetDescendants()) do
				if desc:IsA("BasePart") and desc.Transparency < 0.5 then
					-- Store original transparency if not already stored
					if PlotTransparency.originalTransparencies[desc] == nil then
						PlotTransparency.originalTransparencies[desc] = desc.Transparency
					end
					desc.Transparency = 0.85
				end
			end
		end
	end
end
local function revertPlotTransparency()
	for part, originalTrans in pairs(PlotTransparency.originalTransparencies) do
		if part and part.Parent then
			pcall(function()
				part.Transparency = originalTrans
			end)
		end
	end
	PlotTransparency.originalTransparencies = {}
end
local function startPlotTransparency()
	if PlotTransparency.enabled then return end
	PlotTransparency.enabled = true
	applyPlotTransparency()
	task.spawn(function()
		while PlotTransparency.enabled do
			task.wait(5)
			if PlotTransparency.enabled then applyPlotTransparency() end
		end
	end)
end
local function stopPlotTransparency()
	PlotTransparency.enabled = false
	revertPlotTransparency()
end
local BeamToBase = { enabled = false, beam = nil, attach1 = nil, attach2 = nil, connection = nil }
local function findMyBase()
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	for _, plot in ipairs(plots:GetChildren()) do
		if plot:GetAttribute("Owner") == player.Name or plot:GetAttribute("Owner") == player.DisplayName then
			return plot
		end
		local sign = plot:FindFirstChild("PlotSign")
		if sign then
			local surfaceGui = sign:FindFirstChildWhichIsA("SurfaceGui", true)
			if surfaceGui then
				local label = surfaceGui:FindFirstChildWhichIsA("TextLabel", true)
				if label then
					local text = label.Text:lower()
					if text:find(player.DisplayName:lower()) or text:find(player.Name:lower()) then
						return plot
					end
				end
			end
		end
		if plot.Name == player.Name or plot.Name == player.DisplayName then
			return plot
		end
	end
	return nil
end
local function findBasePart(base)
	if not base then return nil end
	local tryNames = {"MainRootPart", "Main", "Base", "Floor", "PlotBlock", "Spawn"}
	for _, name in ipairs(tryNames) do
		local part = base:FindFirstChild(name, true)
		if part and part:IsA("BasePart") then return part end
	end
	local plotBlock = base:FindFirstChild("PlotBlock")
	if plotBlock then
		local main = plotBlock:FindFirstChild("Main")
		if main and main:IsA("BasePart") then return main end
	end
	return base:FindFirstChildWhichIsA("BasePart", true)
end
local RunToBase = { enabled = false, path = nil, waypoints = nil, currentWaypointIndex = 1, connection = nil, reachedConnection = nil }
local function getBasePosition()
	local myBase = findMyBase()
	if not myBase then return nil end
	local basePart = findBasePart(myBase)
	if basePart then
		return basePart.Position
	end
	return nil
end
local function stopRunToBase()
	RunToBase.enabled = false
	RunToBase.waypoints = nil
	RunToBase.currentWaypointIndex = 1
	if RunToBase.connection then
		RunToBase.connection:Disconnect()
		RunToBase.connection = nil
	end
	if RunToBase.reachedConnection then
		RunToBase.reachedConnection:Disconnect()
		RunToBase.reachedConnection = nil
	end
	local char = player.Character
	if char then
		local hum = char:FindFirstChild("Humanoid")
		if hum then
			hum:MoveTo(char.PrimaryPart and char.PrimaryPart.Position or char:GetPivot().Position)
		end
	end
end
local function startRunToBase()
	stopRunToBase()
	RunToBase.enabled = true
	local char = player.Character
	if not char then
		RunToBase.enabled = false
		return false
	end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChild("Humanoid")
	if not hrp or not hum then
		RunToBase.enabled = false
		return false
	end
	local basePos = getBasePosition()
	if not basePos then
		RunToBase.enabled = false
		return false
	end
	RunToBase.path = _G.Svc.PathfindingService:CreatePath({
		AgentRadius = 2,
		AgentHeight = 5,
		AgentCanJump = true,
		AgentJumpHeight = 10,
		AgentMaxSlope = 45,
	})
	local success, err = pcall(function()
		RunToBase.path:ComputeAsync(hrp.Position, basePos)
	end)
	if not success or RunToBase.path.Status ~= Enum.PathStatus.Success then
		hum:MoveTo(basePos)
		RunToBase.reachedConnection = hum.MoveToFinished:Connect(function()
			stopRunToBase()
		end)
		return true
	end
	RunToBase.waypoints = RunToBase.path:GetWaypoints()
	RunToBase.currentWaypointIndex = 2
	local function moveToNextWaypoint()
		if not RunToBase.enabled then return end
		if not RunToBase.waypoints then return end
		if RunToBase.currentWaypointIndex > #RunToBase.waypoints then
			stopRunToBase()
			return
		end
		local waypoint = RunToBase.waypoints[RunToBase.currentWaypointIndex]
		if waypoint.Action == Enum.PathWaypointAction.Jump then
			hum.Jump = true
		end
		hum:MoveTo(waypoint.Position)
	end
	moveToNextWaypoint()
	RunToBase.reachedConnection = hum.MoveToFinished:Connect(function(reached)
		if not RunToBase.enabled then return end
		RunToBase.currentWaypointIndex = RunToBase.currentWaypointIndex + 1
		moveToNextWaypoint()
	end)
	RunToBase.connection = task.spawn(function()
		while RunToBase.enabled do
			task.wait(3)
			if not RunToBase.enabled then break end
			local currentPos = hrp.Position
			local targetPos = getBasePosition()
			if not targetPos then
				stopRunToBase()
				break
			end
			local distance = (currentPos - targetPos).Magnitude
			if distance < 10 then
				stopRunToBase()
				break
			end
		end
	end)
	return true
end
local function toggleRunToBase()
	if RunToBase.enabled then
		stopRunToBase()
	else
		startRunToBase()
	end
	return RunToBase.enabled
end
local function createBeamToBase()
	local char = player.Character
	if not char then return false end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	local myBase = findMyBase()
	if not myBase then return false end
	local basePart = findBasePart(myBase)
	if not basePart then return false end
	BeamToBase.attach1 = hrp:FindFirstChild("BeamAttach_Player")
	if not BeamToBase.attach1 then
		BeamToBase.attach1 = Instance.new("Attachment")
		BeamToBase.attach1.Name = "BeamAttach_Player"
		BeamToBase.attach1.Parent = hrp
	end
	BeamToBase.attach2 = basePart:FindFirstChild("BeamAttach_Base")
	if not BeamToBase.attach2 then
		BeamToBase.attach2 = Instance.new("Attachment")
		BeamToBase.attach2.Name = "BeamAttach_Base"
		BeamToBase.attach2.Parent = basePart
	end
	BeamToBase.beam = hrp:FindFirstChild("BaseBeam")
	if not BeamToBase.beam then
		BeamToBase.beam = Instance.new("Beam")
		BeamToBase.beam.Name = "BaseBeam"
		BeamToBase.beam.Parent = hrp
	end
	BeamToBase.beam.Attachment0 = BeamToBase.attach1
	BeamToBase.beam.Attachment1 = BeamToBase.attach2
	BeamToBase.beam.FaceCamera = true
	BeamToBase.beam.LightEmission = 0
	BeamToBase.beam.Transparency = NumberSequence.new(0.2)
	BeamToBase.beam.Width0 = 0.5
	BeamToBase.beam.Width1 = 0.5
	BeamToBase.beam.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
	BeamToBase.beam.Segments = 1
	BeamToBase.beam.Enabled = true
	return true
end
local function destroyBeamToBase()
	if BeamToBase.beam then
		BeamToBase.beam:Destroy()
		BeamToBase.beam = nil
	end
	if BeamToBase.attach1 then
		BeamToBase.attach1:Destroy()
		BeamToBase.attach1 = nil
	end
	if BeamToBase.attach2 then
		BeamToBase.attach2:Destroy()
		BeamToBase.attach2 = nil
	end
	if BeamToBase.connection then
		BeamToBase.connection:Disconnect()
		BeamToBase.connection = nil
	end
end
local function startBeamToBase()
	if BeamToBase.enabled then return end
	BeamToBase.enabled = true
	createBeamToBase()
	BeamToBase.connection = player.CharacterAdded:Connect(function(char)
		task.wait(1)
		if BeamToBase.enabled then
			createBeamToBase()
		end
	end)
end
local function stopBeamToBase()
	BeamToBase.enabled = false
	destroyBeamToBase()
end
local WalkToBase = {
	active = false,
	connection = nil,
	forceWalkConn = nil,
	targetPos = nil,
	lastPathTime = 0,
	lastPos = nil,
	stuckCount = 0,
	currentWaypoints = nil,
	currentWaypointIndex = 1
}
local function getBaseFrontPosition()
	local myBase = findMyBase()
	if not myBase then return nil end
	local basePart = myBase:FindFirstChild("MainRootPart") or myBase.PrimaryPart or myBase:FindFirstChildWhichIsA("BasePart", true)
	if not basePart then return nil end
	local baseCFrame = basePart.CFrame
	local frontPos = baseCFrame.Position + baseCFrame.LookVector * 10
	frontPos = Vector3.new(frontPos.X, basePart.Position.Y, frontPos.Z)
	return frontPos, basePart.Position
end
local function computePath(startPos, endPos)
	local path = _G.Svc.PathfindingService:CreatePath({
		AgentRadius = 2,
		AgentHeight = 5,
		AgentCanJump = true,
		AgentCanClimb = true,
		WaypointSpacing = 4,
	})
	local success = pcall(function()
		path:ComputeAsync(startPos, endPos)
	end)
	if success and path.Status == Enum.PathStatus.Success then
		return path:GetWaypoints()
	end
	return nil
end
local function stopWalkToBase()
	if WalkToBase.connection then
		pcall(function() WalkToBase.connection:Disconnect() end)
		WalkToBase.connection = nil
	end
	if WalkToBase.forceWalkConn then
		pcall(function() WalkToBase.forceWalkConn:Disconnect() end)
		WalkToBase.forceWalkConn = nil
	end
	WalkToBase.active = false
	WalkToBase.targetPos = nil
	WalkToBase.lastPos = nil
	WalkToBase.stuckCount = 0
	WalkToBase.currentWaypoints = nil
	WalkToBase.currentWaypointIndex = 1
	local char = player.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			local hrp = char:FindFirstChild("HumanoidRootPart")
			if hrp then
				pcall(function() hum:MoveTo(hrp.Position) end)
			end
		end
	end
	if UI.walkBaseBtn then
		UI.walkBaseBtn.Text = "Walk to Base"
		UI.walkBaseBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	end
end
local function startWalkToBase()
	stopWalkToBase()
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then return end
	local targetPos = getBaseFrontPosition()
	if not targetPos then return end
	WalkToBase.targetPos = targetPos
	WalkToBase.active = true
	WalkToBase.lastPathTime = tick()
	WalkToBase.lastPos = hrp.Position
	WalkToBase.stuckCount = 0
	if UI.walkBaseBtn then
		UI.walkBaseBtn.Text = "Walking..."
		UI.walkBaseBtn.BackgroundColor3 = Color3.fromRGB(55, 110, 195)
	end
	local waypoints = computePath(hrp.Position, targetPos)
	if waypoints and #waypoints >= 2 then
		WalkToBase.currentWaypoints = waypoints
		WalkToBase.currentWaypointIndex = 2
		if waypoints[2].Action == Enum.PathWaypointAction.Jump then
			hum.Jump = true
		end
		hum:MoveTo(waypoints[2].Position)
	else
		hum:MoveTo(targetPos)
	end
	WalkToBase.connection = hum.MoveToFinished:Connect(function(reached)
		if not WalkToBase.active then return end
		local char = player.Character
		if not char then return end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then return end
		local targetPos = WalkToBase.targetPos
		if not targetPos then return end
		local distToTarget = (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(targetPos.X, 0, targetPos.Z)).Magnitude
		if distToTarget < 8 then
			stopWalkToBase()
			return
		end
		if WalkToBase.currentWaypoints then
			WalkToBase.currentWaypointIndex = WalkToBase.currentWaypointIndex + 1
			if WalkToBase.currentWaypointIndex <= #WalkToBase.currentWaypoints then
				local wp = WalkToBase.currentWaypoints[WalkToBase.currentWaypointIndex]
				if wp.Action == Enum.PathWaypointAction.Jump then
					hum.Jump = true
				end
				hum:MoveTo(wp.Position)
			else
				local newWaypoints = computePath(hrp.Position, targetPos)
				if newWaypoints and #newWaypoints >= 2 then
					WalkToBase.currentWaypoints = newWaypoints
					WalkToBase.currentWaypointIndex = 2
					if newWaypoints[2].Action == Enum.PathWaypointAction.Jump then
						hum.Jump = true
					end
					hum:MoveTo(newWaypoints[2].Position)
				else
					hum:MoveTo(targetPos)
				end
			end
		else
			hum:MoveTo(targetPos)
		end
	end)
	WalkToBase.forceWalkConn = RunService.Heartbeat:Connect(function()
		if not WalkToBase.active then return end
		local now = tick()
		if now - WalkToBase.lastPathTime < 2 then return end
		WalkToBase.lastPathTime = now
		local char = player.Character
		if not char then return end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then return end
		local currentPos = hrp.Position
		local targetPos = WalkToBase.targetPos
		if not targetPos then return end
		local distToTarget = (Vector3.new(currentPos.X, 0, currentPos.Z) - Vector3.new(targetPos.X, 0, targetPos.Z)).Magnitude
		if distToTarget < 8 then
			stopWalkToBase()
			return
		end
		local lastPos = WalkToBase.lastPos or currentPos
		local movedDist = (currentPos - lastPos).Magnitude
		if movedDist < 3 then
			WalkToBase.stuckCount = WalkToBase.stuckCount + 1
			if WalkToBase.stuckCount >= 2 then
				hum.Jump = true
				WalkToBase.stuckCount = 0
			end
			local newWaypoints = computePath(currentPos, targetPos)
			if newWaypoints and #newWaypoints >= 2 then
				WalkToBase.currentWaypoints = newWaypoints
				WalkToBase.currentWaypointIndex = 2
				if newWaypoints[2].Action == Enum.PathWaypointAction.Jump then
					hum.Jump = true
				end
				hum:MoveTo(newWaypoints[2].Position)
			else
				hum:MoveTo(targetPos)
			end
		else
			WalkToBase.stuckCount = 0
		end
		WalkToBase.lastPos = currentPos
	end)
	task.delay(180, function()
		if WalkToBase.active then
			stopWalkToBase()
		end
	end)
end
local function toggleWalkToBase()
	if WalkToBase.active then
		stopWalkToBase()
	else
		startWalkToBase()
	end
end
State.toggleWalkToBase = toggleWalkToBase
State.startWalkToBase = startWalkToBase
State.stopWalkToBase = stopWalkToBase
local AutoUnlock = {
	enabled = false,
	connection = nil,
	lastCheck = 0,
	wasStealingBefore = false
}
local function getPlayerFloor()
	local char = player.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	local y = hrp.Position.Y
	if y < 10 then
		return 1
	elseif y < 26 then
		return 2
	else
		return 3
	end
end
local function startAutoUnlock()
	if AutoUnlock.enabled then return end
	AutoUnlock.enabled = true
	AutoUnlock.wasStealingBefore = player:GetAttribute("Stealing") == true
	AutoUnlock.connection = RunService.Heartbeat:Connect(function()
		if not AutoUnlock.enabled or not config.autoUnlockEnabled then return end
		local now = tick()
		if now - AutoUnlock.lastCheck < 0.05 then return end
		AutoUnlock.lastCheck = now
		local isCurrentlyStealing = player:GetAttribute("Stealing") == true
		if isCurrentlyStealing and not AutoUnlock.wasStealingBefore then
			local floor = getPlayerFloor()
			if floor then
				local floorBtn = UI["floor" .. floor .. "Btn"]
				if floorBtn then
					floorBtn.Text = "..."
				end
				local success = State.unlockFloor(floor)
				if floorBtn then
					floorBtn.Text = success and "OK" or "X"
					task.delay(0.5, function()
						if floorBtn then floorBtn.Text = tostring(floor) end
					end)
				end
			end
			task.spawn(function()
				task.wait(0.1)
				if State.startWalkToBase then
					State.startWalkToBase()
				end
			end)
		end
		AutoUnlock.wasStealingBefore = isCurrentlyStealing
	end)
end
local function stopAutoUnlock()
	AutoUnlock.enabled = false
	if AutoUnlock.connection then
		pcall(function() AutoUnlock.connection:Disconnect() end)
		AutoUnlock.connection = nil
	end
	AutoUnlock.wasStealingBefore = false
end
local function toggleAutoUnlock()
	if AutoUnlock.enabled then
		stopAutoUnlock()
		config.autoUnlockEnabled = false
	else
		startAutoUnlock()
		config.autoUnlockEnabled = true
	end
	if UI.toggles.autoUnlockToggle then
		setToggle(UI.toggles.autoUnlockToggle, config.autoUnlockEnabled)
	end
	saveConfig()
end
State.startAutoUnlock = startAutoUnlock
State.stopAutoUnlock = stopAutoUnlock
State.toggleAutoUnlock = toggleAutoUnlock
local function toggleInfiniteJump()
	config.infiniteJumpEnabled = not config.infiniteJumpEnabled
	setToggle(UI.toggles.infJumpToggle, config.infiniteJumpEnabled)
	saveConfig()
end
local function toggleAntiRagdoll()
	if AntiRagdoll.enabled then
		State.stopAntiRagdoll()
		config.antiRagdollEnabled = false
	else
		State.startAntiRagdoll()
		config.antiRagdollEnabled = true
	end
	setToggle(UI.toggles.antiRagdollToggle, config.antiRagdollEnabled)
	saveConfig()
end
local infJumpHolding = false
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.Space and config.infiniteJumpEnabled then
		infJumpHolding = true
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.Space then
		infJumpHolding = false
	end
end)
RunService.Heartbeat:Connect(function()
	if infJumpHolding and config.infiniteJumpEnabled then
		local char = player.Character
		if char then
			local hrp = char:FindFirstChild("HumanoidRootPart")
			local hum = char:FindFirstChild("Humanoid")
			if hrp and hum and hum:GetState() ~= Enum.HumanoidStateType.Dead then
				hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, 50, hrp.AssemblyLinearVelocity.Z)
			end
		end
	end
end)
State.grappleKeys = { W = false, A = false, S = false, D = false }
local function getGrappleMovementDirection()
	local character = player.Character
	if not character then return Vector3.zero end
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then return Vector3.zero end
	local camera = Workspace.CurrentCamera
	local cameraCFrame = camera.CFrame
	local forward = cameraCFrame.LookVector
	local right = cameraCFrame.RightVector
	forward = Vector3.new(forward.X, 0, forward.Z).Unit
	right = Vector3.new(right.X, 0, right.Z).Unit
	local moveDirection = Vector3.zero
	if State.grappleKeys.W then
		moveDirection = moveDirection + forward
	end
	if State.grappleKeys.S then
		moveDirection = moveDirection - forward
	end
	if State.grappleKeys.D then
		moveDirection = moveDirection + right
	end
	if State.grappleKeys.A then
		moveDirection = moveDirection - right
	end
	if moveDirection.Magnitude > 0 then
		moveDirection = moveDirection.Unit
	end
	return moveDirection
end
local function startGrapple()
	if SmartManager and not SmartManager.canRun("grapple") then return end
	if SmartManager then SmartManager.onGrappleStart() end
	
	State.grappleEnabled = true

	pcall(function()
		if State.grappleConnection then State.grappleConnection:Disconnect() end
	end)

	pcall(function()
		if State.grappleKeyConnection then State.grappleKeyConnection:Disconnect() end
	end)
	pcall(function()
		if State.grappleKeyEndConnection then State.grappleKeyEndConnection:Disconnect() end
	end)
	
	pcall(function()
		local char = player.Character
		if char then
			local hum = char:FindFirstChildOfClass("Humanoid")
			local carpet = player.Backpack:FindFirstChild("Flying Carpet")
			if hum and carpet then
				hum:EquipTool(carpet)
			end
		end
	end)
	
	State.grappleKeys.W = UserInputService:IsKeyDown(Enum.KeyCode.W)
	State.grappleKeys.A = UserInputService:IsKeyDown(Enum.KeyCode.A)
	State.grappleKeys.S = UserInputService:IsKeyDown(Enum.KeyCode.S)
	State.grappleKeys.D = UserInputService:IsKeyDown(Enum.KeyCode.D)
	State.grappleKeyConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then return end
		if not State.grappleEnabled then return end
		if input.KeyCode == Enum.KeyCode.W then State.grappleKeys.W = true
		elseif input.KeyCode == Enum.KeyCode.A then State.grappleKeys.A = true
		elseif input.KeyCode == Enum.KeyCode.S then State.grappleKeys.S = true
		elseif input.KeyCode == Enum.KeyCode.D then State.grappleKeys.D = true
		end
	end)
	State.grappleKeyEndConnection = UserInputService.InputEnded:Connect(function(input, gameProcessed)
		if input.KeyCode == Enum.KeyCode.W then State.grappleKeys.W = false
		elseif input.KeyCode == Enum.KeyCode.A then State.grappleKeys.A = false
		elseif input.KeyCode == Enum.KeyCode.S then State.grappleKeys.S = false
		elseif input.KeyCode == Enum.KeyCode.D then State.grappleKeys.D = false
		end
	end)
	State.grappleConnection = RunService.Heartbeat:Connect(function()
		if not State.grappleEnabled then return end
		local char = player.Character
		if not char then return end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then return end
		-- Re-equip carpet if it got unequipped
		if not char:FindFirstChild("Flying Carpet") then
			local carpet = player.Backpack:FindFirstChild("Flying Carpet")
			if carpet then
				hum:EquipTool(carpet)
			end
		end
		local moveDirection = getGrappleMovementDirection()
		if moveDirection.Magnitude > 0 then
			local velocity = moveDirection * config.grappleSpeed
			hrp.AssemblyLinearVelocity = Vector3.new(velocity.X, hrp.AssemblyLinearVelocity.Y, velocity.Z)
		else
			-- Kill horizontal momentum instantly (no ice sliding)
			hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
		end
	end)

end
local function stopGrapple()
	State.grappleEnabled = false
	if State.grappleConnection then State.grappleConnection:Disconnect() State.grappleConnection = nil end

	if State.grappleKeyConnection then State.grappleKeyConnection:Disconnect() State.grappleKeyConnection = nil end
	if State.grappleKeyEndConnection then State.grappleKeyEndConnection:Disconnect() State.grappleKeyEndConnection = nil end
	State.grappleKeys.W = false
	State.grappleKeys.A = false
	State.grappleKeys.S = false
	State.grappleKeys.D = false
	local char = player.Character
	if char then
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		-- Unequip carpet
		local carpet = char:FindFirstChild("Flying Carpet")
		if carpet then carpet.Parent = player.Backpack end
	end
	if SmartManager then SmartManager.onGrappleEnd() end
end
local function toggleGrapple()
	if State.grappleEnabled then
		stopGrapple()
	else
		startGrapple()
	end
	config.grappleEnabled = State.grappleEnabled
	if UI.toggles and UI.toggles.grappleToggle then
		pcall(function() setToggle(UI.toggles.grappleToggle, State.grappleEnabled) end)
	end
	saveConfig()
end
local QC_RAYCAST_SPAM_DURATION = 3
local QC_RAYCAST_CHECK_INTERVAL = 0.01
local QC_LOWER_FLOOR_THRESHOLD = 10
local QC_MID_FLOOR_THRESHOLD = 26
local QC_LOWER_FLOOR_Y = 1.5 -- brainrot Y (3) + 1.5 studs
local QC_MID_FLOOR_Y = 15
local QC_UPPER_FLOOR_Y = 21
local QC_UPPER_FLOOR_HOLD_Y = 23
local QC_Y_OFFSET = 0
local qcAnimalsCache = {}
local qcPlotChannels = {}
local qcLastAnimalData = {}
local function qcIsMyBaseAnimal(animalData)
	if not animalData or not animalData.plot then return false end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return false end
	local plot = plots:FindFirstChild(animalData.plot)
	if not plot then return false end
	local Synchronizer = require(ReplicatedStorage:FindFirstChild("Packages"):WaitForChild("Synchronizer", 3))
	local channel = Synchronizer:Get(plot.Name)
	if channel then
		local owner = channel:Get("Owner")
		if owner then
			if typeof(owner) == "Instance" and owner:IsA("Player") then
				return owner.UserId == player.UserId
			elseif typeof(owner) == "table" and owner.UserId then
				return owner.UserId == player.UserId
			end
		end
	end
	return false
end
local function qcGetAnimalHash(animalList)
	if not animalList then return "" end
	local hash = ""
	for slot, data in pairs(animalList) do
		if type(data) == "table" then
			hash = hash .. tostring(slot) .. tostring(data.Index) .. tostring(data.Mutation)
		end
	end
	return hash
end
local function qcScanSinglePlot(plot)
	pcall(function()
		local Synchronizer = require(ReplicatedStorage:FindFirstChild("Packages"):WaitForChild("Synchronizer", 3))
		local AnimalsData = require(ReplicatedStorage:FindFirstChild("Datas"):WaitForChild("Animals", 3))
		local AnimalsShared = require(ReplicatedStorage:FindFirstChild("Shared"):WaitForChild("Animals", 3))
		local NumberUtils = require(ReplicatedStorage:FindFirstChild("Utils"):WaitForChild("NumberUtils", 3))
		local plotUID = plot.Name
		local channel = Synchronizer:Get(plotUID)
		if not channel then return end
		local animalList = channel:Get("AnimalList")
		local currentHash = qcGetAnimalHash(animalList)
		if qcLastAnimalData[plotUID] == currentHash then return end
		qcLastAnimalData[plotUID] = currentHash
		for i = #qcAnimalsCache, 1, -1 do
			if qcAnimalsCache[i].plot == plot.Name then
				table.remove(qcAnimalsCache, i)
			end
		end
		local owner = channel:Get("Owner")
		if not owner or not Players:FindFirstChild(owner.Name) then return end
		local ownerName = owner and owner.Name or "Unknown"
		if not animalList then return end
		for slot, animalData in pairs(animalList) do
			if type(animalData) == "table" then
				local animalName = animalData.Index
				local animalInfo = AnimalsData[animalName]
				if not animalInfo then continue end
				local genValue = AnimalsShared:GetGeneration(animalName, animalData.Mutation, animalData.Traits, nil)
				local genText = "$" .. NumberUtils:ToString(genValue) .. "/s"
				table.insert(qcAnimalsCache, {
					name = animalInfo.DisplayName or animalName,
					genText = genText,
					genValue = genValue,
					owner = ownerName,
					plot = plot.Name,
					slot = tostring(slot),
				})
			end
		end
		table.sort(qcAnimalsCache, function(a, b) return a.genValue > b.genValue end)
	end)
end
local function qcSetupPlotListener(plot)
	if qcPlotChannels[plot.Name] then return end
	qcPlotChannels[plot.Name] = true
	qcScanSinglePlot(plot)
end

State.HitBrainrot = HitBrainrot
State.QC_LOWER_FLOOR_THRESHOLD = QC_LOWER_FLOOR_THRESHOLD
State.QC_MID_FLOOR_THRESHOLD = QC_MID_FLOOR_THRESHOLD
State.QC_MID_FLOOR_Y = QC_MID_FLOOR_Y
State.QC_RAYCAST_CHECK_INTERVAL = QC_RAYCAST_CHECK_INTERVAL
State.QC_RAYCAST_SPAM_DURATION = QC_RAYCAST_SPAM_DURATION
State.QC_UPPER_FLOOR_HOLD_Y = QC_UPPER_FLOOR_HOLD_Y
State.QC_UPPER_FLOOR_Y = QC_UPPER_FLOOR_Y
State.QC_Y_OFFSET = QC_Y_OFFSET
State.qcAnimalsCache = qcAnimalsCache
State.qcIsMyBaseAnimal = qcIsMyBaseAnimal
State.qcScanSinglePlot = qcScanSinglePlot
State.qcSetupPlotListener = qcSetupPlotListener
State.startBeamToBase = startBeamToBase
State.startGrapple = startGrapple
State.startHitBrainrot = startHitBrainrot
State.startPlotTransparency = startPlotTransparency
State.startRunToBase = startRunToBase
State.stopBeamToBase = stopBeamToBase
State.stopGrapple = stopGrapple
State.stopHitBrainrot = stopHitBrainrot
State.stopPlotTransparency = stopPlotTransparency
State.stopRunToBase = stopRunToBase
State.toggleAntiRagdoll = toggleAntiRagdoll
State.toggleGrapple = toggleGrapple
State.toggleInfiniteJump = toggleInfiniteJump
State.toggleRunToBase = toggleRunToBase
State.unlockFloor = unlockFloor
end -- do/end scope block

do -- scope block to reduce local register count
local FlightHold = State.FlightHold
local HitBrainrot = State.HitBrainrot
local QC_LOWER_FLOOR_THRESHOLD = State.QC_LOWER_FLOOR_THRESHOLD
local QC_MID_FLOOR_THRESHOLD = State.QC_MID_FLOOR_THRESHOLD
local QC_MID_FLOOR_Y = State.QC_MID_FLOOR_Y
local QC_RAYCAST_CHECK_INTERVAL = State.QC_RAYCAST_CHECK_INTERVAL
local QC_RAYCAST_SPAM_DURATION = State.QC_RAYCAST_SPAM_DURATION
local QC_UPPER_FLOOR_HOLD_Y = State.QC_UPPER_FLOOR_HOLD_Y
local QC_UPPER_FLOOR_Y = State.QC_UPPER_FLOOR_Y
local QC_Y_OFFSET = State.QC_Y_OFFSET
local debris = State.debris
local getCFrameFacingHitbox = State.getCFrameFacingHitbox
local getTeleportY = State.getTeleportY
local getTopStealTargets = State.getTopStealTargets
local isInsideBaseBoundaryXZ = State.isInsideBaseBoundaryXZ
local qcAnimalsCache = State.qcAnimalsCache
local qcIsMyBaseAnimal = State.qcIsMyBaseAnimal
local qcScanSinglePlot = State.qcScanSinglePlot
local qcSetupPlotListener = State.qcSetupPlotListener
local startAntiBeeDisc = State.startAntiBeeDisc
local startBeamToBase = State.startBeamToBase
local startGrapple = State.startGrapple
local startHitBrainrot = State.startHitBrainrot
local startPlotTransparency = State.startPlotTransparency
local startRunToBase = State.startRunToBase
local startServerFullClear = State.startServerFullClear
local stopAntiBeeDisc = State.stopAntiBeeDisc
local stopBeamToBase = State.stopBeamToBase
local stopGrapple = State.stopGrapple
local stopHitBrainrot = State.stopHitBrainrot
local stopPlotTransparency = State.stopPlotTransparency
local stopRunToBase = State.stopRunToBase
local stopServerFullClear = State.stopServerFullClear
local toggleAntiRagdoll = State.toggleAntiRagdoll
local toggleGrapple = State.toggleGrapple
local toggleInfiniteJump = State.toggleInfiniteJump
local toggleRunToBase = State.toggleRunToBase
local unlockFloor = State.unlockFloor

local function qcInitializePlotScanner()
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return end
	for _, plot in ipairs(plots:GetChildren()) do
		qcSetupPlotListener(plot)
	end
	plots.ChildAdded:Connect(function(plot)
		task.wait(0.5)
		qcSetupPlotListener(plot)
	end)
end
local function qcFindPetModel(animalData)
	if not animalData then return nil end
	local plots = Workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local plot = plots:FindFirstChild(animalData.plot)
	if not plot then return nil end
	local podiums = plot:FindFirstChild("AnimalPodiums")
	if podiums then
		local podium = podiums:FindFirstChild(animalData.slot)
		if podium then
			for _, desc in ipairs(podium:GetDescendants()) do
				if desc:IsA("Model") and desc.Name ~= "Claim" and desc.Name ~= "Base" and desc.Name ~= "Decorations" then
					local meshCount = 0
					for _, child in ipairs(desc:GetDescendants()) do
						if child:IsA("MeshPart") then meshCount = meshCount + 1 end
					end
					if meshCount > 0 then return desc end
				end
			end
		end
	end
	return nil
end
local function qcGetHighestMPSPet()
	local plots = Workspace:FindFirstChild("Plots")
	if plots then
		for _, plot in ipairs(plots:GetChildren()) do
			qcScanSinglePlot(plot)
		end
	end
	for _, animalData in ipairs(qcAnimalsCache) do
		if not qcIsMyBaseAnimal(animalData) then
			return animalData
		end
	end
	return nil
end
local function qcGetHighestPetPosition()
	local animalData = qcGetHighestMPSPet()
	if not animalData then return nil end
	local petModel = qcFindPetModel(animalData)
	if petModel and petModel:IsA("Model") then
		local cf = petModel:GetBoundingBox()
		return cf.Position
	end
	local plots = Workspace:FindFirstChild("Plots")
	if plots then
		local plot = plots:FindFirstChild(animalData.plot)
		if plot then
			local podiums = plot:FindFirstChild("AnimalPodiums")
			if podiums then
				local podium = podiums:FindFirstChild(animalData.slot)
				if podium then
					return podium:GetPivot().Position
				end
			end
		end
	end
	return nil
end
local function qcBuildRaycastFilter()
	local filterList = {}
	local char = player.Character
	if char then table.insert(filterList, char) end
	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		if otherPlayer.Character then table.insert(filterList, otherPlayer.Character) end
	end
	local debris = Workspace:FindFirstChild("Debris")
	if debris then table.insert(filterList, debris) end
	local animals = Workspace:FindFirstChild("Animals")
	if animals then table.insert(filterList, animals) end
	return filterList
end
local function qcHasLineOfSight(fromPos, toPos)
	local direction = toPos - fromPos
	local distance = direction.Magnitude
	if distance < 1 then return true end
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.FilterDescendantsInstances = qcBuildRaycastFilter()
	local result = Workspace:Raycast(fromPos, direction.Unit * distance, rayParams)
	if not result then return true end
	if (result.Position - toPos).Magnitude < 3 then return true end
	return false
end
local function qcGetTeleportY(petY)
	local baseY
	if petY < QC_LOWER_FLOOR_THRESHOLD then
		return petY + 1.5 -- target Y + 1.5 studs
	elseif petY < QC_MID_FLOOR_THRESHOLD then
		baseY = QC_MID_FLOOR_Y
	else
		baseY = QC_UPPER_FLOOR_Y
	end
	return baseY - QC_Y_OFFSET
end
local function qcIsUpperFloor(petY)
	return petY >= QC_MID_FLOOR_THRESHOLD
end
local function qcTeleportToPet()
	local char = player.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	local petPos = qcGetHighestPetPosition()
	if not petPos then return nil end
	-- Get plot for hitbox facing
	local qcAnimal = qcGetHighestMPSPet()
	local qcPlot = nil
	if qcAnimal then
		local plots = Workspace:FindFirstChild("Plots")
		if plots then qcPlot = plots:FindFirstChild(qcAnimal.plot) end
	end
	local teleportY = qcGetTeleportY(petPos.Y)
	local teleportPosition = Vector3.new(petPos.X, teleportY, petPos.Z)
	local isUpper = qcIsUpperFloor(petPos.Y)
	if isUpper then
		hrp.CFrame = getCFrameFacingHitbox(teleportPosition, qcPlot)
		task.wait(0.1)
		local holdPosition = Vector3.new(petPos.X, QC_UPPER_FLOOR_HOLD_Y, petPos.Z)
		if _G.AutoStealCreateFlightHold then
			_G.AutoStealCreateFlightHold(holdPosition)
		end
		return true
	end
	local startTime = tick()
	while tick() - startTime < QC_RAYCAST_SPAM_DURATION do
		local playerPos = hrp.Position
		if qcHasLineOfSight(playerPos, teleportPosition) then
			hrp.CFrame = getCFrameFacingHitbox(teleportPosition, qcPlot)
			return true
		end
		task.wait(QC_RAYCAST_CHECK_INTERVAL)
	end
	hrp.CFrame = getCFrameFacingHitbox(teleportPosition, qcPlot)
	return false
end
local function useQuantumCloner()
	if SmartManager then SmartManager.onClonerStart() end

	local RAYCAST_SPAM_DURATION = 3
	local RAYCAST_CHECK_INTERVAL = 0.01
	local LOWER_FLOOR_THRESHOLD = 10
	local MID_FLOOR_THRESHOLD = 26
	local LOWER_FLOOR_Y = 1.5 -- brainrot Y (3) + 1.5 studs
	local MID_FLOOR_Y = 15
	local UPPER_FLOOR_Y = 21
	local UPPER_FLOOR_HOLD_Y = 23
	local Y_OFFSET = 0
	local flightHoldEnabled = false
	local currentBP = nil
	local function destroyFlightHold()
		if currentBP and currentBP.Parent then
			currentBP:Destroy()
			currentBP = nil
		end
		local ch = player.Character
		if ch and ch.PrimaryPart then
			local bp = ch.PrimaryPart:FindFirstChild("FlightHold")
			if bp then bp:Destroy() end
		end
		flightHoldEnabled = false
	end
	local function createFlightHold(targetPosition)
		local ch = player.Character
		if not ch or not ch.PrimaryPart then return end

		if not isInsideBaseBoundaryXZ(ch.PrimaryPart.Position) then
			return
		end

		destroyFlightHold()
		currentBP = Instance.new("BodyPosition")
		currentBP.Name = "FlightHold"
		currentBP.P = 10000
		currentBP.D = 500
		currentBP.MaxForce = Vector3.new(6000, 40000, 6000)
		currentBP.Position = targetPosition
		currentBP.Parent = ch.PrimaryPart
		flightHoldEnabled = true
		if _G.showFlightHoldStop then
			_G.showFlightHoldStop(function()
				destroyFlightHold()
			end)
		end
		task.spawn(function()
			while flightHoldEnabled do
				task.wait(0.1)
				if player:GetAttribute("Stealing") == true then
					destroyFlightHold()
					if _G.hideFlightHoldStop then _G.hideFlightHoldStop() end
					break
				end
			end
			if _G.hideFlightHoldStop then _G.hideFlightHoldStop() end
		end)
	end
	local function buildRaycastFilter()
		local filterList = {}
		local ch = player.Character
		if ch then table.insert(filterList, ch) end
		for _, otherPlayer in ipairs(Players:GetPlayers()) do
			if otherPlayer.Character then
				table.insert(filterList, otherPlayer.Character)
			end
		end
		local debris = Workspace:FindFirstChild("Debris")
		if debris then table.insert(filterList, debris) end
		local animals = Workspace:FindFirstChild("Animals")
		if animals then table.insert(filterList, animals) end
		local plots = Workspace:FindFirstChild("Plots")
		if plots then
			for _, plot in ipairs(plots:GetChildren()) do
				if plot:IsA("Model") then
					for _, child in ipairs(plot:GetChildren()) do
						if child:IsA("Model") and not child.Name:match("^[A-Za-z]+Panel$") and
						   child.Name ~= "CashPad" and child.Name ~= "FriendPanel" and
						   child.Name ~= "AnimalPodiums" then
							table.insert(filterList, child)
						end
					end
				end
			end
		end
		return filterList
	end
	local function hasLineOfSight(fromPos, toPos)
		local direction = toPos - fromPos
		local distance = direction.Magnitude
		if distance < 1 then return true end
		local rayParams = RaycastParams.new()
		rayParams.FilterType = Enum.RaycastFilterType.Exclude
		rayParams.FilterDescendantsInstances = buildRaycastFilter()
		local result = Workspace:Raycast(fromPos, direction.Unit * distance, rayParams)
		if not result then return true end
		local hitDistance = (result.Position - toPos).Magnitude
		if hitDistance < 3 then return true end
		return false
	end
	local function getTeleportY(petY)
		if petY < LOWER_FLOOR_THRESHOLD then
			return (petY + 1.5) - Y_OFFSET -- target Y + 1.5 studs
		elseif petY < MID_FLOOR_THRESHOLD then
			return MID_FLOOR_Y - Y_OFFSET
		else
			return UPPER_FLOOR_Y - Y_OFFSET
		end
	end
	local function isUpperFloor(petY)
		return petY >= MID_FLOOR_THRESHOLD
	end
	local function destroyAllClones()
		local count = 0
		for _, object in pairs(Workspace:GetDescendants()) do
			if object.Name:match("_Clone") then
				pcall(function()
					object:Destroy()
					count = count + 1
				end)
			end
		end
		return count
	end
	local function startCloneDestroyer(duration)
		task.spawn(function()
			local endTime = tick() + duration
			while tick() < endTime do
				destroyAllClones()
				task.wait(0.1)
			end
		end)
	end
	local function getHighestPetPosition()
		local animalData = qcGetHighestMPSPet()
		if not animalData then return nil end
		local petModel = qcFindPetModel(animalData)
		if petModel and petModel:IsA("Model") then
			local cf = petModel:GetBoundingBox()
			return cf.Position
		end
		local plots = Workspace:FindFirstChild("Plots")
		if plots then
			local plot = plots:FindFirstChild(animalData.plot)
			if plot then
				local podiums = plot:FindFirstChild("AnimalPodiums")
				if podiums then
					local podium = podiums:FindFirstChild(animalData.slot)
					if podium then
						return podium:GetPivot().Position
					end
				end
			end
		end
		return nil
	end

	destroyAllClones()

	local char = player.Character
	if not char then return end
	local humObj = char:FindFirstChildOfClass("Humanoid")
	if not humObj then return end

	-- Force grounded state
	pcall(function() humObj:ChangeState(Enum.HumanoidStateType.Landed) end)
	task.wait(0.03)
	pcall(function() humObj:ChangeState(Enum.HumanoidStateType.Running) end)
	task.wait(0.07)

	-- Equip cloner
	local toolsToMove = {}
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") then table.insert(toolsToMove, child) end
	end
	for _, tool in ipairs(toolsToMove) do
		tool.Parent = player.Backpack
	end
	if #toolsToMove > 0 then task.wait(0.1) end

	local cloner = player.Backpack:FindFirstChild("Quantum Cloner")
	if not cloner then return end

	humObj:EquipTool(cloner)
	task.wait(0.15)

	-- Fallback: direct parent if EquipTool failed
	if not char:FindFirstChild("Quantum Cloner") then
		cloner = player.Backpack:FindFirstChild("Quantum Cloner")
		if cloner then cloner.Parent = char; task.wait(0.15) end
	end

	-- No direct remotes (obfuscated) - use game's own script handlers
	local clonerInChar = char:FindFirstChild("Quantum Cloner")
	if clonerInChar then
		-- Fire UseItem through game's own QuantumClonerScript
		pcall(function()
			if firesignal then firesignal(clonerInChar.Activated) end
		end)
		pcall(function() clonerInChar:Activate() end)

		-- Wait for clone, then fire OnTeleport through GUI button
		task.wait(0.5)
		pcall(function()
			local tpBtn = player.PlayerGui:FindFirstChild("ToolsFrames")
			tpBtn = tpBtn and tpBtn:FindFirstChild("QuantumCloner")
			tpBtn = tpBtn and tpBtn:FindFirstChild("TeleportToClone")
			if tpBtn then
				if firesignal then firesignal(tpBtn.MouseButton1Up) end
				if fireclick then fireclick(tpBtn) end
			end
		end)
		task.wait(0.3)

		local clonerTool = char:FindFirstChild("Quantum Cloner")
		if clonerTool then clonerTool.Parent = player.Backpack end
		local ftName = config.tpFlightItem == "Carpet" and "Flying Carpet" or config.tpFlightItem == "Sleigh" and "Santa's Sleigh" or "Witch's Broom"
		local ft = player.Backpack:FindFirstChild(ftName)
		if ft then ft.Parent = char end
	end

	startCloneDestroyer(1)

	if SmartManager then SmartManager.onClonerEnd() end
end
task.spawn(function()
	task.wait(2)
	qcInitializePlotScanner()
end)
State.toggleAntiRagdoll = toggleAntiRagdoll
State.startServerFullClear = startServerFullClear
State.stopServerFullClear = stopServerFullClear
State.startAntiBeeDisc = startAntiBeeDisc
State.stopAntiBeeDisc = stopAntiBeeDisc
State.startTurretDestroyer = startAntiSentry
State.stopTurretDestroyer = stopAntiSentry
State.startHitBrainrot = startHitBrainrot
State.stopHitBrainrot = stopHitBrainrot
State.unlockFloor = unlockFloor
State.startPlotTransparency = startPlotTransparency
State.stopPlotTransparency = stopPlotTransparency
State.startBeamToBase = startBeamToBase
State.stopBeamToBase = stopBeamToBase
State.startRunToBase = startRunToBase
State.stopRunToBase = stopRunToBase
State.toggleRunToBase = toggleRunToBase
State.startWalkToBase = startWalkToBase
State.stopWalkToBase = stopWalkToBase
State.toggleWalkToBase = toggleWalkToBase
State.toggleInfiniteJump = toggleInfiniteJump
State.toggleGrapple = toggleGrapple
State.startGrapple = startGrapple
State.stopGrapple = stopGrapple
State.useQuantumCloner = useQuantumCloner
State.qcTeleportToPet = qcTeleportToPet
State.HitBrainrot = HitBrainrot
local autoAPConnection = nil
local autoAPCooldowns = {}
local autoAPPlayerCycle = {}
local autoAPLastStealState = {}
local autoAPCycleOrder = {"ragdoll", "rocket", "balloon"}
local autoAPCycleCooldowns = {ragdoll = 30, rocket = 120, balloon = 30}
local function getBaseOwnerName()
	if config.autoStealTarget and config.stealTargetName and config.stealTargetName ~= "" then
		return config.stealTargetName
	end
	if _G.S1 and _G.S1.allAnimalsCache then
		for _, animalData in ipairs(_G.S1.allAnimalsCache) do
			if animalData.owner and animalData.owner ~= player.Name then
				local ownerPlayer = Players:FindFirstChild(animalData.owner)
				if ownerPlayer then
					return animalData.owner
				end
			end
		end
	end
	return nil
end
local function isPlayerHoldingPet(targetPlayer)
	if not targetPlayer then return false end
	return targetPlayer:GetAttribute("Stealing") == true
end
local function getNextCommand(targetName)
	if not autoAPPlayerCycle[targetName] then
		autoAPPlayerCycle[targetName] = 1
	end
	return autoAPCycleOrder[autoAPPlayerCycle[targetName]] or "ragdoll"
end
local function advanceCommandCycle(targetName)
	if not autoAPPlayerCycle[targetName] then
		autoAPPlayerCycle[targetName] = 1
	end
	autoAPPlayerCycle[targetName] = autoAPPlayerCycle[targetName] + 1
	if autoAPPlayerCycle[targetName] > #autoAPCycleOrder then
		autoAPPlayerCycle[targetName] = 1
	end
end
local function executeAutoAP(targetName, cmd)
	local now = tick()
	local cooldownKey = targetName .. "_" .. cmd
	local cooldownTime = autoAPCycleCooldowns[cmd] or 30
	if autoAPCooldowns[cooldownKey] and (now - autoAPCooldowns[cooldownKey]) < cooldownTime then
		return false
	end
	-- Also check admin panel global cooldown
	if UI.adminPanel and UI.adminPanel.isOnCooldown and UI.adminPanel.isOnCooldown(cmd) then
		return false
	end
	if UI.adminPanel and UI.adminPanel.findRemote then
		local remote = UI.adminPanel.findRemote()
		if remote then
			local targetPlayer = Players:FindFirstChild(targetName)
			if targetPlayer then
				pcall(function()
					UI.adminPanel.executeCmd(targetPlayer, cmd)
				end)
				autoAPCooldowns[cooldownKey] = now
				if UI.adminPanel.lastUse then
					UI.adminPanel.lastUse[cmd] = now
				end
				return true
			end
		end
	end
	return false
end
local function startAutoAPBaseOwner()
	if autoAPConnection then
		autoAPConnection:Disconnect()
		autoAPConnection = nil
	end
	local lastAutoAPCheck = 0
	autoAPConnection = RunService.Heartbeat:Connect(function()
		if not config.autoAPBaseOwner then return end
		local now = tick()
		if now - lastAutoAPCheck < 0.1 then return end -- Throttle to 10 FPS
		lastAutoAPCheck = now
		
		local baseOwnerName = getBaseOwnerName()
		if not baseOwnerName then return end
		local baseOwnerPlayer = Players:FindFirstChild(baseOwnerName)
		if not baseOwnerPlayer then return end
		local currentlySteal = isPlayerHoldingPet(baseOwnerPlayer)
		local wasStealingBefore = autoAPLastStealState[baseOwnerName] or false
		if currentlySteal and not wasStealingBefore then
			local cmd = getNextCommand(baseOwnerName)
			local success = executeAutoAP(baseOwnerName, cmd)
			if success then
				advanceCommandCycle(baseOwnerName)
			end
		end
		autoAPLastStealState[baseOwnerName] = currentlySteal
	end)
end
local function stopAutoAPBaseOwner()
	if autoAPConnection then
		autoAPConnection:Disconnect()
		autoAPConnection = nil
	end
end
State.startAutoAPBaseOwner = startAutoAPBaseOwner
State.stopAutoAPBaseOwner = stopAutoAPBaseOwner
end

do
	local ClickToAP = {
		enabled = false,
		cursorRange = 15,
		highlights = {},
		connection = nil,
		clickConnection = nil,
		currentTarget = nil,
		commandIndex = 1,
	}

	local allCommandsFull = {"jail", "ragdoll", "rocket", "balloon", "jumpscare", "morph", "inverse", "nightvision", "tiny"}
	local allCommandsNoRagdoll = {"jail", "rocket", "balloon", "jumpscare", "morph", "inverse", "nightvision", "tiny"}
	
	local function getActiveCommands()
		return allCommandsFull
	end

	local function executeOneCommand(targetPlayer)
		if not targetPlayer then return end

		task.spawn(function()
			-- Cycle through commands - each click uses next command
			local allCommands = getActiveCommands()
			-- Reset index if it's out of bounds for current command list
			if ClickToAP.commandIndex > #allCommands then
				ClickToAP.commandIndex = 1
			end
			local cmd = allCommands[ClickToAP.commandIndex]
			ClickToAP.commandIndex = ClickToAP.commandIndex + 1
			if ClickToAP.commandIndex > #allCommands then
				ClickToAP.commandIndex = 1
			end
			
			if UI.adminPanel and UI.adminPanel.executeCmd then
				pcall(function()
					UI.adminPanel.executeCmd(targetPlayer, cmd)
				end)
			else
				-- Check cooldown first
				if UI.adminPanel and UI.adminPanel.isOnCooldown and UI.adminPanel.isOnCooldown(cmd) then
					return
				end
				if UI.adminPanel and UI.adminPanel.executeCmd then
					pcall(function()
						UI.adminPanel.executeCmd(targetPlayer, cmd)
					end)
				end
			end
		end)
	end

	local function setHighlight(targetPlayer, show)
		local char = targetPlayer and targetPlayer.Character
		if not char then return end

		local existing = char:FindFirstChild("ClickToAPHighlight")

		if show then
			if not existing then
				local highlight = Instance.new("Highlight")
				highlight.Name = "ClickToAPHighlight"
				highlight.Adornee = char
				highlight.FillColor = Color3.fromRGB(255, 0, 0)
				highlight.OutlineColor = Color3.fromRGB(255, 50, 50)
				highlight.FillTransparency = 0.5
				highlight.OutlineTransparency = 0
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				highlight.Parent = char
				ClickToAP.highlights[targetPlayer] = highlight
			end
		else
			if existing then
				existing:Destroy()
			end
			ClickToAP.highlights[targetPlayer] = nil
		end
	end

	local function removeAllHighlights()
		for plr, highlight in pairs(ClickToAP.highlights) do
			pcall(function() highlight:Destroy() end)
		end
		ClickToAP.highlights = {}
		ClickToAP.currentTarget = nil
	end

	local function getPlayerNearCursor()
		local camera = Workspace.CurrentCamera
		if not camera then return nil end

		local mousePos = UserInputService:GetMouseLocation()
		local ray = camera:ViewportPointToRay(mousePos.X, mousePos.Y)

		local closestPlayer = nil
		local closestDist = ClickToAP.cursorRange

		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and p.Character then
				local hrp = p.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					local screenPos, onScreen = camera:WorldToViewportPoint(hrp.Position)

					if onScreen then
						local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude

						local depth = screenPos.Z
						local worldDist = (screenDist * depth) / 500

						if worldDist < closestDist then
							closestDist = worldDist
							closestPlayer = p
						end
					else
						local toPlayer = hrp.Position - ray.Origin
						local projected = ray.Direction:Dot(toPlayer)
						if projected > 0 then
							local closestPoint = ray.Origin + ray.Direction * projected
							local dist = (hrp.Position - closestPoint).Magnitude
							if dist < closestDist then
								closestDist = dist
								closestPlayer = p
							end
						end
					end
				end
			end
		end

		return closestPlayer
	end

	local function startClickToAP()
		if ClickToAP.enabled then return end
		ClickToAP.enabled = true

		local lastClickAPUpdate = 0
		ClickToAP.connection = RunService.Heartbeat:Connect(function()
			if not ClickToAP.enabled then return end
			local now = tick()
			if now - lastClickAPUpdate < 0.05 then return end -- Throttle to 20 FPS
			lastClickAPUpdate = now

			local targetPlayer = getPlayerNearCursor()

			if ClickToAP.currentTarget and ClickToAP.currentTarget ~= targetPlayer then
				setHighlight(ClickToAP.currentTarget, false)
			end

			if targetPlayer then
				setHighlight(targetPlayer, true)
			end

			ClickToAP.currentTarget = targetPlayer
		end)

		ClickToAP.clickConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
			if gameProcessed then return end
			if not ClickToAP.enabled then return end

			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				if ClickToAP.currentTarget then
					executeOneCommand(ClickToAP.currentTarget)
				end
			end
		end)
	end

	local function stopClickToAP()
		ClickToAP.enabled = false

		if ClickToAP.connection then
			ClickToAP.connection:Disconnect()
			ClickToAP.connection = nil
		end

		if ClickToAP.clickConnection then
			ClickToAP.clickConnection:Disconnect()
			ClickToAP.clickConnection = nil
		end

		removeAllHighlights()
	end

	State.startClickToAP = startClickToAP
	State.stopClickToAP = stopClickToAP
	State.ClickToAP = ClickToAP
end

do
	_G.S4 = {
		laserCapeEnabled = false,
		webSlingEnabled = false,
		silentKillEnabled = false,
		silentKillConnection = nil,
		silentKillTarget = nil,
		aimbotConnection = nil,
		hasLaserCape = false,
		hasWebSlinger = false,
		cooldown = 0.25,
		maxDistance = 100,
	}
	-- UseItem remote removed: using tool:Activate() + CFrame aiming instead
	local function getPlayersInRange()
		local char = player.Character
		if not char or not char:FindFirstChild("HumanoidRootPart") then return {} end
		local root = char.HumanoidRootPart
		local targets = {}
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and p.Character then
				local c = p.Character
				local hrp = c:FindFirstChild("HumanoidRootPart")
				if hrp and hrp.Parent then
					local h = c:FindFirstChild("Humanoid")
					if h and h.Health > 0 then
						local dist = (root.Position - hrp.Position).Magnitude
						if dist <= _G.S4.maxDistance and dist > 1 then
							table.insert(targets, p)
						end
					end
				end
			end
		end
		return targets
	end
	local function getNearestPlayer()
		local char = player.Character
		if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
		local root = char.HumanoidRootPart
		local nearest, minDist = nil, math.huge
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and p.Character then
				local c = p.Character
				local hrp = c:FindFirstChild("HumanoidRootPart")
				if hrp and hrp.Parent then
					local h = c:FindFirstChild("Humanoid")
					if h and h.Health > 0 then
						local dist = (root.Position - hrp.Position).Magnitude
						if dist < minDist and dist > 1 then
							minDist = dist
							nearest = p
						end
					end
				end
			end
		end
		return nearest
	end
	local function aimAndActivateTool(toolName, targetPart)
		local myChar = player.Character
		if not myChar then return end
		local tool = myChar:FindFirstChild(toolName)
		if not tool then return end
		local hrp = myChar:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		-- Aim camera at target so game's scripts read correct mouse.Hit
		local cam = Workspace.CurrentCamera
		local oldCF = cam.CFrame
		pcall(function()
			cam.CFrame = CFrame.new(hrp.Position, targetPart.Position)
		end)
		pcall(function() tool:Activate() end)
		-- Also try firesignal on tool.Activated
		if firesignal then
			pcall(function() firesignal(tool.Activated) end)
		end
		task.defer(function()
			pcall(function() cam.CFrame = oldCF end)
		end)
	end
	local function useLaserCape()
		local targets = getPlayersInRange()
		if #targets == 0 then return end
		local target = targets[math.random(1, #targets)]
		if not target or not target.Character then return end
		local char = target.Character
		local part = char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart")
		if not part or not part.Parent or not part:IsDescendantOf(Workspace) then return end
		local hum = char:FindFirstChild("Humanoid")
		if not hum or hum.Health <= 0 then return end
		aimAndActivateTool("Laser Cape", part)
	end
	local function useWebSlinger()
		local target = getNearestPlayer()
		if not target or not target.Character then return end
		local part = target.Character:FindFirstChild("HumanoidRootPart")
		if not part then return end
		aimAndActivateTool("Web Slinger", part)
		aimAndActivateTool("Websling", part)
	end
	local function startAimbotLoop()
		if _G.S4.aimbotConnection then _G.S4.aimbotConnection:Disconnect() end
		_G.S4.aimbotConnection = RunService.Heartbeat:Connect(function()
			if _G.S4.hasLaserCape and _G.S4.laserCapeEnabled then
				useLaserCape()
				task.wait(_G.S4.cooldown)
			elseif _G.S4.hasWebSlinger and _G.S4.webSlingEnabled then
				useWebSlinger()
				task.wait(_G.S4.cooldown)
			end
		end)
	end
	local function stopAimbotLoop()
		if _G.S4.aimbotConnection then
			_G.S4.aimbotConnection:Disconnect()
			_G.S4.aimbotConnection = nil
		end
	end
	local function checkCharacterTools()
		local char = player.Character
		if not char then return end
		_G.S4.hasLaserCape = char:FindFirstChild("Laser Cape") ~= nil
		_G.S4.hasWebSlinger = char:FindFirstChild("Web Slinger") ~= nil or char:FindFirstChild("Websling") ~= nil
		if (_G.S4.hasLaserCape and _G.S4.laserCapeEnabled) or
		   (_G.S4.hasWebSlinger and _G.S4.webSlingEnabled) then
			startAimbotLoop()
		else
			stopAimbotLoop()
		end
	end
	local function setupCharacter(char)
		char.ChildAdded:Connect(function(child)
			if child:IsA("Tool") then
				if child.Name == "Laser Cape" then
					_G.S4.hasLaserCape = true
					if _G.S4.laserCapeEnabled then startAimbotLoop() end
				elseif child.Name == "Web Slinger" or child.Name == "Websling" then
					_G.S4.hasWebSlinger = true
					if _G.S4.webSlingEnabled then startAimbotLoop() end
				end
			end
		end)
		char.ChildRemoved:Connect(function(child)
			if child:IsA("Tool") then
				if child.Name == "Laser Cape" then
					_G.S4.hasLaserCape = false
				elseif child.Name == "Web Slinger" or child.Name == "Websling" then
					_G.S4.hasWebSlinger = false
				end
				if not _G.S4.hasLaserCape and not _G.S4.hasWebSlinger then
					stopAimbotLoop()
				end
			end
		end)
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("Tool") then
				if child.Name == "Laser Cape" then
					_G.S4.hasLaserCape = true
				elseif child.Name == "Web Slinger" or child.Name == "Websling" then
					_G.S4.hasWebSlinger = true
				end
			end
		end
	end
	player.CharacterAdded:Connect(setupCharacter)
	if player.Character then setupCharacter(player.Character) end
	_G.S4.startLaserCape = function()
		_G.S4.laserCapeEnabled = true
		checkCharacterTools()
	end
	_G.S4.stopLaserCape = function()
		_G.S4.laserCapeEnabled = false
		if not _G.S4.webSlingEnabled then stopAimbotLoop() end
	end
	_G.S4.startWebSling = function()
		_G.S4.webSlingEnabled = true
		checkCharacterTools()
	end
	_G.S4.stopWebSling = function()
		_G.S4.webSlingEnabled = false
		if not _G.S4.laserCapeEnabled then stopAimbotLoop() end
	end
	_G.S4.startSilentKill = function()
		local target = getNearestPlayer()
		if not target or not target.Character then return end
		_G.S4.silentKillTarget = target
		if _G.S4.silentKillConnection then _G.S4.silentKillConnection:Disconnect() end
		_G.S4.silentKillEnabled = true
		local above = true
		_G.S4.silentKillConnection = RunService.Heartbeat:Connect(function()
			if not _G.S4.silentKillEnabled then return end
			if not _G.S4.silentKillTarget then return end
			local tChar = _G.S4.silentKillTarget.Character
			if not tChar then
				_G.S4.stopSilentKill()
				return
			end
			local tHrp = tChar:FindFirstChild("HumanoidRootPart")
			if not tHrp then return end
			pcall(function()
				if above then
					tHrp.CFrame = tHrp.CFrame + Vector3.new(0, 20, 0)
				else
					tHrp.CFrame = tHrp.CFrame - Vector3.new(0, 20, 0)
				end
				above = not above
			end)
		end)
	end
	_G.S4.stopSilentKill = function()
		_G.S4.silentKillEnabled = false
		if _G.S4.silentKillConnection then
			_G.S4.silentKillConnection:Disconnect()
			_G.S4.silentKillConnection = nil
		end
		_G.S4.silentKillTarget = nil
	end
end
UI.gui = Instance.new("ScreenGui")
UI.gui.Name = GUI_NAMES.main
UI.gui.ResetOnSpawn = false
UI.gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
UI.gui.IgnoreGuiInset = true
UI.gui.Enabled = true
UI.gui.Parent = pgui

local baseMainWidth = 450
local baseMainHeight = 340
local mainWidth = isMobile and math.min(screenSize.X - 20, 420) or UISystem.scaleValue(baseMainWidth)
local mainHeight = isMobile and math.min(screenSize.Y - 220, 380) or UISystem.scaleValue(baseMainHeight)

UI.main = Instance.new("Frame")
UI.main.Size = UDim2.new(0, mainWidth, 0, mainHeight)
UI.main.BackgroundColor3 = Theme.Main
UI.main.BackgroundTransparency = 0.3
UI.main.BorderSizePixel = 0
UI.main.Visible = true
UI.main.ClipsDescendants = true
UI.main.Active = true
UI.main.Parent = UI.gui
Instance.new("UICorner", UI.main).CornerRadius = UDim.new(0, 12)
do local s = Instance.new("UIStroke", UI.main); s.Color = Color3.fromRGB(45, 45, 65); s.Transparency = 0.2; s.Thickness = 1.5; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border end

UISystem.positionCenterBoth(UI.main, "mainPosX", "mainPosY")
UISystem.makeDraggable(UI.main, UI.main, "mainPosX", "mainPosY")

-- Floor Panel will be created via createFloorPanelGui()
UI.stealSelector = Instance.new("Frame")
UI.stealSelector.Size = UDim2.new(0, 280, 0, 40 + (config.miniGuiPetCount or 5) * 42)
UI.stealSelector.AnchorPoint = Vector2.new(0, 0)
UI.stealSelector.BackgroundColor3 = Theme.Main
UI.stealSelector.BackgroundTransparency = 0.3
UI.stealSelector.BorderSizePixel = 0
UI.stealSelector.Visible = config.autoStealTarget or config.stealTargetPriority
UI.stealSelector.ZIndex = 100
UI.stealSelector.Active = true
UI.stealSelector.Parent = UI.gui
Instance.new("UICorner", UI.stealSelector).CornerRadius = UDim.new(0, 10)
local stealSelectorStroke = Instance.new("UIStroke", UI.stealSelector)
stealSelectorStroke.Color = Color3.fromRGB(45, 45, 65)
stealSelectorStroke.Transparency = 0.2
stealSelectorStroke.Thickness = 1.5

local stealSelectorTitle = Instance.new("Frame")
stealSelectorTitle.Size = UDim2.new(1, 0, 0, 36)
stealSelectorTitle.BackgroundColor3 = Theme.Title
stealSelectorTitle.BackgroundTransparency = 0.2
stealSelectorTitle.BorderSizePixel = 0
stealSelectorTitle.ZIndex = 101
stealSelectorTitle.Parent = UI.stealSelector
Instance.new("UICorner", stealSelectorTitle).CornerRadius = UDim.new(0, 10)

UISystem.positionLeft(UI.stealSelector, 15, 450, "stealSelectorPosX", "stealSelectorPosY")
UISystem.makeDraggable(UI.stealSelector, stealSelectorTitle, "stealSelectorPosX", "stealSelectorPosY")

local stealTitleLine = Instance.new("Frame", stealSelectorTitle)
stealTitleLine.Size = UDim2.new(1, -20, 0, 1)
stealTitleLine.Position = UDim2.new(0, 10, 1, -1)
stealTitleLine.BackgroundColor3 = Theme.Border
stealTitleLine.BackgroundTransparency = 0.5
stealTitleLine.BorderSizePixel = 0
stealTitleLine.ZIndex = 101
local titleLbl = Instance.new("TextLabel", stealSelectorTitle)
titleLbl.Size = UDim2.new(1, -70, 1, 0)
titleLbl.Position = UDim2.new(0, 12, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "Steal Target"
titleLbl.TextColor3 = Theme.Text
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 14
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex = 102
UI.stealSelectorStatus = Instance.new("TextLabel", stealSelectorTitle)
UI.stealSelectorStatus.Size = UDim2.new(0, 55, 1, 0)
UI.stealSelectorStatus.Position = UDim2.new(1, -60, 0, 0)
UI.stealSelectorStatus.BackgroundTransparency = 1
UI.stealSelectorStatus.Text = "TARGET"
UI.stealSelectorStatus.TextColor3 = Theme.TextDim
UI.stealSelectorStatus.Font = Enum.Font.GothamBold
UI.stealSelectorStatus.TextSize = 11
UI.stealSelectorStatus.TextXAlignment = Enum.TextXAlignment.Right
UI.stealSelectorStatus.ZIndex = 102
local stealContent = Instance.new("ScrollingFrame")
stealContent.Name = "StealContent"
stealContent.Size = UDim2.new(1, -12, 1, -44)
stealContent.Position = UDim2.new(0, 6, 0, 40)
stealContent.BackgroundTransparency = 1
stealContent.BorderSizePixel = 0
stealContent.ScrollBarThickness = 3
stealContent.ScrollBarImageColor3 = Theme.TextDim
stealContent.ScrollBarImageTransparency = 0.3
stealContent.CanvasSize = UDim2.new(0, 0, 0, 0)
stealContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
stealContent.ScrollingDirection = Enum.ScrollingDirection.Y
stealContent.ZIndex = 101
stealContent.ClipsDescendants = true
stealContent.Parent = UI.stealSelector
local stealLayout = Instance.new("UIListLayout", stealContent)
stealLayout.Padding = UDim.new(0, 4)
stealLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
stealLayout.SortOrder = Enum.SortOrder.LayoutOrder
local stealPadding = Instance.new("UIPadding", stealContent)
stealPadding.PaddingRight = UDim.new(0, 4)
UI.stealTargetBtns = {}
UI.stealTargetLabels = {}
-- MUTATION COLOR MAPPING
local MUTATION_COLORS = {
	["Diamond"] = Color3.fromRGB(135, 206, 235),
	["Candy"] = Color3.fromRGB(255, 182, 203),
	["Gold"] = Color3.fromRGB(255, 223, 0),
	["Bloodrot"] = Color3.fromRGB(255, 0, 0),
	["Radioactive"] = Color3.fromRGB(0, 255, 0),
	["Lava"] = Color3.fromRGB(255, 140, 0),
	["Galaxy"] = Color3.fromRGB(138, 43, 226),
	["Normal"] = Color3.fromRGB(200, 200, 200),
}
local function colorToHex(color)
	return string.format("#%02X%02X%02X", math.floor(color.R * 255), math.floor(color.G * 255), math.floor(color.B * 255))
end
local function formatMutationText(mutation)
	if not mutation or mutation == "Normal" or mutation == "None" or mutation == "" then return "" end
	if mutation == "Cursed" then
		return '<font color="#FF0000">Cur</font><font color="#000000">sed</font> '
	elseif mutation == "YinYang" then
		return '<font color="#FFFFFF">Yin</font><font color="#000000">Yang</font> '
	elseif mutation == "Rainbow" then
		return '<font color="#FF0000">R</font><font color="#FF8000">a</font><font color="#FFFF00">i</font><font color="#00FF00">n</font><font color="#0080FF">b</font><font color="#8000FF">o</font><font color="#FF00FF">w</font> '
	elseif mutation == "Galaxy" then
		return '<font color="#8A2BE2">Galaxy</font> '
	else
		local color = MUTATION_COLORS[mutation] or MUTATION_COLORS["Normal"]
		return '<font color="' .. colorToHex(color) .. '">' .. mutation .. '</font> '
	end
end
local function updateStealTargetStyles()
	for i, data in pairs(UI.stealTargetBtns) do
		if data and data.btn and data.btn.Parent then
			if i == State.selectedStealIndex then
				data.btn.BackgroundColor3 = Theme.Panel
				data.btn.BackgroundTransparency = 0
				data.numLbl.BackgroundColor3 = Theme.Accent
				data.numLbl.TextColor3 = Theme.Main
			else
				data.btn.BackgroundColor3 = Theme.Content
				data.btn.BackgroundTransparency = 0
				data.numLbl.BackgroundColor3 = Theme.Panel
				data.numLbl.TextColor3 = Theme.TextDim
			end
		end
	end
end
local function createStealTargetBtn(i)
	local targetBtn = Instance.new("TextButton")
	targetBtn.Name = "StealBtn_" .. string.format("%02d", i)
	targetBtn.Size = UDim2.new(1, -4, 0, 40)
	targetBtn.BackgroundColor3 = Theme.Content
	targetBtn.BackgroundTransparency = 0
	targetBtn.Text = ""
	targetBtn.AutoButtonColor = false
	targetBtn.LayoutOrder = i
	targetBtn.ZIndex = 102
	targetBtn.Active = true
	targetBtn.Parent = stealContent
	Instance.new("UICorner", targetBtn).CornerRadius = UDim.new(0, 8)
	local targetStroke = Instance.new("UIStroke", targetBtn)
	targetStroke.Color = Theme.Border
	targetStroke.Transparency = 0.2
	targetStroke.Thickness = 1.5
	-- Number badge (left)
	local numLabel = Instance.new("TextLabel", targetBtn)
	numLabel.Size = UDim2.new(0, 24, 0, 24)
	numLabel.Position = UDim2.new(0, 6, 0.5, -12)
	numLabel.BackgroundColor3 = Theme.Panel
	numLabel.BackgroundTransparency = 0
	numLabel.Text = "#" .. i
	numLabel.TextColor3 = Theme.TextDim
	numLabel.Font = Enum.Font.GothamBold
	numLabel.TextSize = 11
	numLabel.ZIndex = 103
	Instance.new("UICorner", numLabel).CornerRadius = UDim.new(0, 6)
	-- Pet name (top line, RichText for mutation color prefix)
	local petLabel = Instance.new("TextLabel", targetBtn)
	petLabel.Size = UDim2.new(1, -42, 0, 16)
	petLabel.Position = UDim2.new(0, 36, 0, 4)
	petLabel.BackgroundTransparency = 1
	petLabel.Text = "No target"
	petLabel.TextColor3 = Theme.Text
	petLabel.Font = Enum.Font.GothamBold
	petLabel.TextSize = 12
	petLabel.TextXAlignment = Enum.TextXAlignment.Left
	petLabel.TextTruncate = Enum.TextTruncate.AtEnd
	petLabel.RichText = true
	petLabel.ZIndex = 103
	-- Owner + value (bottom line)
	local mpsLabel = Instance.new("TextLabel", targetBtn)
	mpsLabel.Size = UDim2.new(1, -42, 0, 14)
	mpsLabel.Position = UDim2.new(0, 36, 0, 21)
	mpsLabel.BackgroundTransparency = 1
	mpsLabel.Text = ""
	mpsLabel.TextColor3 = Theme.TextDim
	mpsLabel.Font = Enum.Font.GothamMedium
	mpsLabel.TextSize = 10
	mpsLabel.TextXAlignment = Enum.TextXAlignment.Left
	mpsLabel.RichText = true
	mpsLabel.ZIndex = 103
	-- Mutation badge (hidden - mutation now shown as prefix in pet name)
	local mutBadge = Instance.new("TextLabel", targetBtn)
	mutBadge.Size = UDim2.new(0, 0, 0, 0)
	mutBadge.BackgroundTransparency = 1
	mutBadge.Text = ""
	mutBadge.Visible = false
	mutBadge.ZIndex = 104
	UI.stealTargetBtns[i] = {btn = targetBtn, numLbl = numLabel}
	UI.stealTargetLabels[i] = {pet = petLabel, mps = mpsLabel, mutBadge = mutBadge}
	targetBtn.MouseEnter:Connect(function()
		if i ~= State.selectedStealIndex then
			TweenService:Create(targetBtn, State.twFast, {BackgroundColor3 = Theme.Panel}):Play()
		end
	end)
	targetBtn.MouseLeave:Connect(function()
		if i ~= State.selectedStealIndex then
			TweenService:Create(targetBtn, State.twFast, {BackgroundColor3 = Theme.Content}):Play()
		end
	end)
	targetBtn.MouseButton1Click:Connect(function()
		State.selectedStealIndex = i
		updateStealTargetStyles()
		local targets = getTopStealTargets()
		if targets[i] and targets[i].petName then
			config.stealTargetName = targets[i].petName
			saveConfig()
		end
	end)
	return targetBtn
end
local function rebuildStealSelector()
	for i, data in pairs(UI.stealTargetBtns) do
		if data and data.btn then
			pcall(function() data.btn:Destroy() end)
		end
	end
	UI.stealTargetBtns = {}
	UI.stealTargetLabels = {}
	local count = config.miniGuiPetCount or 5
	for i = 1, count do
		createStealTargetBtn(i)
	end
	UI.stealSelector.Size = UDim2.new(0, 280, 0, 40 + count * 44)
	updateStealTargetStyles()
end
State.rebuildStealSelector = rebuildStealSelector
for i = 1, (config.miniGuiPetCount or 5) do
	createStealTargetBtn(i)
end
updateStealTargetStyles()
task.spawn(function()
	task.wait(2)
	while true do
		task.wait(0.3)
		pcall(function()
			if config.autoStealTarget or config.stealTargetPriority then
				if UI.stealSelector then UI.stealSelector.Visible = true end
				if UI.stealSelectorStatus then
					if config.stealTargetPriority then
						UI.stealSelectorStatus.Text = "PRIORITY"
					else
						UI.stealSelectorStatus.Text = "TARGET"
					end
					UI.stealSelectorStatus.TextColor3 = Theme.TextDim
				end
				local Scanner = _G.S1
				local targets
				if config.stealTargetPriority then
					targets = Scanner and Scanner.getPriorityStealTargets and Scanner.getPriorityStealTargets() or {}
				else
					targets = Scanner and Scanner.getTopStealTargets and Scanner.getTopStealTargets() or {}
				end
				local maxPets = config.miniGuiPetCount or 5
				for i = 1, maxPets do
					if UI.stealTargetLabels[i] then
						if targets[i] then
							local petName = targets[i].petName or "Pet"
							local mpsText = targets[i].mpsText or ("$" .. formatNumber(targets[i].mps) .. "/s")
							local ownerText = targets[i].owner and targets[i].owner ~= "Unknown" and targets[i].owner or ""
							-- Pet name with mutation prefix in color
							local mut = targets[i].animalData and targets[i].animalData.mutation
							local mutPrefix = formatMutationText(mut)
							UI.stealTargetLabels[i].pet.Text = mutPrefix .. petName
							-- Bottom line: value in green + owner in dim
							local bottomText = '<font color="#4ADE80">' .. mpsText .. '</font>'
							if ownerText ~= "" then
								bottomText = bottomText .. ' <font color="#666666">|</font> <font color="#888888">' .. ownerText .. '</font>'
							end
							UI.stealTargetLabels[i].mps.Text = bottomText
						else
							UI.stealTargetLabels[i].pet.Text = "No target"
							UI.stealTargetLabels[i].mps.Text = ""
						end
					end
				end
				if UI.currentTargetLbl then
					local selectedTarget = targets[State.selectedStealIndex]
					if selectedTarget then
						local mps = selectedTarget.mpsText or ("$" .. formatNumber(selectedTarget.mps) .. "/s")
						local mutPrefix = ""
						if selectedTarget.animalData and selectedTarget.animalData.mutation and selectedTarget.animalData.mutation ~= "Normal" and selectedTarget.animalData.mutation ~= "None" and selectedTarget.animalData.mutation ~= "" then
							mutPrefix = selectedTarget.animalData.mutation .. " "
						end
						UI.currentTargetLbl.Text = "#" .. State.selectedStealIndex .. " - " .. mutPrefix .. (selectedTarget.petName or "Pet") .. " (" .. mps .. ")"
					else
						UI.currentTargetLbl.Text = "No target available"
					end
				end
				if UI.adminPanel and UI.adminPanel.highlightStealers and UI.adminPanel.main and UI.adminPanel.main.Visible then
					if #targets > 0 then
						local targetIndex = math.min(State.selectedStealIndex, #targets)
						local selectedTarget = targets[targetIndex]
						UI.adminPanel.highlightStealers(selectedTarget)
					end
				end
			else
				if UI.stealSelector then UI.stealSelector.Visible = false end
				if UI.currentTargetLbl then
					UI.currentTargetLbl.Text = "Disabled"
				end
				if UI.adminPanel and UI.adminPanel.highlightStealers then
					UI.adminPanel.highlightStealers(nil)
				end
			end
		end)
	end
end)
local titleHeight = isMobile and 42 or 36
UI.title = Instance.new("Frame")
UI.title.Size = UDim2.new(1, 0, 0, titleHeight)
UI.title.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
UI.title.BorderSizePixel = 0
UI.title.Parent = UI.main
Instance.new("UICorner", UI.title).CornerRadius = UDim.new(0, 12)
do
	local titleAccent = Instance.new("Frame", UI.title)
	titleAccent.Size = UDim2.new(0, 4, 0, 18)
	titleAccent.Position = UDim2.new(0, 10, 0.5, -9)
	titleAccent.BackgroundColor3 = Theme.Accent
	titleAccent.BorderSizePixel = 0
	Instance.new("UICorner", titleAccent).CornerRadius = UDim.new(0, 2)
	local titleLine = Instance.new("Frame", UI.title)
	titleLine.Size = UDim2.new(1, -20, 0, 1)
	titleLine.Position = UDim2.new(0, 10, 1, -1)
	titleLine.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleLine.BackgroundTransparency = 0.3
	titleLine.BorderSizePixel = 0
	local lbl = Instance.new("TextLabel", UI.title)
	lbl.Size = UDim2.new(1, -80, 1, 0)
	lbl.Position = UDim2.new(0, isMobile and 22 or 20, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = "Nordic Hub | Steal A Brainrot"
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = isMobile and 15 or 14
	lbl.TextXAlignment = Enum.TextXAlignment.Left
end
local minBtnSize = isMobile and 32 or 26
UI.minBtn = Instance.new("TextButton", UI.title)
UI.minBtn.Size = UDim2.new(0, minBtnSize, 0, minBtnSize)
UI.minBtn.Position = UDim2.new(1, -(minBtnSize + 8), 0.5, -minBtnSize/2)
UI.minBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
UI.minBtn.BackgroundTransparency = 0.3
UI.minBtn.Text = "-"
UI.minBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
UI.minBtn.Font = Enum.Font.GothamBold
UI.minBtn.TextSize = isMobile and 24 or 20
UI.minBtn.AutoButtonColor = false
Instance.new("UICorner", UI.minBtn).CornerRadius = UDim.new(0, 6)
local minBtnStroke = Instance.new("UIStroke", UI.minBtn)
minBtnStroke.Color = Color3.fromRGB(45, 45, 65)
minBtnStroke.Transparency = 0.2
minBtnStroke.Thickness = 1.5
UI.minBtn.MouseEnter:Connect(function()
	TweenService:Create(UI.minBtn, TweenInfo.new(0.15), {BackgroundTransparency = 0, BackgroundColor3 = Color3.fromRGB(18, 18, 26), TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
	TweenService:Create(minBtnStroke, TweenInfo.new(0.15), {Transparency = 0.2, Color = Color3.fromRGB(0, 0, 0)}):Play()
end)
UI.minBtn.MouseLeave:Connect(function()
	TweenService:Create(UI.minBtn, TweenInfo.new(0.15), {BackgroundTransparency = 0.3, BackgroundColor3 = Color3.fromRGB(18, 18, 26), TextColor3 = Color3.fromRGB(180, 180, 180)}):Play()
	TweenService:Create(minBtnStroke, TweenInfo.new(0.15), {Transparency = 0.4, Color = Color3.fromRGB(0, 0, 0)}):Play()
end)
UI.minBtn.MouseButton1Down:Connect(function()
	TweenService:Create(UI.minBtn, TweenInfo.new(0.05), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
end)
UI.minBtn.MouseButton1Up:Connect(function()
	TweenService:Create(UI.minBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
end)
local sidebarWidth = isMobile and 75 or 90
UI.sidebar = Instance.new("ScrollingFrame")
UI.sidebar.Size = UDim2.new(0, sidebarWidth, 1, -(titleHeight + 4))
UI.sidebar.Position = UDim2.new(0, 4, 0, titleHeight + 3)
UI.sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
UI.sidebar.BackgroundTransparency = 1
UI.sidebar.BorderSizePixel = 0
UI.sidebar.ScrollBarThickness = isMobile and 2 or 3
UI.sidebar.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
UI.sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
UI.sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
UI.sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
UI.sidebar.Parent = UI.main
local sidebarLayout = Instance.new("UIListLayout", UI.sidebar)
sidebarLayout.Padding = UDim.new(0, isMobile and 4 or 3)
sidebarLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
Instance.new("UIPadding", UI.sidebar).PaddingTop = UDim.new(0, 5)
UI.content = Instance.new("ScrollingFrame")
UI.content.Size = UDim2.new(1, -(sidebarWidth + 12), 1, -(titleHeight + 8))
UI.content.Position = UDim2.new(0, sidebarWidth + 8, 0, titleHeight + 4)
UI.content.BackgroundTransparency = 1
UI.content.ClipsDescendants = true
UI.content.ScrollBarThickness = isMobile and 4 or 3
UI.content.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
UI.content.CanvasSize = UDim2.new(0, 0, 0, 0)
UI.content.AutomaticCanvasSize = Enum.AutomaticSize.Y
UI.content.BorderSizePixel = 0
UI.content.Parent = UI.main
local function createRow(parent, name, order)
	local rowHeight = isMobile and 38 or 30
	local fontSize = isMobile and 13 or 12
	local checkboxSize = isMobile and 22 or 16
	local checkSize = isMobile and 14 or 10
	local row = Instance.new("Frame")
	row.Name = "Row_" .. name:gsub(" ", "")
	row.Size = UDim2.new(1, 0, 0, rowHeight)
	row.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
	row.BackgroundTransparency = 0.4
	row.LayoutOrder = order
	row.Parent = parent
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
	local label = Instance.new("TextLabel")
	label.Name = "Label"
	label.Size = UDim2.new(1, -(checkboxSize + 20), 1, 0)
	label.Position = UDim2.new(0, 10, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = Color3.fromRGB(200, 200, 200)
	label.Font = Enum.Font.Gotham
	label.TextSize = fontSize
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = row
	local toggleBox = Instance.new("Frame")
	toggleBox.Name = "ToggleBox"
	toggleBox.Size = UDim2.new(0, checkboxSize, 0, checkboxSize)
	toggleBox.Position = UDim2.new(1, -(checkboxSize + 8), 0.5, -checkboxSize / 2)
	toggleBox.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
	toggleBox.Parent = row
	Instance.new("UICorner", toggleBox).CornerRadius = UDim.new(0, 5)
	local toggleStroke = Instance.new("UIStroke", toggleBox)
	toggleStroke.Color = Color3.fromRGB(65, 65, 80)
	toggleStroke.Transparency = 0.3
	toggleStroke.Thickness = 1
	local check = Instance.new("ImageLabel")
	check.Name = "Check"
	check.Size = UDim2.new(0, checkSize, 0, checkSize)
	check.Position = UDim2.new(0.5, -checkSize / 2, 0.5, -checkSize / 2)
	check.BackgroundTransparency = 1
	check.Image = "rbxassetid://103083009202465"
	check.ImageColor3 = Color3.fromRGB(255, 255, 255)
	check.Visible = false
	check.Parent = toggleBox
	local btn = Instance.new("TextButton")
	btn.Name = "ClickArea"
	btn.Size = UDim2.new(1, 0, 1, 0)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.Parent = row
	btn.MouseEnter:Connect(function()
		TweenService:Create(row, State.twFast, {BackgroundTransparency = 0.3}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(row, State.twFast, {BackgroundTransparency = 0.4}):Play()
	end)
	btn.MouseButton1Down:Connect(function()
		TweenService:Create(row, TweenInfo.new(0.05), {BackgroundTransparency = 0.15}):Play()
	end)
	btn.MouseButton1Up:Connect(function()
		TweenService:Create(row, TweenInfo.new(0.1), {BackgroundTransparency = 0.4}):Play()
	end)
	return row, btn, toggleBox
end
local function createToggle(parent, name, order, default)
	local row, btn, toggleBox = createRow(parent, name, order)
	local check = toggleBox:FindFirstChild("Check")
	local label = row:FindFirstChild("Label")
	if default then
		toggleBox.BackgroundColor3 = Color3.fromRGB(111, 167, 254)
		if check then check.Visible = true end
		if label then label.TextColor3 = Color3.fromRGB(255, 255, 255) end
	else
		toggleBox.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
		if check then check.Visible = false end
		if label then label.TextColor3 = Color3.fromRGB(200, 200, 200) end
	end
	return row, btn
end
local function createBtn(parent, name, order, col)
	local btn = Instance.new("TextButton")
	btn.Name = "Btn_" .. name:gsub(" ", "")
	btn.Size = UDim2.new(1, 0, 0, 34)
	btn.BackgroundColor3 = col or Color3.fromRGB(111, 167, 254)
	btn.BackgroundTransparency = 0.1
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.LayoutOrder = order
	btn.AutoButtonColor = false
	btn.Parent = parent
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
	local btnStroke = Instance.new("UIStroke", btn)
	btnStroke.Color = Color3.fromRGB(45, 45, 65)
	btnStroke.Transparency = 0.3
	btnStroke.Thickness = 1
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, State.twFast, {BackgroundTransparency = 0}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, State.twFast, {BackgroundTransparency = 0.15}):Play()
	end)
	return btn
end
local function createLabel(parent, name, order)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, 14)
	l.BackgroundTransparency = 1
	l.Text = " " .. name
	l.TextColor3 = Theme.TextDim
	l.Font = Enum.Font.GothamBold
	l.TextSize = 8
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.LayoutOrder = order
	l.Parent = parent
	return l
end
local function createSlider(parent, name, order, minVal, maxVal, defaultVal, callback)
	local row = Instance.new("Frame")
	row.Name = "Slider_" .. name
	row.Size = UDim2.new(1, 0, 0, 38)
	row.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
	row.BackgroundTransparency = 0.4
	row.LayoutOrder = order
	row.Parent = parent
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
	local label = Instance.new("TextLabel", row)
	label.Size = UDim2.new(0.5, -5, 0, 18)
	label.Position = UDim2.new(0, 10, 0, 2)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.Font = Enum.Font.Gotham
	label.TextSize = 11
	label.TextXAlignment = Enum.TextXAlignment.Left
	local valueLabel = Instance.new("TextLabel", row)
	valueLabel.Name = "ValueLabel"
	valueLabel.Size = UDim2.new(0, 50, 0, 18)
	valueLabel.Position = UDim2.new(1, -58, 0, 2)
	valueLabel.BackgroundTransparency = 1
	valueLabel.Text = tostring(defaultVal)
	valueLabel.TextColor3 = Color3.fromRGB(111, 167, 254)
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.TextSize = 11
	valueLabel.TextXAlignment = Enum.TextXAlignment.Right
	local sliderBg = Instance.new("Frame", row)
	sliderBg.Name = "SliderBg"
	sliderBg.Size = UDim2.new(1, -20, 0, 6)
	sliderBg.Position = UDim2.new(0, 10, 0, 26)
	sliderBg.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
	sliderBg.BorderSizePixel = 0
	Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(1, 0)
	local sliderFill = Instance.new("Frame", sliderBg)
	sliderFill.Name = "Fill"
	local pct = (defaultVal - minVal) / (maxVal - minVal)
	sliderFill.Size = UDim2.new(pct, 0, 1, 0)
	sliderFill.BackgroundColor3 = Color3.fromRGB(111, 167, 254)
	sliderFill.BorderSizePixel = 0
	Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)
	local sliderKnob = Instance.new("Frame", sliderBg)
	sliderKnob.Name = "Knob"
	sliderKnob.Size = UDim2.new(0, 14, 0, 14)
	sliderKnob.Position = UDim2.new(pct, -7, 0.5, -7)
	sliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	sliderKnob.BorderSizePixel = 0
	Instance.new("UICorner", sliderKnob).CornerRadius = UDim.new(1, 0)
	local dragging = false
	local function updateSlider(inputPos)
		local rel = math.clamp((inputPos.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
		local value = math.floor(minVal + (maxVal - minVal) * rel)
		sliderFill.Size = UDim2.new(rel, 0, 1, 0)
		sliderKnob.Position = UDim2.new(rel, -7, 0.5, -7)
		valueLabel.Text = tostring(value)
		if callback then callback(value) end
	end
	sliderBg.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true; updateSlider(input.Position)
		end
	end)
	sliderKnob.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateSlider(input.Position)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	local function setValue(val)
		local p = math.clamp((val - minVal) / (maxVal - minVal), 0, 1)
		sliderFill.Size = UDim2.new(p, 0, 1, 0)
		sliderKnob.Position = UDim2.new(p, -7, 0.5, -7)
		valueLabel.Text = tostring(val)
	end
	return row, setValue, valueLabel
end
local function createCategory(parent, name, order)
	local container = Instance.new("Frame")
	container.Name = "Section_" .. name
	container.Size = UDim2.new(1, 0, 0, 0)
	container.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	container.BackgroundTransparency = 0.3
	container.LayoutOrder = order
	container.AutomaticSize = Enum.AutomaticSize.Y
	container.Parent = parent
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 10)
	local containerStroke = Instance.new("UIStroke", container)
	containerStroke.Color = Color3.fromRGB(45, 45, 65)
	containerStroke.Transparency = 0.4
	containerStroke.Thickness = 1
	local header = Instance.new("Frame")
	header.Name = "Header"
	header.Size = UDim2.new(1, 0, 0, 36)
	header.BackgroundTransparency = 1
	header.Parent = container
	local accent = Instance.new("Frame")
	accent.Size = UDim2.new(0, 3, 0, 14)
	accent.Position = UDim2.new(0, 12, 0.5, -7)
	accent.BackgroundColor3 = Color3.fromRGB(111, 167, 254)
	accent.BorderSizePixel = 0
	accent.Parent = header
	Instance.new("UICorner", accent).CornerRadius = UDim.new(0, 2)
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -34, 1, 0)
	title.Position = UDim2.new(0, 24, 0, 0)
	title.BackgroundTransparency = 1
	title.Text = name
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 12
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = header
	local headerLine = Instance.new("Frame")
	headerLine.Size = UDim2.new(1, -20, 0, 1)
	headerLine.Position = UDim2.new(0, 10, 1, -1)
	headerLine.BackgroundColor3 = Color3.fromRGB(55, 55, 75)
	headerLine.BackgroundTransparency = 0.5
	headerLine.BorderSizePixel = 0
	headerLine.Parent = header
	local content = Instance.new("Frame")
	content.Name = "Content"
	content.Size = UDim2.new(1, 0, 0, 0)
	content.Position = UDim2.new(0, 0, 0, 36)
	content.BackgroundTransparency = 1
	content.AutomaticSize = Enum.AutomaticSize.Y
	content.Parent = container
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 5)
	layout.Parent = content
	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, 4)
	padding.PaddingBottom = UDim.new(0, 10)
	padding.PaddingLeft = UDim.new(0, 10)
	padding.PaddingRight = UDim.new(0, 10)
	padding.Parent = content
	return container, content
end
local function createStatus(parent, order)
	local f = Instance.new("Frame")
	f.Size = UDim2.new(1, 0, 0, 20)
	f.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
	f.BackgroundTransparency = 0.4
	f.LayoutOrder = order
	f.Parent = parent
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 4)
	local s = Instance.new("TextLabel", f)
	s.Size = UDim2.new(1, -8, 1, 0)
	s.Position = UDim2.new(0, 6, 0, 0)
	s.BackgroundTransparency = 1
	s.Text = "Ready"
	s.TextColor3 = Color3.fromRGB(111, 167, 254)
	s.Font = Enum.Font.Gotham
	s.TextSize = 9
	s.TextXAlignment = Enum.TextXAlignment.Left
	return f, s
end
local function createTab(name, vis)
	local scroll = Instance.new("ScrollingFrame")
	scroll.Name = "Tab_" .. name
	scroll.Size = UDim2.new(1, 0, 1, 0)
	scroll.BackgroundTransparency = 1
	scroll.ScrollBarThickness = 3
	scroll.ScrollBarImageColor3 = Theme.Accent
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.Visible = vis
	scroll.Parent = UI.content
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = scroll
	local padding = Instance.new("UIPadding")
	padding.PaddingRight = UDim.new(0, 4)
	padding.PaddingBottom = UDim.new(0, 6)
	padding.Parent = scroll
	return scroll
end
UI.tabs = {"Main", "Misc", "Priority", "ESP", "Config", "Server", "Settings"}
UI.currentTab = "Main"
local tabBtnHeight = isMobile and 38 or 32
local tabFontSize = isMobile and 12 or 11
for i, name in ipairs(UI.tabs) do
	local btn = Instance.new("TextButton")
	btn.Name = "Tab_" .. name
	btn.Size = UDim2.new(1, -8, 0, tabBtnHeight)
	btn.BackgroundColor3 = name == UI.currentTab and Color3.fromRGB(30, 30, 30) or Color3.fromRGB(0, 0, 0)
	btn.BackgroundTransparency = name == UI.currentTab and 0.25 or 0.6
	btn.Text = name
	btn.TextColor3 = name == UI.currentTab and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = tabFontSize
	btn.LayoutOrder = i
	btn.AutoButtonColor = false
	btn.Parent = UI.sidebar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	local tabStroke = Instance.new("UIStroke", btn)
	tabStroke.Name = "TabStroke"
	tabStroke.Color = Color3.fromRGB(45, 45, 65)
	tabStroke.Transparency = name == UI.currentTab and 0.5 or 1
	tabStroke.Thickness = 1
	UI.tabBtns[name] = btn
	btn.MouseEnter:Connect(function()
		if UI.currentTab ~= name then
			TweenService:Create(btn, State.twFast, {BackgroundTransparency = 0.3, BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			local stroke = btn:FindFirstChild("TabStroke")
			if stroke then TweenService:Create(stroke, State.twFast, {Transparency = 0.6}):Play() end
		end
	end)
	btn.MouseLeave:Connect(function()
		if UI.currentTab ~= name then
			TweenService:Create(btn, State.twFast, {BackgroundTransparency = 0.5, BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			local stroke = btn:FindFirstChild("TabStroke")
			if stroke then TweenService:Create(stroke, State.twFast, {Transparency = 1}):Play() end
		end
	end)
	btn.MouseButton1Down:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.05), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	btn.MouseButton1Up:Connect(function()
		local targetColor = UI.currentTab == name and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
		TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = targetColor}):Play()
	end)
end
local function switchTab(name)
	UI.currentTab = name
	for n, btn in pairs(UI.tabBtns) do
		local selected = n == name
		TweenService:Create(btn, State.tw, {
			BackgroundTransparency = selected and 0 or 0.5,
			BackgroundColor3 = selected and Color3.fromRGB(30, 30, 30) or Color3.fromRGB(0, 0, 0),
			TextColor3 = selected and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
		}):Play()
		local stroke = btn:FindFirstChild("TabStroke")
		if stroke then
			TweenService:Create(stroke, State.tw, {
				Color = Color3.fromRGB(0, 0, 0),
				Transparency = selected and 0.5 or 1
			}):Play()
		end
	end
	for n, content in pairs(UI.tabContents) do
		content.Visible = (n == name)
	end
end
for name, btn in pairs(UI.tabBtns) do
	btn.MouseButton1Click:Connect(function() switchTab(name) end)
end
UI.createRow = createRow
UI.createToggle = createToggle
UI.createBtn = createBtn
UI.createCategory = createCategory
UI.createStatus = createStatus
UI.createTab = createTab
UI.createLabel = createLabel
UI.switchTab = switchTab
UI.createSlider = createSlider
local createRow, createToggle, createBtn, createCategory, createStatus, createTab, createLabel, switchTab, createSlider =
	UI.createRow, UI.createToggle, UI.createBtn, UI.createCategory, UI.createStatus, UI.createTab, UI.createLabel, UI.switchTab, UI.createSlider
do
UI.tabContents["Main"] = createTab("Main", true)
do
	local tpContent = select(2, createCategory(UI.tabContents["Main"], "TELEPORT", 1))
	UI.toggles.tpHighestToggle = select(2, createRow(tpContent, "TP Highest", 1))
	
	local tpMinRow = Instance.new("Frame")
	tpMinRow.Size = UDim2.new(1, 0, 0, 26)
	tpMinRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	tpMinRow.LayoutOrder = 1.5
	tpMinRow.Parent = tpContent
	Instance.new("UICorner", tpMinRow).CornerRadius = UDim.new(0, 4)
	local tpMinLabel = Instance.new("TextLabel", tpMinRow)
	tpMinLabel.Size = UDim2.new(0.5, 0, 1, 0)
	tpMinLabel.Position = UDim2.new(0, 8, 0, 0)
	tpMinLabel.BackgroundTransparency = 1
	tpMinLabel.Text = "TP Min:"
	tpMinLabel.TextColor3 = Theme.Text
	tpMinLabel.Font = Enum.Font.Gotham
	tpMinLabel.TextSize = 11
	tpMinLabel.TextXAlignment = Enum.TextXAlignment.Left
	local tpMinInput = Instance.new("TextBox", tpMinRow)
	tpMinInput.Size = UDim2.new(0.42, 0, 0, 18)
	tpMinInput.Position = UDim2.new(0.56, 0, 0.5, -9)
	tpMinInput.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	tpMinInput.PlaceholderText = "10M"
	tpMinInput.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
	tpMinInput.TextColor3 = Theme.Text
	tpMinInput.Font = Enum.Font.Gotham
	tpMinInput.TextSize = 10
	tpMinInput.ClearTextOnFocus = false
	Instance.new("UICorner", tpMinInput).CornerRadius = UDim.new(0, 4)
	Instance.new("UIPadding", tpMinInput).PaddingLeft = UDim.new(0, 6)
	
	local function formatTPMin(value)
		if value >= 1000000000 then
			return string.format("%.1fB", value / 1000000000):gsub("%.0B", "B")
		elseif value >= 1000000 then
			return string.format("%.1fM", value / 1000000):gsub("%.0M", "M")
		elseif value >= 1000 then
			return string.format("%.1fK", value / 1000):gsub("%.0K", "K")
		else
			return tostring(value)
		end
	end
	
	local function parseTPMin(text)
		text = text:upper():gsub("%s+", "")
		local num, suffix = text:match("^([%d%.]+)([KMBT]?)$")
		if not num then return nil end
		num = tonumber(num)
		if not num then return nil end
		if suffix == "K" then num = num * 1000
		elseif suffix == "M" then num = num * 1000000
		elseif suffix == "B" then num = num * 1000000000
		elseif suffix == "T" then num = num * 1000000000000
		end
		return math.floor(num)
	end
	
	tpMinInput.Text = formatTPMin(config.minTPValue or 10000000)
	
	tpMinInput.FocusLost:Connect(function(enterPressed)
		local parsed = parseTPMin(tpMinInput.Text)
		if parsed and parsed > 0 then
			config.minTPValue = parsed
			tpMinInput.Text = formatTPMin(parsed)
			saveConfig()
		else
			tpMinInput.Text = formatTPMin(config.minTPValue or 10000000)
		end
	end)
	
	local flightRow = Instance.new("Frame")
	flightRow.Size = UDim2.new(1, 0, 0, 26)
	flightRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	flightRow.LayoutOrder = 2
	flightRow.Parent = tpContent
	Instance.new("UICorner", flightRow).CornerRadius = UDim.new(0, 4)
	local flightLabel = Instance.new("TextLabel", flightRow)
	flightLabel.Size = UDim2.new(0.5, 0, 1, 0)
	flightLabel.Position = UDim2.new(0, 8, 0, 0)
	flightLabel.BackgroundTransparency = 1
	flightLabel.Text = "TP Item:"
	flightLabel.TextColor3 = Theme.Text
	flightLabel.Font = Enum.Font.Gotham
	flightLabel.TextSize = 11
	flightLabel.TextXAlignment = Enum.TextXAlignment.Left
	local dropdownBtn = Instance.new("TextButton", flightRow)
	dropdownBtn.Size = UDim2.new(0.42, 0, 0, 18)
	dropdownBtn.Position = UDim2.new(0.56, 0, 0.5, -9)
	dropdownBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	dropdownBtn.Text = config.tpFlightItem
	dropdownBtn.TextColor3 = Theme.TextDim
	dropdownBtn.Font = Enum.Font.Gotham
	dropdownBtn.TextSize = 10
	dropdownBtn.AutoButtonColor = false
	Instance.new("UICorner", dropdownBtn).CornerRadius = UDim.new(0, 4)
	local arrowLbl = Instance.new("TextLabel", dropdownBtn)
	arrowLbl.Size = UDim2.new(0, 16, 1, 0)
	arrowLbl.Position = UDim2.new(1, -16, 0, 0)
	arrowLbl.BackgroundTransparency = 1
	arrowLbl.Text = "v"
	arrowLbl.TextColor3 = Theme.TextDim
	arrowLbl.Font = Enum.Font.Gotham
	arrowLbl.TextSize = 8
	local dropdownList = Instance.new("Frame", UI.gui)
	dropdownList.Name = "FlightDropdown"
	dropdownList.Size = UDim2.new(0, 80, 0, 48)
	dropdownList.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	dropdownList.Visible = false
	dropdownList.ZIndex = 999
	Instance.new("UICorner", dropdownList).CornerRadius = UDim.new(0, 4)
	Instance.new("UIPadding", dropdownList).PaddingTop = UDim.new(0, 3)
	dropdownList:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0, 3)
	dropdownList:FindFirstChildOfClass("UIPadding").PaddingRight = UDim.new(0, 3)
	Instance.new("UIListLayout", dropdownList).SortOrder = Enum.SortOrder.LayoutOrder
	dropdownList:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 2)
	for i, option in ipairs({"Broom", "Carpet", "Sleigh"}) do
		local optBtn = Instance.new("TextButton", dropdownList)
		optBtn.Name = "Option_" .. option
		optBtn.Size = UDim2.new(1, 0, 0, 20)
		optBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		optBtn.Text = option
		optBtn.TextColor3 = Theme.TextDim
		optBtn.Font = Enum.Font.Gotham
		optBtn.TextSize = 11
		optBtn.AutoButtonColor = false
		optBtn.LayoutOrder = i
		optBtn.ZIndex = 1000
		Instance.new("UICorner", optBtn).CornerRadius = UDim.new(0, 4)
		optBtn.MouseEnter:Connect(function() optBtn.BackgroundColor3 = Theme.Accent optBtn.TextColor3 = Theme.Text end)
		optBtn.MouseLeave:Connect(function() optBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) optBtn.TextColor3 = Theme.TextDim end)
		optBtn.MouseButton1Click:Connect(function()
			config.tpFlightItem = option
			dropdownBtn.Text = option
			dropdownList.Visible = false
			dropdownList:SetAttribute("OpenTime", 0)
			saveConfig()
		end)
	end
	dropdownBtn.MouseButton1Click:Connect(function()
		dropdownList.Position = UDim2.new(0, dropdownBtn.AbsolutePosition.X, 0, dropdownBtn.AbsolutePosition.Y + dropdownBtn.AbsoluteSize.Y + 2)
		dropdownList.Size = UDim2.new(0, dropdownBtn.AbsoluteSize.X, 0, 70)
		dropdownList.Visible = not dropdownList.Visible
		if dropdownList.Visible then
			dropdownList:SetAttribute("OpenTime", tick())
		end
	end)
	UI.flightDropdown = {btn = dropdownBtn, list = dropdownList}
	local cloneIntoBaseRow, cloneIntoBaseToggle = createToggle(tpContent, "Clone After TP", 2.5, config.tpHighestCloneIntoBase)
	UI.toggles.cloneIntoBaseToggle = cloneIntoBaseToggle
	UI.cloneIntoBaseRow = cloneIntoBaseRow
	local carpetFlyRow, carpetFlyToggle = createToggle(tpContent, "TP To Pet After TP", 3, config.carpetFlyToPet)
	UI.toggles.carpetFlyToggle = carpetFlyToggle
	UI.carpetFlyRow = carpetFlyRow
	carpetFlyRow.Visible = config.tpHighestCloneIntoBase
	
	UI.toggles.tpPriorityToggle = select(2, createToggle(tpContent, "Teleport Priority", 4, config.tpPriorityEnabled))
	
	-- Auto TP Toggle (using standard toggle style)
	local autoTPRow, autoTPBtn = createToggle(tpContent, "Auto TP", 5, config.autoTPEnabled)
	UI.toggles.autoTPToggle = autoTPBtn
	UI.autoTPRow = autoTPRow
	
	-- Auto TP Delay input row (smaller, indented sub-option)
	local autoTPDelayRow = Instance.new("Frame")
	autoTPDelayRow.Name = "Row_AutoTPDelay"
	autoTPDelayRow.Size = UDim2.new(1, -12, 0, 24)
	autoTPDelayRow.Position = UDim2.new(0, 12, 0, 0)
	autoTPDelayRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	autoTPDelayRow.LayoutOrder = 5.1
	autoTPDelayRow.Parent = tpContent
	autoTPDelayRow.Visible = config.autoTPEnabled
	Instance.new("UICorner", autoTPDelayRow).CornerRadius = UDim.new(0, 6)
	
	local delayLabel = Instance.new("TextLabel", autoTPDelayRow)
	delayLabel.Size = UDim2.new(0.5, 0, 1, 0)
	delayLabel.Position = UDim2.new(0, 8, 0, 0)
	delayLabel.BackgroundTransparency = 1
	delayLabel.Text = "TP Delay"
	delayLabel.TextColor3 = Theme.TextDim
	delayLabel.Font = Enum.Font.Gotham
	delayLabel.TextSize = 10
	delayLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	local delayInputContainer = Instance.new("Frame", autoTPDelayRow)
	delayInputContainer.Size = UDim2.new(0, 55, 0, 16)
	delayInputContainer.Position = UDim2.new(1, -63, 0.5, -8)
	delayInputContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	Instance.new("UICorner", delayInputContainer).CornerRadius = UDim.new(0, 4)
	
	local autoTPInput = Instance.new("TextBox", delayInputContainer)
	autoTPInput.Size = UDim2.new(1, -22, 1, 0)
	autoTPInput.Position = UDim2.new(0, 4, 0, 0)
	autoTPInput.BackgroundTransparency = 1
	autoTPInput.PlaceholderText = "1.5"
	autoTPInput.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
	autoTPInput.Text = tostring(math.max(config.autoTPDelay or 5, 1.5))
	autoTPInput.TextColor3 = Theme.Text
	autoTPInput.Font = Enum.Font.GothamMedium
	autoTPInput.TextSize = 10
	autoTPInput.ClearTextOnFocus = false
	autoTPInput.TextXAlignment = Enum.TextXAlignment.Left
	
	local secLabel = Instance.new("TextLabel", delayInputContainer)
	secLabel.Size = UDim2.new(0, 18, 1, 0)
	secLabel.Position = UDim2.new(1, -20, 0, 0)
	secLabel.BackgroundTransparency = 1
	secLabel.Text = "sec"
	secLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	secLabel.Font = Enum.Font.Gotham
	secLabel.TextSize = 9
	secLabel.TextXAlignment = Enum.TextXAlignment.Right
	
	UI.autoTPDelayRow = autoTPDelayRow
	
	-- Auto TP Retry on Fail Toggle (smaller, indented sub-option)
	local autoTPRetryRow = Instance.new("Frame")
	autoTPRetryRow.Name = "Row_AutoTPRetry"
	autoTPRetryRow.Size = UDim2.new(1, -12, 0, 24)
	autoTPRetryRow.Position = UDim2.new(0, 12, 0, 0)
	autoTPRetryRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	autoTPRetryRow.LayoutOrder = 5.2
	autoTPRetryRow.Parent = tpContent
	autoTPRetryRow.Visible = config.autoTPEnabled
	Instance.new("UICorner", autoTPRetryRow).CornerRadius = UDim.new(0, 6)
	
	local retryLabel = Instance.new("TextLabel", autoTPRetryRow)
	retryLabel.Name = "Label"
	retryLabel.Size = UDim2.new(1, -30, 1, 0)
	retryLabel.Position = UDim2.new(0, 8, 0, 0)
	retryLabel.BackgroundTransparency = 1
	retryLabel.Text = "Retry on Fail"
	retryLabel.TextColor3 = config.autoTPRetryOnFail and Theme.Text or Theme.TextDim
	retryLabel.Font = Enum.Font.Gotham
	retryLabel.TextSize = 10
	retryLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	local retryToggleBox = Instance.new("Frame", autoTPRetryRow)
	retryToggleBox.Name = "ToggleBox"
	retryToggleBox.Size = UDim2.new(0, 14, 0, 14)
	retryToggleBox.Position = UDim2.new(1, -22, 0.5, -7)
	retryToggleBox.BackgroundColor3 = config.autoTPRetryOnFail and Theme.Accent or Color3.fromRGB(0, 0, 0)
	Instance.new("UICorner", retryToggleBox).CornerRadius = UDim.new(0, 4)
	
	local retryCheck = Instance.new("ImageLabel", retryToggleBox)
	retryCheck.Name = "Check"
	retryCheck.Size = UDim2.new(0, 8, 0, 8)
	retryCheck.Position = UDim2.new(0.5, -4, 0.5, -4)
	retryCheck.BackgroundTransparency = 1
	retryCheck.Image = "rbxassetid://103083009202465"
	retryCheck.ImageColor3 = Color3.fromRGB(255, 255, 255)
	retryCheck.Visible = config.autoTPRetryOnFail
	
	local retryBtn = Instance.new("TextButton", autoTPRetryRow)
	retryBtn.Name = "ClickArea"
	retryBtn.Size = UDim2.new(1, 0, 1, 0)
	retryBtn.BackgroundTransparency = 1
	retryBtn.Text = ""
	
	UI.toggles.autoTPRetryToggle = retryBtn
	UI.autoTPRetryRow = autoTPRetryRow
	
	-- Hover effects for retry row
	retryBtn.MouseEnter:Connect(function()
		TweenService:Create(autoTPRetryRow, State.twFast, {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	retryBtn.MouseLeave:Connect(function()
		TweenService:Create(autoTPRetryRow, State.twFast, {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	
	-- Update function for Auto TP toggle
	local function updateAutoTPToggle(enabled)
		local toggleBox = autoTPRow:FindFirstChild("ToggleBox")
		local check = toggleBox and toggleBox:FindFirstChild("Check")
		local label = autoTPRow:FindFirstChild("Label")
		if enabled then
			if toggleBox then toggleBox.BackgroundColor3 = Theme.Accent end
			if check then check.Visible = true end
			if label then label.TextColor3 = Theme.Text end
		else
			if toggleBox then toggleBox.BackgroundColor3 = Color3.fromRGB(50, 50, 65) end
			if check then check.Visible = false end
			if label then label.TextColor3 = Theme.TextDim end
		end
		autoTPDelayRow.Visible = enabled
		autoTPRetryRow.Visible = enabled
	end
	
	-- Update function for Retry toggle
	local function updateAutoTPRetryToggle(enabled)
		if enabled then
			retryToggleBox.BackgroundColor3 = Theme.Accent
			retryCheck.Visible = true
			retryLabel.TextColor3 = Theme.Text
		else
			retryToggleBox.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
			retryCheck.Visible = false
			retryLabel.TextColor3 = Theme.TextDim
		end
	end
	
	autoTPBtn.MouseButton1Click:Connect(function()
		config.autoTPEnabled = not config.autoTPEnabled
		updateAutoTPToggle(config.autoTPEnabled)
		saveConfig()
	end)
	
	retryBtn.MouseButton1Click:Connect(function()
		config.autoTPRetryOnFail = not config.autoTPRetryOnFail
		updateAutoTPRetryToggle(config.autoTPRetryOnFail)
		saveConfig()
	end)
	
	autoTPInput.FocusLost:Connect(function(enterPressed)
		local num = tonumber(autoTPInput.Text)
		if num then
			num = math.max(num, 1.5) -- Minimum 1.5 seconds
			config.autoTPDelay = num
			autoTPInput.Text = tostring(config.autoTPDelay)
			saveConfig()
		else
			autoTPInput.Text = tostring(math.max(config.autoTPDelay or 5, 1.5))
		end
	end)
	
	local uiContent = select(2, createCategory(UI.tabContents["Main"], "UI", 2))
	UI.toggles.miniGuiToggle = select(2, createToggle(uiContent, "Show Mini GUI", 1, config.miniGuiEnabled))
	UI.toggles.bestBrainrotGuiToggle = select(2, createToggle(uiContent, "Best Brainrot + Timer", 2, config.bestBrainrotGuiEnabled or false))
	UI.toggles.stopHoldButtonToggle = select(2, createToggle(uiContent, "Stop Hold Button", 3, config.showStopHoldButton))
	UI.toggles.jobIdJoinerToggle = select(2, createToggle(uiContent, "Job ID Joiner", 4, config.jobIdJoinerEnabled or false))
	UI.toggles.speedPanelToggle = select(2, createToggle(uiContent, "Speed Panel", 5, config.speedPanelEnabled or false))
	UI.toggles.keybindsListToggle = select(2, createToggle(uiContent, "Keybinds List", 6, config.keybindsListEnabled or false))

end
UI.tabContents["Misc"] = createTab("Misc", false)
do
	local toolsContent = select(2, createCategory(UI.tabContents["Misc"], "TOOLS", 1))
	UI.toggles.quantumToggle = select(2, createRow(toolsContent, "Instant Cloner", 1))
	UI.toggles.bodySwapToggle = select(2, createToggle(toolsContent, "Body Swap", 2, config.bodySwapEnabled))
	local bc = select(2, createCategory(UI.tabContents["Misc"], "BASE", 2))
	UI.walkBaseBtn = createBtn(bc, "Walk to Base", 1, Color3.fromRGB(0, 0, 0))
	UI.toggles.plotTransToggle = select(2, createToggle(bc, "Plot Transparent", 2, config.plotTransparencyEnabled))
	UI.toggles.beamToggle = select(2, createToggle(bc, "Beam to Base", 3, config.beamToBaseEnabled))
	local sc = select(2, createCategory(UI.tabContents["Misc"], "STEALING", 3))
	UI.toggles.floorStealToggle = select(2, createToggle(sc, "Floor Steal Platform", 1, config.floorStealEnabled))
	UI.toggles.autoUnlockToggle = select(2, createToggle(sc, "Auto Unlock + Walk", 2, config.autoUnlockEnabled))
	UI.toggles.autoAPBaseOwnerToggle = select(2, createToggle(sc, "Auto AP Base Owner", 3, config.autoAPBaseOwner))
	UI.toggles.autoBackIntoBrainrotToggle = select(2, createToggle(sc, "Auto Back Into Brainrot", 4, config.autoBackIntoBrainrot))
	UI.toggles.autoKickAfterStealToggle = select(2, createToggle(sc, "Auto Kick After Steal", 5, config.autoKickAfterSteal))
	UI.toggles.autoDestroyTurretOnStealToggle = select(2, createToggle(sc, "Auto Destroy Turret on Steal", 6, config.autoDestroyTurretOnSteal))
	UI.toggles.invisOnStealToggle = select(2, createToggle(sc, "Invis Steal GUI", 7, config.invisOnStealEnabled))
	local moveContent = select(2, createCategory(UI.tabContents["Misc"], "MOVEMENT", 4))
	UI.toggles.infJumpToggle = select(2, createToggle(moveContent, "Infinite Jump", 1, config.infiniteJumpEnabled))
	UI.toggles.antiRagdollToggle = select(2, createToggle(moveContent, "Anti Ragdoll", 2, config.antiRagdollEnabled))
	UI.toggles.grappleToggle = select(2, createToggle(moveContent, "Carpet Speed", 3, config.grappleEnabled or false))
	local combatContent = select(2, createCategory(UI.tabContents["Misc"], "COMBAT", 5))
	UI.toggles.autoDestroySentryToggle = select(2, createToggle(combatContent, "Auto Destroy Sentry", 1, config.autoDestroySentry))
	UI.toggles.hitBrainrotToggle = select(2, createToggle(combatContent, "Hit With Brainrot", 2, config.hitBrainrotEnabled))
	UI.toggles.laserCapeAimbotToggle = select(2, createToggle(combatContent, "Laser Cape Aimbot", 3, config.laserCapeAimbotEnabled))
	UI.toggles.webSlingAimbotToggle = select(2, createToggle(combatContent, "Web Sling Aimbot", 4, config.webSlingAimbotEnabled))
	UI.toggles.silentKillToggle = select(2, createToggle(combatContent, "Kill Webslinger", 5, config.silentKillEnabled))
end
UI.tabContents["Priority"] = createTab("Priority", false)
do
	if not config.priorityPets then config.priorityPets = {} end
	local priorityContent = select(2, createCategory(UI.tabContents["Priority"], "PRIORITY ANIMALS", 0))
	
	-- Share/Import Container
	local shareContainer = Instance.new("Frame", priorityContent)
	shareContainer.Name = "ShareContainer"
	shareContainer.Size = UDim2.new(1, 0, 0, 80)
	shareContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	shareContainer.BackgroundTransparency = 0
	shareContainer.LayoutOrder = -1
	Instance.new("UICorner", shareContainer).CornerRadius = UDim.new(0, 8)
	local shareStroke = Instance.new("UIStroke", shareContainer)
	shareStroke.Color = Color3.fromRGB(45, 45, 65)
	shareStroke.Thickness = 1.5
	
	local sharePadding = Instance.new("UIPadding", shareContainer)
	sharePadding.PaddingLeft = UDim.new(0, 10)
	sharePadding.PaddingRight = UDim.new(0, 10)
	sharePadding.PaddingTop = UDim.new(0, 10)
	sharePadding.PaddingBottom = UDim.new(0, 10)
	
	-- Copy Button (Full width)
	local copyBtn = Instance.new("TextButton", shareContainer)
	copyBtn.Name = "CopyPriorityBtn"
	copyBtn.Size = UDim2.new(1, 0, 0, 28)
	copyBtn.Position = UDim2.new(0, 0, 0, 0)
	copyBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	copyBtn.Text = "Copy Priority List"
	copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	copyBtn.Font = Enum.Font.GothamMedium
	copyBtn.TextSize = 12
	copyBtn.AutoButtonColor = false
	Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 6)
	
	copyBtn.MouseEnter:Connect(function()
		TweenService:Create(copyBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	copyBtn.MouseLeave:Connect(function()
		TweenService:Create(copyBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	copyBtn.MouseButton1Click:Connect(function()
		local listStr = table.concat(config.priorityPets or {}, ",")
		if setclipboard then
			setclipboard(listStr)
			copyBtn.Text = "OK Copied!"
			copyBtn.TextColor3 = Theme.Green
			task.delay(1.5, function()
				copyBtn.Text = "Copy Priority List"
				copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
			end)
		end
	end)
	
	-- Import Row Container
	local importRow = Instance.new("Frame", shareContainer)
	importRow.Name = "ImportRow"
	importRow.Size = UDim2.new(1, 0, 0, 28)
	importRow.Position = UDim2.new(0, 0, 0, 34)
	importRow.BackgroundTransparency = 1
	
	-- Import TextBox
	local importBox = Instance.new("TextBox", importRow)
	importBox.Name = "ImportTextBox"
	importBox.Size = UDim2.new(1, -60, 1, 0)
	importBox.Position = UDim2.new(0, 0, 0, 0)
	importBox.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	importBox.Text = ""
	importBox.PlaceholderText = "Paste config here..."
	importBox.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
	importBox.TextColor3 = Color3.fromRGB(255, 255, 255)
	importBox.Font = Enum.Font.Gotham
	importBox.TextSize = 11
	importBox.TextXAlignment = Enum.TextXAlignment.Left
	importBox.TextTruncate = Enum.TextTruncate.AtEnd
	importBox.ClearTextOnFocus = false
	importBox.ClipsDescendants = true
	Instance.new("UICorner", importBox).CornerRadius = UDim.new(0, 6)
	local boxPadding = Instance.new("UIPadding", importBox)
	boxPadding.PaddingLeft = UDim.new(0, 10)
	boxPadding.PaddingRight = UDim.new(0, 10)
	
	-- Add Button (Green)
	local addBtn = Instance.new("TextButton", importRow)
	addBtn.Name = "AddPriorityBtn"
	addBtn.Size = UDim2.new(0, 52, 1, 0)
	addBtn.Position = UDim2.new(1, -52, 0, 0)
	addBtn.BackgroundColor3 = Color3.fromRGB(111, 167, 254)
	addBtn.Text = "Add"
	addBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	addBtn.Font = Enum.Font.GothamBold
	addBtn.TextSize = 12
	addBtn.AutoButtonColor = false
	Instance.new("UICorner", addBtn).CornerRadius = UDim.new(0, 6)
	
	addBtn.MouseEnter:Connect(function()
		TweenService:Create(addBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(111, 167, 254)}):Play()
	end)
	addBtn.MouseLeave:Connect(function()
		TweenService:Create(addBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(111, 167, 254)}):Play()
	end)
	
	addBtn.MouseButton1Click:Connect(function()
		local inputText = importBox.Text
		if inputText and inputText ~= "" then
			local newPets = {}
			for pet in string.gmatch(inputText, "[^,]+") do
				local trimmed = pet:match("^%s*(.-)%s*$")
				if trimmed and trimmed ~= "" then
					table.insert(newPets, trimmed)
				end
			end
			if #newPets > 0 then
				config.priorityPets = newPets
				saveConfig()
				addBtn.Text = "OK"
				importBox.Text = ""
				task.delay(1, function()
					addBtn.Text = "Add"
				end)
				if State.rebuildPriorityList then State.rebuildPriorityList() end
			end
		end
	end)
	
	-- Priority By Value Toggle
	local prioByValueRow = Instance.new("Frame", priorityContent)
	prioByValueRow.Name = "PriorityByValueRow"
	prioByValueRow.Size = UDim2.new(1, 0, 0, 32)
	prioByValueRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	prioByValueRow.BackgroundTransparency = 0
	prioByValueRow.LayoutOrder = -0.5
	Instance.new("UICorner", prioByValueRow).CornerRadius = UDim.new(0, 6)
	
	local prioByValueLbl = Instance.new("TextLabel", prioByValueRow)
	prioByValueLbl.Size = UDim2.new(1, -60, 1, 0)
	prioByValueLbl.Position = UDim2.new(0, 10, 0, 0)
	prioByValueLbl.BackgroundTransparency = 1
	prioByValueLbl.Text = "Priority By Highest Value"
	prioByValueLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
	prioByValueLbl.Font = Enum.Font.Gotham
	prioByValueLbl.TextSize = 12
	prioByValueLbl.TextXAlignment = Enum.TextXAlignment.Left
	
	local prioByValueToggle = Instance.new("TextButton", prioByValueRow)
	prioByValueToggle.Name = "PriorityByValueToggle"
	prioByValueToggle.Size = UDim2.new(0, 44, 0, 22)
	prioByValueToggle.Position = UDim2.new(1, -52, 0.5, -11)
	prioByValueToggle.BackgroundColor3 = config.priorityByValue and Theme.On or Theme.Off
	prioByValueToggle.Text = ""
	prioByValueToggle.AutoButtonColor = false
	Instance.new("UICorner", prioByValueToggle).CornerRadius = UDim.new(1, 0)
	
	local prioByValueCircle = Instance.new("Frame", prioByValueToggle)
	prioByValueCircle.Size = UDim2.new(0, 18, 0, 18)
	prioByValueCircle.Position = config.priorityByValue and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
	prioByValueCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Instance.new("UICorner", prioByValueCircle).CornerRadius = UDim.new(1, 0)
	
	prioByValueToggle.MouseButton1Click:Connect(function()
		config.priorityByValue = not config.priorityByValue
		saveConfig()
		if config.priorityByValue then
			TweenService:Create(prioByValueToggle, TweenInfo.new(0.15), {BackgroundColor3 = Theme.On}):Play()
			TweenService:Create(prioByValueCircle, TweenInfo.new(0.15), {Position = UDim2.new(1, -20, 0.5, -9)}):Play()
		else
			TweenService:Create(prioByValueToggle, TweenInfo.new(0.15), {BackgroundColor3 = Theme.Off}):Play()
			TweenService:Create(prioByValueCircle, TweenInfo.new(0.15), {Position = UDim2.new(0, 2, 0.5, -9)}):Play()
		end
	end)
	
	UI.toggles.priorityByValueToggle = prioByValueToggle
	
	local descLbl = Instance.new("TextLabel", priorityContent)
	descLbl.Size = UDim2.new(1, 0, 0, 20)
	descLbl.BackgroundTransparency = 1
	descLbl.Text = "Priority order for Teleport & Auto-Steal | Higher = More Priority"
	descLbl.TextColor3 = Theme.Purple
	descLbl.Font = Enum.Font.Gotham
	descLbl.TextSize = 9
	descLbl.TextXAlignment = Enum.TextXAlignment.Left
	descLbl.LayoutOrder = 0
	local listContainer = Instance.new("Frame", priorityContent)
	listContainer.Name = "PriorityListContainer"
	listContainer.Size = UDim2.new(1, 0, 0, 0)
	listContainer.BackgroundTransparency = 1
	listContainer.LayoutOrder = 1
	listContainer.AutomaticSize = Enum.AutomaticSize.Y
	local listLayout = Instance.new("UIListLayout", listContainer)
	listLayout.Padding = UDim.new(0, 4)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	local petButtonRefs = {}
	local function getPriorityIndex(name)
		for i, n in ipairs(config.priorityPets) do
			if n == name then return i end
		end
		return nil
	end
	local function isPriorityPet(name)
		return getPriorityIndex(name) ~= nil
	end
	local rebuildPriorityList
	local updateAllPetButtons
	local function updatePetButton(petBtn, petName)
		if not petBtn then return end
		local isSelected = isPriorityPet(petName)
		local checkmark = petBtn:FindFirstChild("PetCheck_" .. petName)
		local rankLbl = petBtn:FindFirstChild("RankLbl")
		petBtn.BackgroundColor3 = isSelected and Color3.fromRGB(25, 45, 80) or Color3.fromRGB(0, 0, 0)
		if checkmark then
			local idx = getPriorityIndex(petName)
			checkmark.Text = isSelected and (idx and "#" .. idx or "+") or ""
			checkmark.TextColor3 = isSelected and Theme.Purple or Theme.Green
		end
	end
	updateAllPetButtons = function()
		for petName, petBtn in pairs(petButtonRefs) do
			updatePetButton(petBtn, petName)
		end
	end
	rebuildPriorityList = function()
		for _, child in ipairs(listContainer:GetChildren()) do
			if child:IsA("Frame") then
				child:Destroy()
			end
		end
		for i, animalName in ipairs(config.priorityPets) do
			local row = Instance.new("Frame", listContainer)
			row.Name = "PriorityRow_" .. i
			row.Size = UDim2.new(1, 0, 0, 32)
			row.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
			row.LayoutOrder = i
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
			local rowStroke = Instance.new("UIStroke", row)
			rowStroke.Color = Color3.fromRGB(45, 45, 65)
			rowStroke.Thickness = 1
			local rankLbl = Instance.new("TextLabel", row)
			rankLbl.Size = UDim2.new(0, 24, 1, 0)
			rankLbl.Position = UDim2.new(0, 4, 0, 0)
			rankLbl.BackgroundTransparency = 1
			rankLbl.Text = "#" .. i
			rankLbl.TextColor3 = Theme.Purple
			rankLbl.Font = Enum.Font.GothamBold
			rankLbl.TextSize = 11
			local nameLbl = Instance.new("TextLabel", row)
			nameLbl.Size = UDim2.new(1, -120, 1, 0)
			nameLbl.Position = UDim2.new(0, 32, 0, 0)
			nameLbl.BackgroundTransparency = 1
			nameLbl.Text = animalName
			nameLbl.TextColor3 = Theme.Text
			nameLbl.Font = Enum.Font.Gotham
			nameLbl.TextSize = 11
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left
			nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
			local btnContainer = Instance.new("Frame", row)
			btnContainer.Size = UDim2.new(0, 80, 1, 0)
			btnContainer.Position = UDim2.new(1, -84, 0, 0)
			btnContainer.BackgroundTransparency = 1
			local upBtn = Instance.new("TextButton", btnContainer)
			upBtn.Size = UDim2.new(0, 22, 0, 22)
			upBtn.Position = UDim2.new(0, 0, 0.5, -11)
			upBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
			upBtn.Text = "^"
			upBtn.TextColor3 = Theme.Purple
			upBtn.Font = Enum.Font.GothamBold
			upBtn.TextSize = 12
			upBtn.AutoButtonColor = false
			upBtn.Visible = i > 1
			Instance.new("UICorner", upBtn).CornerRadius = UDim.new(0, 4)
			upBtn.MouseEnter:Connect(function() upBtn.BackgroundColor3 = Theme.Purple upBtn.TextColor3 = Theme.Text end)
			upBtn.MouseLeave:Connect(function() upBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) upBtn.TextColor3 = Theme.Purple end)
			upBtn.MouseButton1Click:Connect(function()
				if i > 1 then
					config.priorityPets[i], config.priorityPets[i-1] = config.priorityPets[i-1], config.priorityPets[i]
					saveConfig()
					rebuildPriorityList()
					updateAllPetButtons()
				end
			end)
			local downBtn = Instance.new("TextButton", btnContainer)
			downBtn.Size = UDim2.new(0, 22, 0, 22)
			downBtn.Position = UDim2.new(0, 26, 0.5, -11)
			downBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
			downBtn.Text = "v"
			downBtn.TextColor3 = Theme.Purple
			downBtn.Font = Enum.Font.GothamBold
			downBtn.TextSize = 12
			downBtn.AutoButtonColor = false
			downBtn.Visible = i < #config.priorityPets
			Instance.new("UICorner", downBtn).CornerRadius = UDim.new(0, 4)
			downBtn.MouseEnter:Connect(function() downBtn.BackgroundColor3 = Theme.Purple downBtn.TextColor3 = Theme.Text end)
			downBtn.MouseLeave:Connect(function() downBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) downBtn.TextColor3 = Theme.Purple end)
			downBtn.MouseButton1Click:Connect(function()
				if i < #config.priorityPets then
					config.priorityPets[i], config.priorityPets[i+1] = config.priorityPets[i+1], config.priorityPets[i]
					saveConfig()
					rebuildPriorityList()
					updateAllPetButtons()
				end
			end)
			local removeBtn = Instance.new("TextButton", btnContainer)
			removeBtn.Size = UDim2.new(0, 22, 0, 22)
			removeBtn.Position = UDim2.new(0, 52, 0.5, -11)
			removeBtn.BackgroundColor3 = Color3.fromRGB(80, 30, 30)
			removeBtn.Text = "X"
			removeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
			removeBtn.Font = Enum.Font.GothamBold
			removeBtn.TextSize = 11
			removeBtn.AutoButtonColor = false
			Instance.new("UICorner", removeBtn).CornerRadius = UDim.new(0, 4)
			removeBtn.MouseEnter:Connect(function() removeBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50) end)
			removeBtn.MouseLeave:Connect(function() removeBtn.BackgroundColor3 = Color3.fromRGB(80, 30, 30) end)
			removeBtn.MouseButton1Click:Connect(function()
				table.remove(config.priorityPets, i)
				saveConfig()
				rebuildPriorityList()
				updateAllPetButtons()
			end)
		end
	end
	rebuildPriorityList()
	State.rebuildPriorityList = rebuildPriorityList
	local AnimalsModule = {}
	local success, result = pcall(function()
		return require(ReplicatedStorage.Datas.Animals)
	end)
	if success then
		AnimalsModule = result
	end
	local VALID_RARITIES = {
		["OG"] = true,
		["Secret"] = true,
	}
	local RARITY_GROUPS = {}
	for petName, data in pairs(AnimalsModule) do
		local rarity = data.Rarity or "Unknown"
		if VALID_RARITIES[rarity] then
			RARITY_GROUPS[rarity] = RARITY_GROUPS[rarity] or {}
			table.insert(RARITY_GROUPS[rarity], petName)
		end
	end
	for rarity, list in pairs(RARITY_GROUPS) do
		table.sort(list)
	end
	local function createPetRow(parent, petName, order, color)
		local isSelected = isPriorityPet(petName)
		local petBtn = Instance.new("TextButton", parent)
		petBtn.Name = "PetBtn_" .. petName
		petBtn.Size = UDim2.new(1, 0, 0, 26)
		petBtn.BackgroundColor3 = isSelected and Color3.fromRGB(25, 45, 80) or Color3.fromRGB(0, 0, 0)
		petBtn.BackgroundTransparency = 0.2
		petBtn.LayoutOrder = order
		petBtn.Text = ""
		petBtn.AutoButtonColor = false
		Instance.new("UICorner", petBtn).CornerRadius = UDim.new(0, 5)
		local checkmark = Instance.new("TextLabel", petBtn)
		checkmark.Name = "PetCheck_" .. petName
		checkmark.Size = UDim2.new(0, 24, 1, 0)
		checkmark.Position = UDim2.new(0, 6, 0, 0)
		checkmark.BackgroundTransparency = 1
		local idx = getPriorityIndex(petName)
		checkmark.Text = isSelected and (idx and "#" .. idx or "+") or ""
		checkmark.TextColor3 = isSelected and Theme.Purple or Theme.Green
		checkmark.Font = Enum.Font.GothamBold
		checkmark.TextSize = 11
		local petLbl = Instance.new("TextLabel", petBtn)
		petLbl.Size = UDim2.new(1, -34, 1, 0)
		petLbl.Position = UDim2.new(0, 32, 0, 0)
		petLbl.BackgroundTransparency = 1
		petLbl.Text = petName
		petLbl.TextColor3 = color
		petLbl.Font = Enum.Font.Gotham
		petLbl.TextSize = 11
		petLbl.TextXAlignment = Enum.TextXAlignment.Left
		petButtonRefs[petName] = petBtn
		petBtn.MouseButton1Click:Connect(function()
			local nowSelected = isPriorityPet(petName)
			if nowSelected then
				for i, n in ipairs(config.priorityPets) do
					if n == petName then
						table.remove(config.priorityPets, i)
						break
					end
				end
			else
				table.insert(config.priorityPets, petName)
			end
			saveConfig()
			rebuildPriorityList()
			updateAllPetButtons()
		end)
		petBtn.MouseEnter:Connect(function()
			TweenService:Create(petBtn, TweenInfo.new(0.1), {BackgroundTransparency = 0}):Play()
		end)
		petBtn.MouseLeave:Connect(function()
			TweenService:Create(petBtn, TweenInfo.new(0.1), {BackgroundTransparency = 0.2}):Play()
		end)
		return petBtn
	end
	local ogContent = select(2, createCategory(UI.tabContents["Priority"], "OG PETS", 5))
	if RARITY_GROUPS["OG"] and #RARITY_GROUPS["OG"] > 0 then
		for i, petName in ipairs(RARITY_GROUPS["OG"]) do
			createPetRow(ogContent, petName, i, Color3.fromRGB(255, 200, 80))
		end
	else
		local noLbl = Instance.new("TextLabel", ogContent)
		noLbl.Size = UDim2.new(1, 0, 0, 22)
		noLbl.BackgroundTransparency = 1
		noLbl.Text = "No OG pets found"
		noLbl.TextColor3 = Theme.TextDim
		noLbl.Font = Enum.Font.Gotham
		noLbl.TextSize = 10
		noLbl.LayoutOrder = 1
	end
	local secretContent = select(2, createCategory(UI.tabContents["Priority"], "SECRET PETS", 6))
	if RARITY_GROUPS["Secret"] and #RARITY_GROUPS["Secret"] > 0 then
		for i, petName in ipairs(RARITY_GROUPS["Secret"]) do
			createPetRow(secretContent, petName, i, Color3.fromRGB(111, 167, 254))
		end
	else
		local noLbl = Instance.new("TextLabel", secretContent)
		noLbl.Size = UDim2.new(1, 0, 0, 22)
		noLbl.BackgroundTransparency = 1
		noLbl.Text = "No Secret pets found"
		noLbl.TextColor3 = Theme.TextDim
		noLbl.Font = Enum.Font.Gotham
		noLbl.TextSize = 10
		noLbl.LayoutOrder = 1
	end
end
UI.tabContents["ESP"] = createTab("ESP", false)
do
	local timerContent = select(2, createCategory(UI.tabContents["ESP"], "TIMERS", 1))
	UI.toggles.timerESPToggle = select(2, createToggle(timerContent, "Timer ESP", 1, config.timerESPEnabled))
	local playerContent = select(2, createCategory(UI.tabContents["ESP"], "PLAYER ESP", 2))
	UI.toggles.playerESPToggle = select(2, createToggle(playerContent, "Player ESP", 1, config.playerESPEnabled))
	UI.toggles.playerESPDistance = select(2, createToggle(playerContent, "Show Distance", 2, config.playerESPDistance))
	UI.toggles.nameESPToggle = select(2, createToggle(playerContent, "Name ESP", 3, config.nameESPEnabled))
	local brainrotContent = select(2, createCategory(UI.tabContents["ESP"], "BRAINROT ESP", 3))
	UI.toggles.brainrotESPToggle = select(2, createToggle(brainrotContent, "Brainrot ESP", 1, config.brainrotESPEnabled))
	UI.toggles.lineToHighestToggle = select(2, createToggle(brainrotContent, "Line to Highest Pet", 2, config.lineToHighestEnabled))
	UI.toggles.lineToStealingToggle = select(2, createToggle(brainrotContent, "Line to Stealing", 3, config.lineToStealingEnabled))
end
UI.tabContents["Config"] = createTab("Config", false)
do
	local allKeybindConfigKeys = {
		"toggleUiKey", "tpHighestKey", "quantumClonerKey", "tpToPetKey", 
		"grappleKey", "walkToBaseKey", "ragdollSelfKey", "kickKey", 
		"rejoinKey", "hitBrainrotKey", "adminPanelKey", "speedBoostKey",
		"autoDestroyTurretKey", "clickToAPKey", "proximityKey"
	}
	
	local function isKeybindInUse(keyName, excludeConfigKey)
		for _, configKey in ipairs(allKeybindConfigKeys) do
			if configKey ~= excludeConfigKey then
				if config[configKey] and config[configKey]:upper() == keyName:upper() then
					return true
				end
			end
		end
		return false
	end
	
	local function createKeybindRow(parent, labelText, configKey, order)
		local enabledKey = configKey .. "Enabled"
		if config[enabledKey] == nil then config[enabledKey] = true end
		
		local row = Instance.new("Frame", parent)
		row.Size = UDim2.new(1, 0, 0, 28)
		row.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
		row.LayoutOrder = order
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
		
		local toggleBox = Instance.new("Frame", row)
		toggleBox.Name = "ToggleBox"
		toggleBox.Size = UDim2.new(0, 16, 0, 16)
		toggleBox.Position = UDim2.new(0, 8, 0.5, -8)
		toggleBox.BackgroundColor3 = config[enabledKey] and Theme.Accent or Color3.fromRGB(0, 0, 0)
		Instance.new("UICorner", toggleBox).CornerRadius = UDim.new(0, 4)
		local toggleStroke = Instance.new("UIStroke", toggleBox)
		toggleStroke.Color = Color3.fromRGB(65, 65, 80)
		toggleStroke.Transparency = 0.3
		toggleStroke.Thickness = 1
		local check = Instance.new("ImageLabel", toggleBox)
		check.Name = "Check"
		check.Size = UDim2.new(0, 10, 0, 10)
		check.Position = UDim2.new(0.5, -5, 0.5, -5)
		check.BackgroundTransparency = 1
		check.Image = "rbxassetid://103083009202465"
		check.ImageColor3 = Color3.fromRGB(255, 255, 255)
		check.Visible = config[enabledKey]
		
		local toggleBtn = Instance.new("TextButton", row)
		toggleBtn.Size = UDim2.new(0, 24, 1, 0)
		toggleBtn.Position = UDim2.new(0, 0, 0, 0)
		toggleBtn.BackgroundTransparency = 1
		toggleBtn.Text = ""
		
		local lbl = Instance.new("TextLabel", row)
		lbl.Size = UDim2.new(0.5, 0, 1, 0)
		lbl.Position = UDim2.new(0, 30, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = labelText
		lbl.TextColor3 = config[enabledKey] and Theme.Text or Theme.TextDim
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 11
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		
		local btn = Instance.new("TextButton", row)
		btn.Size = UDim2.new(0, 55, 0, 20)
		btn.Position = UDim2.new(1, -60, 0.5, -10)
		btn.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
		btn.Text = config[configKey] or "?"
		btn.TextColor3 = config[enabledKey] and Theme.TextDim or Color3.fromRGB(0, 0, 0)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 10
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
		
		toggleBtn.MouseButton1Click:Connect(function()
			config[enabledKey] = not config[enabledKey]
			toggleBox.BackgroundColor3 = config[enabledKey] and Theme.Accent or Color3.fromRGB(0, 0, 0)
			check.Visible = config[enabledKey]
			row.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
			lbl.TextColor3 = config[enabledKey] and Theme.Text or Theme.TextDim
			btn.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
			btn.TextColor3 = config[enabledKey] and Theme.TextDim or Color3.fromRGB(0, 0, 0)
			saveConfig()
			if config.keybindsListEnabled and State.createKeybindsListGui then
				pcall(State.createKeybindsListGui)
			end
		end)
		
		btn.MouseButton1Click:Connect(function()
			if not config[enabledKey] then return end
			local oldKey = config[configKey]
			btn.Text = "..."
			btn.BackgroundColor3 = Theme.Green
			btn.TextColor3 = Theme.Text
			local conn conn = UserInputService.InputBegan:Connect(function(input, processed)
				if processed then return end
				if input.UserInputType == Enum.UserInputType.Keyboard then
					local newKey = input.KeyCode.Name
					if isKeybindInUse(newKey, configKey) then
						-- Key already in use, flash red and revert
						btn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
						btn.Text = "IN USE"
						task.delay(0.5, function()
							btn.Text = oldKey or "?"
							btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
							btn.TextColor3 = Theme.TextDim
						end)
					else
						config[configKey] = newKey
						btn.Text = newKey
						btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
						btn.TextColor3 = Theme.TextDim
						saveConfig()
						if config.keybindsListEnabled and State.createKeybindsListGui then
							pcall(State.createKeybindsListGui)
						end
					end
					conn:Disconnect()
				end
			end)
		end)
		return btn, enabledKey
	end
	local function createKeybindRowWithInfo(parent, labelText, configKey, order, infoText)
		local enabledKey = configKey .. "Enabled"
		if config[enabledKey] == nil then config[enabledKey] = true end
		
		local row = Instance.new("Frame", parent)
		row.Size = UDim2.new(1, 0, 0, 28)
		row.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
		row.LayoutOrder = order
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
		
		local toggleBox = Instance.new("Frame", row)
		toggleBox.Name = "ToggleBox"
		toggleBox.Size = UDim2.new(0, 16, 0, 16)
		toggleBox.Position = UDim2.new(0, 8, 0.5, -8)
		toggleBox.BackgroundColor3 = config[enabledKey] and Theme.Accent or Color3.fromRGB(0, 0, 0)
		Instance.new("UICorner", toggleBox).CornerRadius = UDim.new(0, 4)
		local toggleStroke = Instance.new("UIStroke", toggleBox)
		toggleStroke.Color = Color3.fromRGB(65, 65, 80)
		toggleStroke.Transparency = 0.3
		toggleStroke.Thickness = 1
		local check = Instance.new("ImageLabel", toggleBox)
		check.Name = "Check"
		check.Size = UDim2.new(0, 10, 0, 10)
		check.Position = UDim2.new(0.5, -5, 0.5, -5)
		check.BackgroundTransparency = 1
		check.Image = "rbxassetid://103083009202465"
		check.ImageColor3 = Color3.fromRGB(255, 255, 255)
		check.Visible = config[enabledKey]
		
		local toggleBtn = Instance.new("TextButton", row)
		toggleBtn.Size = UDim2.new(0, 24, 1, 0)
		toggleBtn.Position = UDim2.new(0, 0, 0, 0)
		toggleBtn.BackgroundTransparency = 1
		toggleBtn.Text = ""
		
		local lbl = Instance.new("TextLabel", row)
		lbl.Size = UDim2.new(0.4, -20, 1, 0)
		lbl.Position = UDim2.new(0, 30, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = labelText
		lbl.TextColor3 = config[enabledKey] and Theme.Text or Theme.TextDim
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 11
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		local infoBtn = Instance.new("TextButton", row)
		infoBtn.Size = UDim2.new(0, 14, 0, 14)
		infoBtn.Position = UDim2.new(0, 120, 0.5, -7)
		infoBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
		infoBtn.Text = "i"
		infoBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
		infoBtn.Font = Enum.Font.GothamBold
		infoBtn.TextSize = 9
		infoBtn.AutoButtonColor = false
		Instance.new("UICorner", infoBtn).CornerRadius = UDim.new(1, 0)
		local tooltipShowing = false
		local tooltip = Instance.new("Frame", row)
		tooltip.Name = "Tooltip"
		tooltip.Size = UDim2.new(0, 130, 0, 24)
		tooltip.Position = UDim2.new(0, 137, 0.5, -12)
		tooltip.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		tooltip.Visible = false
		tooltip.ZIndex = 50
		Instance.new("UICorner", tooltip).CornerRadius = UDim.new(0, 4)
		local tooltipStroke = Instance.new("UIStroke", tooltip)
		tooltipStroke.Color = Color3.fromRGB(45, 45, 65)
		tooltipStroke.Thickness = 1.5
		local tooltipText = Instance.new("TextLabel", tooltip)
		tooltipText.Size = UDim2.new(1, -8, 1, 0)
		tooltipText.Position = UDim2.new(0, 4, 0, 0)
		tooltipText.BackgroundTransparency = 1
		tooltipText.Text = infoText
		tooltipText.TextColor3 = Color3.fromRGB(180, 180, 180)
		tooltipText.Font = Enum.Font.Gotham
		tooltipText.TextSize = 9
		tooltipText.TextXAlignment = Enum.TextXAlignment.Left
		tooltipText.ZIndex = 51
		infoBtn.MouseEnter:Connect(function()
			tooltip.Visible = true
			infoBtn.BackgroundColor3 = Color3.fromRGB(120, 120, 120)
		end)
		infoBtn.MouseLeave:Connect(function()
			tooltip.Visible = false
			infoBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
		end)
		
		local btn = Instance.new("TextButton", row)
		btn.Size = UDim2.new(0, 55, 0, 20)
		btn.Position = UDim2.new(1, -60, 0.5, -10)
		btn.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
		btn.Text = config[configKey] or "?"
		btn.TextColor3 = config[enabledKey] and Theme.TextDim or Color3.fromRGB(0, 0, 0)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 10
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
		
		toggleBtn.MouseButton1Click:Connect(function()
			config[enabledKey] = not config[enabledKey]
			toggleBox.BackgroundColor3 = config[enabledKey] and Theme.Accent or Color3.fromRGB(0, 0, 0)
			check.Visible = config[enabledKey]
			row.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
			lbl.TextColor3 = config[enabledKey] and Theme.Text or Theme.TextDim
			btn.BackgroundColor3 = config[enabledKey] and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(0, 0, 0)
			btn.TextColor3 = config[enabledKey] and Theme.TextDim or Color3.fromRGB(0, 0, 0)
			saveConfig()
			if config.keybindsListEnabled and State.createKeybindsListGui then
				pcall(State.createKeybindsListGui)
			end
		end)
		
		btn.MouseButton1Click:Connect(function()
			if not config[enabledKey] then return end
			local oldKey = config[configKey]
			btn.Text = "..."
			btn.BackgroundColor3 = Theme.Green
			btn.TextColor3 = Theme.Text
			local conn conn = UserInputService.InputBegan:Connect(function(input, processed)
				if processed then return end
				if input.UserInputType == Enum.UserInputType.Keyboard then
					local newKey = input.KeyCode.Name
					if isKeybindInUse(newKey, configKey) then
						-- Key already in use, flash red and revert
						btn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
						btn.Text = "IN USE"
						task.delay(0.5, function()
							btn.Text = oldKey or "?"
							btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
							btn.TextColor3 = Theme.TextDim
						end)
					else
						config[configKey] = newKey
						btn.Text = newKey
						btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
						btn.TextColor3 = Theme.TextDim
						saveConfig()
						if config.keybindsListEnabled and State.createKeybindsListGui then
							pcall(State.createKeybindsListGui)
						end
					end
					conn:Disconnect()
				end
			end)
		end)
		return btn, enabledKey
	end
	local keybindContent = select(2, createCategory(UI.tabContents["Config"], "KEYBINDS", 1))
	UI.keybindRows = {}
	UI.keybindRows.toggleUiKey = createKeybindRow(keybindContent, "Toggle UI", "toggleUiKey", 1)
	UI.keybindRows.tpHighestKey = createKeybindRow(keybindContent, "TP Highest", "tpHighestKey", 2)
	UI.keybindRows.quantumClonerKey = createKeybindRow(keybindContent, "Insta Clone", "quantumClonerKey", 3)
	UI.keybindRows.tpToPetKey = createKeybindRowWithInfo(keybindContent, "Teleport To Pet", "tpToPetKey", 3.5, "U must be inside the base")
	UI.keybindRows.grappleKey = createKeybindRow(keybindContent, "Carpet Speed", "grappleKey", 4)
	UI.keybindRows.walkToBaseKey = createKeybindRow(keybindContent, "Walk to Base", "walkToBaseKey", 5)
	UI.keybindRows.ragdollSelfKey = createKeybindRow(keybindContent, "Ragdoll Self", "ragdollSelfKey", 5.5)
	UI.keybindRows.kickKey = createKeybindRow(keybindContent, "Kick Self", "kickKey", 6)
	UI.keybindRows.rejoinKey = createKeybindRow(keybindContent, "Rejoin", "rejoinKey", 7)
	UI.keybindRows.hitBrainrotKey = createKeybindRow(keybindContent, "Hit Brainrot", "hitBrainrotKey", 8)
	UI.keybindRows.adminPanelKey = createKeybindRow(keybindContent, "Admin Panel", "adminPanelKey", 9)
	UI.keybindRows.speedBoostKey = createKeybindRow(keybindContent, "Speed Boost", "speedBoostKey", 10)
	UI.keybindRows.autoDestroyTurretKey = createKeybindRow(keybindContent, "Auto Destroy Turret", "autoDestroyTurretKey", 11)
	UI.keybindRows.clickToAPKey = createKeybindRow(keybindContent, "Click to AP", "clickToAPKey", 12)
	UI.keybindRows.proximityKey = createKeybindRow(keybindContent, "Toggle Proximity", "proximityKey", 13)

	local actionsContent = select(2, createCategory(UI.tabContents["Config"], "ACTIONS", 2))
	UI.resetBtn = createBtn(actionsContent, "Reset Config", 1, Color3.fromRGB(150, 60, 60))
end
UI.tabContents["Server"] = createTab("Server", false)
do
	local actionsContent = select(2, createCategory(UI.tabContents["Server"], "ACTIONS", 1))
	UI.rejoinBtn = createBtn(actionsContent, "Rejoin Server", 1, Color3.fromRGB(55, 110, 195))
	UI.kickBtn = createBtn(actionsContent, "Kick Self", 2, Color3.fromRGB(150, 50, 50))
	local miscContent = select(2, createCategory(UI.tabContents["Server"], "MISC", 2))
	UI.toggles.serverFullClearToggle = select(2, createToggle(miscContent, "Server Full Clear", 1, config.serverFullClearEnabled))
end
UI.tabContents["Settings"] = createTab("Settings", false)
do
	local startupContent = select(2, createCategory(UI.tabContents["Settings"], "STARTUP", 1))
	UI.toggles.autoCloseGuiToggle = select(2, createToggle(startupContent, "Auto Close GUI", 1, config.autoCloseGui))

	local uiPositionsContent = select(2, createCategory(UI.tabContents["Settings"], "UI POSITIONS", 2))
	do
		local resetRow = Instance.new("Frame", uiPositionsContent)
		resetRow.Size = UDim2.new(1, 0, 0, 32)
		resetRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		resetRow.BackgroundTransparency = 0
		resetRow.LayoutOrder = 1
		Instance.new("UICorner", resetRow).CornerRadius = UDim.new(0, 6)
		local resetStroke = Instance.new("UIStroke", resetRow)
		resetStroke.Color = Color3.fromRGB(45, 45, 65)
		resetStroke.Thickness = 1.5

		UI.resetPositionsBtn = Instance.new("TextButton", resetRow)
		UI.resetPositionsBtn.Size = UDim2.new(1, -10, 1, -6)
		UI.resetPositionsBtn.Position = UDim2.new(0, 5, 0, 3)
		UI.resetPositionsBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		UI.resetPositionsBtn.Text = "Reset All UI Positions"
		UI.resetPositionsBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
		UI.resetPositionsBtn.Font = Enum.Font.GothamBold
		UI.resetPositionsBtn.TextSize = 11
		UI.resetPositionsBtn.AutoButtonColor = false
		Instance.new("UICorner", UI.resetPositionsBtn).CornerRadius = UDim.new(0, 4)
		local btnStroke = Instance.new("UIStroke", UI.resetPositionsBtn)
		btnStroke.Color = Color3.fromRGB(45, 45, 65)
		btnStroke.Thickness = 3

		UI.resetPositionsBtn.MouseEnter:Connect(function()
			TweenService:Create(UI.resetPositionsBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(0, 0, 0)}):Play()
		end)
		UI.resetPositionsBtn.MouseLeave:Connect(function()
			TweenService:Create(UI.resetPositionsBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(0, 0, 0)}):Play()
		end)

		UI.resetPositionsBtn.MouseButton1Click:Connect(function()
			config.mainPosX = nil
			config.mainPosY = nil
			config.miniGuiPosX = nil
			config.miniGuiPosY = nil
			config.bestBrainrotGuiPosX = nil
			config.bestBrainrotGuiPosY = nil
			config.stealSelectorPosX = nil
			config.stealSelectorPosY = nil
			config.adminPanelPosX = nil
			config.adminPanelPosY = nil
			config.speedPanelPosX = nil
			config.speedPanelPosY = nil
			config.jobIdPosX = nil
			config.jobIdPosY = nil
			config.mobileBtnPosX = nil
			config.mobileBtnPosY = nil
			saveConfig()
			if UI.main then UISystem.positionCenterBoth(UI.main) end
			if UI.stealSelector then UISystem.positionLeft(UI.stealSelector, 15, 450) end
			if UI.adminPanel and UI.adminPanel.main then UISystem.positionRight(UI.adminPanel.main, 15, 300) end
			if UI.miniGui then
				local container = UI.miniGui:FindFirstChild("Container")
				if container then UISystem.positionLeft(container, 15, 280) end
			end
			if UI.bestBrainrotGui then
				local container = UI.bestBrainrotGui:FindFirstChild("Container")
				if container then UISystem.positionLeft(container, 15, 125) end
			end
			if UI.jobIdJoinerGui then
				local container = UI.jobIdJoinerGui:FindFirstChild("Container")
				if container then UISystem.positionRight(container, 15, 175) end
			end
			if UI.speedPanelGui then
				local container = UI.speedPanelGui:FindFirstChild("Container")
				if container then UISystem.positionRight(container, 15, 580) end
			end
			UI.resetPositionsBtn.BackgroundColor3 = Color3.fromRGB(40, 90, 170)
			UI.resetPositionsBtn.Text = "Positions Reset!"
			TweenService:Create(btnStroke, TweenInfo.new(0.1), {Color = Color3.fromRGB(70, 125, 210)}):Play()
			task.delay(1, function()
				UI.resetPositionsBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
				UI.resetPositionsBtn.Text = "Reset All UI Positions"
				TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(0, 0, 0)}):Play()
			end)
		end)

		local resetAdminRow = Instance.new("Frame", uiPositionsContent)
		resetAdminRow.Size = UDim2.new(1, 0, 0, 32)
		resetAdminRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		resetAdminRow.BackgroundTransparency = 0
		resetAdminRow.LayoutOrder = 2
		Instance.new("UICorner", resetAdminRow).CornerRadius = UDim.new(0, 6)
		local resetAdminStroke = Instance.new("UIStroke", resetAdminRow)
		resetAdminStroke.Color = Color3.fromRGB(45, 45, 65)
		resetAdminStroke.Thickness = 1.5

		UI.resetAdminPosBtn = Instance.new("TextButton", resetAdminRow)
		UI.resetAdminPosBtn.Size = UDim2.new(1, -10, 1, -6)
		UI.resetAdminPosBtn.Position = UDim2.new(0, 5, 0, 3)
		UI.resetAdminPosBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		UI.resetAdminPosBtn.Text = "Reset Admin Panel Position"
		UI.resetAdminPosBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
		UI.resetAdminPosBtn.Font = Enum.Font.GothamBold
		UI.resetAdminPosBtn.TextSize = 11
		UI.resetAdminPosBtn.AutoButtonColor = false
		Instance.new("UICorner", UI.resetAdminPosBtn).CornerRadius = UDim.new(0, 4)
		local adminBtnStroke = Instance.new("UIStroke", UI.resetAdminPosBtn)
		adminBtnStroke.Color = Color3.fromRGB(45, 45, 65)
		adminBtnStroke.Thickness = 1.5

		UI.resetAdminPosBtn.MouseEnter:Connect(function()
			TweenService:Create(UI.resetAdminPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			TweenService:Create(adminBtnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(0, 0, 0)}):Play()
		end)
		UI.resetAdminPosBtn.MouseLeave:Connect(function()
			TweenService:Create(UI.resetAdminPosBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			TweenService:Create(adminBtnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(0, 0, 0)}):Play()
		end)

		UI.resetAdminPosBtn.MouseButton1Click:Connect(function()
			config.adminPanelPosX = nil
			config.adminPanelPosY = nil
			saveConfig()
			if UI.adminPanel and UI.adminPanel.main then
				UISystem.detectResolution()
				local panelW = 240
				local panelH = 340
				local centerX = (Screen.width - panelW) / 2
				local centerY = (Screen.height - panelH) / 2
				UI.adminPanel.main.Position = UDim2.new(0, centerX, 0, centerY)
				UI.adminPanel.main.Visible = true
			end
			UI.resetAdminPosBtn.BackgroundColor3 = Color3.fromRGB(40, 90, 170)
			UI.resetAdminPosBtn.Text = "Admin Panel Centered!"
			TweenService:Create(adminBtnStroke, TweenInfo.new(0.1), {Color = Color3.fromRGB(70, 125, 210)}):Play()
			task.delay(1, function()
				UI.resetAdminPosBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
				UI.resetAdminPosBtn.Text = "Reset Admin Panel Position"
				TweenService:Create(adminBtnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(0, 0, 0)}):Play()
			end)
		end)
	end

	local adminCategoryContent = select(2, createCategory(UI.tabContents["Settings"], "ADMIN", 3))
	UI.toggles.adminPanelToggle = select(2, createToggle(adminCategoryContent, "Admin Panel", 1, config.adminPanelEnabled))
	UI.toggles.clickToAPToggle = select(2, createToggle(adminCategoryContent, "Click to AP", 2, config.clickToAPEnabled))
	local adminCmdOptions = {"jail", "ragdoll", "rocket", "balloon", "jumpscare", "morph", "inverse", "nightvision", "tiny", "all"}
	UI.adminBtnDropdowns = {}
	local function createAdminBtnRow(parent, btnNum, order)
		local row = Instance.new("Frame", parent)
		row.Size = UDim2.new(1, 0, 0, 24)
		row.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		row.LayoutOrder = order
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
		local lbl = Instance.new("TextLabel", row)
		lbl.Size = UDim2.new(0.4, 0, 1, 0)
		lbl.Position = UDim2.new(0, 8, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = "Button " .. btnNum .. ":"
		lbl.TextColor3 = Theme.Text
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 10
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		local currentCmd = config["adminBtn" .. btnNum] or adminCmdOptions[btnNum]
		local dropBtn = Instance.new("TextButton", row)
		dropBtn.Size = UDim2.new(0.5, -5, 0, 18)
		dropBtn.Position = UDim2.new(0.48, 0, 0.5, -9)
		dropBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		dropBtn.Text = currentCmd
		dropBtn.TextColor3 = Theme.TextDim
		dropBtn.Font = Enum.Font.Gotham
		dropBtn.TextSize = 9
		dropBtn.AutoButtonColor = false
		Instance.new("UICorner", dropBtn).CornerRadius = UDim.new(0, 4)
		local dropList = Instance.new("Frame", UI.gui)
		dropList.Name = "AdminBtn" .. btnNum .. "Dropdown"
		dropList.Size = UDim2.new(0, 90, 0, 160)
		dropList.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		dropList.Visible = false
		dropList.ZIndex = 999
		Instance.new("UICorner", dropList).CornerRadius = UDim.new(0, 4)
		Instance.new("UIStroke", dropList).Color = Color3.fromRGB(0, 0, 0)
		local scroll = Instance.new("ScrollingFrame", dropList)
		scroll.Size = UDim2.new(1, -4, 1, -4)
		scroll.Position = UDim2.new(0, 2, 0, 2)
		scroll.BackgroundTransparency = 1
		scroll.BorderSizePixel = 0
		scroll.ScrollBarThickness = 3
		scroll.ScrollBarImageColor3 = Theme.Accent
		scroll.CanvasSize = UDim2.new(0, 0, 0, #adminCmdOptions * 22)
		Instance.new("UIListLayout", scroll).Padding = UDim.new(0, 2)
		for i, cmd in ipairs(adminCmdOptions) do
			local optBtn = Instance.new("TextButton", scroll)
			optBtn.Size = UDim2.new(1, -4, 0, 20)
			optBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
			optBtn.Text = cmd
			optBtn.TextColor3 = Theme.TextDim
			optBtn.Font = Enum.Font.Gotham
			optBtn.TextSize = 9
			optBtn.AutoButtonColor = false
			optBtn.LayoutOrder = i
			optBtn.ZIndex = 1000
			Instance.new("UICorner", optBtn).CornerRadius = UDim.new(0, 4)
			optBtn.MouseEnter:Connect(function() optBtn.BackgroundColor3 = Theme.Accent optBtn.TextColor3 = Theme.Text end)
			optBtn.MouseLeave:Connect(function() optBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) optBtn.TextColor3 = Theme.TextDim end)
			optBtn.MouseButton1Click:Connect(function()
				config["adminBtn" .. btnNum] = cmd
				dropBtn.Text = cmd
				dropList.Visible = false
				dropList:SetAttribute("OpenTime", 0)
				saveConfig()
				if UI.adminPanel and UI.adminPanel.refresh and UI.adminPanel.main and UI.adminPanel.main.Visible then
					task.spawn(UI.adminPanel.refresh)
				end
			end)
		end
		dropBtn.MouseButton1Click:Connect(function()
			for _, dd in pairs(UI.adminBtnDropdowns) do
				if dd.list ~= dropList then dd.list.Visible = false end
			end
			dropList.Position = UDim2.new(0, dropBtn.AbsolutePosition.X, 0, dropBtn.AbsolutePosition.Y + dropBtn.AbsoluteSize.Y + 2)
			dropList.Visible = not dropList.Visible
			if dropList.Visible then
				dropList:SetAttribute("OpenTime", tick())
			end
		end)
		UI.adminBtnDropdowns[btnNum] = {btn = dropBtn, list = dropList}
		return row
	end
	createAdminBtnRow(adminCategoryContent, 1, 3)
	createAdminBtnRow(adminCategoryContent, 2, 4)
	createAdminBtnRow(adminCategoryContent, 3, 5)
	createAdminBtnRow(adminCategoryContent, 4, 6)

	local blacklistRow = Instance.new("Frame", adminCategoryContent)
	blacklistRow.Size = UDim2.new(1, 0, 0, 32)
	blacklistRow.BackgroundColor3 = Theme.Content
	blacklistRow.BackgroundTransparency = 0.3
	blacklistRow.LayoutOrder = 7
	Instance.new("UICorner", blacklistRow).CornerRadius = UDim.new(0, 6)
	local blacklistLbl = Instance.new("TextLabel", blacklistRow)
	blacklistLbl.Size = UDim2.new(0, 70, 1, 0)
	blacklistLbl.Position = UDim2.new(0, 8, 0, 0)
	blacklistLbl.BackgroundTransparency = 1
	blacklistLbl.Text = "Blacklist:"
	blacklistLbl.TextColor3 = Theme.TextDim
	blacklistLbl.Font = Enum.Font.Gotham
	blacklistLbl.TextSize = 11
	blacklistLbl.TextXAlignment = Enum.TextXAlignment.Left
	local blacklistInput = Instance.new("TextBox", blacklistRow)
	blacklistInput.Size = UDim2.new(1, -120, 0, 22)
	blacklistInput.Position = UDim2.new(0, 70, 0.5, -11)
	blacklistInput.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	blacklistInput.BackgroundTransparency = 0.3
	blacklistInput.Text = ""
	blacklistInput.PlaceholderText = "Username..."
	blacklistInput.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
	blacklistInput.TextColor3 = Theme.Text
	blacklistInput.Font = Enum.Font.Gotham
	blacklistInput.TextSize = 10
	blacklistInput.ClearTextOnFocus = false
	blacklistInput.TextXAlignment = Enum.TextXAlignment.Left
	Instance.new("UICorner", blacklistInput).CornerRadius = UDim.new(0, 4)
	Instance.new("UIPadding", blacklistInput).PaddingLeft = UDim.new(0, 6)
	local blacklistAddBtn = Instance.new("TextButton", blacklistRow)
	blacklistAddBtn.Size = UDim2.new(0, 32, 0, 22)
	blacklistAddBtn.Position = UDim2.new(1, -40, 0.5, -11)
	blacklistAddBtn.BackgroundColor3 = Theme.Off
	blacklistAddBtn.Text = "+"
	blacklistAddBtn.TextColor3 = Theme.Text
	blacklistAddBtn.Font = Enum.Font.GothamBold
	blacklistAddBtn.TextSize = 14
	blacklistAddBtn.AutoButtonColor = false
	Instance.new("UICorner", blacklistAddBtn).CornerRadius = UDim.new(0, 4)
	local addBtnStroke = Instance.new("UIStroke", blacklistAddBtn)
	addBtnStroke.Color = Theme.Border
	addBtnStroke.Thickness = 1
	addBtnStroke.Transparency = 0.5
	blacklistAddBtn.MouseEnter:Connect(function()
		TweenService:Create(blacklistAddBtn, TweenInfo.new(0.15), {BackgroundColor3 = Theme.Panel}):Play()
		TweenService:Create(addBtnStroke, TweenInfo.new(0.15), {Color = Theme.Accent, Transparency = 0.3}):Play()
	end)
	blacklistAddBtn.MouseLeave:Connect(function()
		TweenService:Create(blacklistAddBtn, TweenInfo.new(0.15), {BackgroundColor3 = Theme.Off}):Play()
		TweenService:Create(addBtnStroke, TweenInfo.new(0.15), {Color = Theme.Border, Transparency = 0.5}):Play()
	end)

	local blacklistListContainer = Instance.new("Frame", adminCategoryContent)
	blacklistListContainer.Size = UDim2.new(1, 0, 0, 0)
	blacklistListContainer.BackgroundTransparency = 1
	blacklistListContainer.LayoutOrder = 8
	blacklistListContainer.AutomaticSize = Enum.AutomaticSize.Y
	local blacklistListLayout = Instance.new("UIListLayout", blacklistListContainer)
	blacklistListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	blacklistListLayout.Padding = UDim.new(0, 4)

	local function refreshBlacklistDisplay()
		for _, child in ipairs(blacklistListContainer:GetChildren()) do
			if child:IsA("Frame") then
				child:Destroy()
			end
		end
		for i, username in ipairs(config.adminPanelBlacklist) do
			local entryFrame = Instance.new("Frame", blacklistListContainer)
			entryFrame.Size = UDim2.new(1, 0, 0, 26)
			entryFrame.BackgroundColor3 = Theme.Content
			entryFrame.BackgroundTransparency = 0.3
			entryFrame.LayoutOrder = i
			Instance.new("UICorner", entryFrame).CornerRadius = UDim.new(0, 4)
			local nameLbl = Instance.new("TextLabel", entryFrame)
			nameLbl.Size = UDim2.new(1, -40, 1, 0)
			nameLbl.Position = UDim2.new(0, 10, 0, 0)
			nameLbl.BackgroundTransparency = 1
			nameLbl.Text = username
			nameLbl.TextColor3 = Theme.Text
			nameLbl.Font = Enum.Font.GothamMedium
			nameLbl.TextSize = 11
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left
			nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
			local removeBtn = Instance.new("TextButton", entryFrame)
			removeBtn.Size = UDim2.new(0, 22, 0, 22)
			removeBtn.Position = UDim2.new(1, -28, 0.5, -11)
			removeBtn.BackgroundColor3 = Theme.Off
			removeBtn.Text = "Ã—"
			removeBtn.TextColor3 = Theme.Text
			removeBtn.Font = Enum.Font.GothamBold
			removeBtn.TextSize = 14
			removeBtn.AutoButtonColor = false
			Instance.new("UICorner", removeBtn).CornerRadius = UDim.new(0, 4)
			local removeBtnStroke = Instance.new("UIStroke", removeBtn)
			removeBtnStroke.Color = Theme.Border
			removeBtnStroke.Thickness = 1
			removeBtnStroke.Transparency = 0.5
			removeBtn.MouseEnter:Connect(function()
				TweenService:Create(removeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Theme.Panel}):Play()
				TweenService:Create(removeBtnStroke, TweenInfo.new(0.15), {Color = Theme.Accent, Transparency = 0.3}):Play()
			end)
			removeBtn.MouseLeave:Connect(function()
				TweenService:Create(removeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Theme.Off}):Play()
				TweenService:Create(removeBtnStroke, TweenInfo.new(0.15), {Color = Theme.Border, Transparency = 0.5}):Play()
			end)
			removeBtn.MouseButton1Click:Connect(function()
				for j, name in ipairs(config.adminPanelBlacklist) do
					if name:lower() == username:lower() then
						table.remove(config.adminPanelBlacklist, j)
						saveConfig()
						local plr = Players:FindFirstChild(username)
						if plr and plr ~= player and UI.adminPanel.resetPool and UI.adminPanel.createEntry then
							UI.adminPanel.resetPool(plr)
							UI.adminPanel.createEntry(plr)
						end
						break
					end
				end
				refreshBlacklistDisplay()
			end)
		end
	end

	blacklistAddBtn.MouseButton1Click:Connect(function()
		local username = blacklistInput.Text:gsub("%s+", "")
		if username == "" then return end
		if UI.adminPanel.isBlacklisted(username) then
			blacklistInput.Text = ""
			return
		end
		table.insert(config.adminPanelBlacklist, username)
		saveConfig()
		blacklistInput.Text = ""
		if UI.adminPanel.playerList then
			local entry = UI.adminPanel.playerList:FindFirstChild("Player_" .. username)
			if entry then
				TweenService:Create(entry, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
				task.delay(0.2, function() pcall(function() entry:Destroy() end) end)
			end
		end
		if UI.adminPanel.entries then
			UI.adminPanel.entries[username] = nil
		end
		refreshBlacklistDisplay()
	end)

	refreshBlacklistDisplay()

	-- Proximity Range Slider
	local proximityRangeRow = Instance.new("Frame", adminCategoryContent)
	proximityRangeRow.Size = UDim2.new(1, 0, 0, 40)
	proximityRangeRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	proximityRangeRow.LayoutOrder = 100
	Instance.new("UICorner", proximityRangeRow).CornerRadius = UDim.new(0, 4)
	
	local proximityLabel = Instance.new("TextLabel", proximityRangeRow)
	proximityLabel.Size = UDim2.new(0.5, 0, 0, 16)
	proximityLabel.Position = UDim2.new(0, 8, 0, 4)
	proximityLabel.BackgroundTransparency = 1
	proximityLabel.Text = "Proximity Range:"
	proximityLabel.TextColor3 = Theme.Text
	proximityLabel.Font = Enum.Font.Gotham
	proximityLabel.TextSize = 10
	proximityLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	local proximityValueLbl = Instance.new("TextLabel", proximityRangeRow)
	proximityValueLbl.Size = UDim2.new(0.3, 0, 0, 16)
	proximityValueLbl.Position = UDim2.new(0.7, -8, 0, 4)
	proximityValueLbl.BackgroundTransparency = 1
	proximityValueLbl.Text = tostring(config.proximityRange or 60) .. " studs"
	proximityValueLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	proximityValueLbl.Font = Enum.Font.GothamBold
	proximityValueLbl.TextSize = 10
	proximityValueLbl.TextXAlignment = Enum.TextXAlignment.Right
	
	local proximitySliderBg = Instance.new("Frame", proximityRangeRow)
	proximitySliderBg.Size = UDim2.new(1, -16, 0, 6)
	proximitySliderBg.Position = UDim2.new(0, 8, 0, 26)
	proximitySliderBg.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	Instance.new("UICorner", proximitySliderBg).CornerRadius = UDim.new(1, 0)
	
	local proximitySliderFill = Instance.new("Frame", proximitySliderBg)
	proximitySliderFill.Size = UDim2.new(((config.proximityRange or 60) - 10) / 190, 0, 1, 0)
	proximitySliderFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Instance.new("UICorner", proximitySliderFill).CornerRadius = UDim.new(1, 0)
	
	local proximitySliderKnob = Instance.new("Frame", proximitySliderBg)
	proximitySliderKnob.Size = UDim2.new(0, 12, 0, 12)
	proximitySliderKnob.Position = UDim2.new(((config.proximityRange or 60) - 10) / 190, -6, 0.5, -6)
	proximitySliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Instance.new("UICorner", proximitySliderKnob).CornerRadius = UDim.new(1, 0)
	
	local proximitySliderInput = Instance.new("TextButton", proximitySliderBg)
	proximitySliderInput.Size = UDim2.new(1, 0, 1, 16)
	proximitySliderInput.Position = UDim2.new(0, 0, 0, -8)
	proximitySliderInput.BackgroundTransparency = 1
	proximitySliderInput.Text = ""
	
	local draggingProximitySlider = false
	proximitySliderInput.MouseButton1Down:Connect(function()
		draggingProximitySlider = true
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingProximitySlider = false
		end
	end)
	local function updateProximitySlider(inputPos)
		local sliderAbsPos = proximitySliderBg.AbsolutePosition.X
		local sliderWidth = proximitySliderBg.AbsoluteSize.X
		local relativeX = math.clamp((inputPos.X - sliderAbsPos) / sliderWidth, 0, 1)
		local newRange = math.floor(10 + relativeX * 190)
		config.proximityRange = newRange
		if UI.adminPanel then
			UI.adminPanel.proximityRange = newRange
		end
		proximityValueLbl.Text = tostring(newRange) .. " studs"
		proximitySliderFill.Size = UDim2.new(relativeX, 0, 1, 0)
		proximitySliderKnob.Position = UDim2.new(relativeX, -6, 0.5, -6)
		saveConfig()
	end
	proximitySliderInput.MouseButton1Down:Connect(function()
		local mouse = player:GetMouse()
		updateProximitySlider(Vector2.new(mouse.X, mouse.Y))
	end)
	RunService.Heartbeat:Connect(function()
		if draggingProximitySlider then
			local mouse = player:GetMouse()
			updateProximitySlider(Vector2.new(mouse.X, mouse.Y))
		end
	end)

	-- Proximity Visualizer Toggle
	UI.toggles.proximityVisualizerToggle = select(2, createToggle(adminCategoryContent, "Proximity Visualizer", 101, config.proximityVisualizerEnabled))
	UI.toggles.proximityVisualizerToggle.MouseButton1Click:Connect(function()
		config.proximityVisualizerEnabled = not config.proximityVisualizerEnabled
		setToggle(UI.toggles.proximityVisualizerToggle, config.proximityVisualizerEnabled)
		if UI.adminPanel.proximityEnabled then
			if config.proximityVisualizerEnabled then
				UI.adminPanel.createVisualizer()
			else
				UI.adminPanel.destroyVisualizer()
			end
		end
		saveConfig()
	end)

	local discordCategoryContent = select(2, createCategory(UI.tabContents["Settings"], "DISCORD", 4))
	do
		local discordRow = Instance.new("Frame", discordCategoryContent)
		discordRow.Size = UDim2.new(1, 0, 0, 32)
		discordRow.BackgroundColor3 = Theme.Content
		discordRow.BackgroundTransparency = 0.3
		discordRow.LayoutOrder = 1
		Instance.new("UICorner", discordRow).CornerRadius = UDim.new(0, 6)
		local linkLbl = Instance.new("TextLabel", discordRow)
		linkLbl.Size = UDim2.new(1, -65, 1, 0)
		linkLbl.Position = UDim2.new(0, 10, 0, 0)
		linkLbl.BackgroundTransparency = 1
		linkLbl.Text = "discord.gg/nordichub"
		linkLbl.TextColor3 = Theme.Text
		linkLbl.Font = Enum.Font.GothamMedium
		linkLbl.TextSize = 11
		linkLbl.TextXAlignment = Enum.TextXAlignment.Left
		UI.discordBtn = Instance.new("TextButton", discordRow)
		UI.discordBtn.Size = UDim2.new(0, 45, 0, 20)
		UI.discordBtn.Position = UDim2.new(1, -53, 0.5, -10)
		UI.discordBtn.BackgroundColor3 = Theme.Green
		UI.discordBtn.Text = "Copy"
		UI.discordBtn.TextColor3 = Theme.Text
		UI.discordBtn.Font = Enum.Font.GothamBold
		UI.discordBtn.TextSize = 9
		UI.discordBtn.AutoButtonColor = false
		Instance.new("UICorner", UI.discordBtn).CornerRadius = UDim.new(0, 4)
	end
	local creditsCategoryContent = select(2, createCategory(UI.tabContents["Settings"], "CREDITS", 5))
	do
		local creditLbl = Instance.new("TextLabel", creditsCategoryContent)
		creditLbl.Size = UDim2.new(1, 0, 0, 24)
		creditLbl.BackgroundColor3 = Theme.Content
		creditLbl.BackgroundTransparency = 0.3
		creditLbl.Text = "  @nordic.lua"
		creditLbl.TextColor3 = Theme.Text
		creditLbl.Font = Enum.Font.GothamMedium
		creditLbl.TextSize = 11
		creditLbl.TextXAlignment = Enum.TextXAlignment.Left
		creditLbl.LayoutOrder = 1
		Instance.new("UICorner", creditLbl).CornerRadius = UDim.new(0, 6)
	end
end
end

if autoUIScale and autoUIScale ~= 1 then
	task.spawn(function()
		task.wait(0.1)
		local function applyUIScale(gui, scale)
			if not gui then return end
			local uiScale = gui:FindFirstChildOfClass("UIScale")
			if not uiScale then
				uiScale = Instance.new("UIScale", gui)
			end
			uiScale.Scale = scale
		end
		applyUIScale(UI.gui, autoUIScale)
		if UI.topBarGui then applyUIScale(UI.topBarGui, autoUIScale) end
		if UI.miniGui then applyUIScale(UI.miniGui, autoUIScale) end
		if UI.bestBrainrotGui then applyUIScale(UI.bestBrainrotGui, autoUIScale) end
		if UI.speedPanelGui then applyUIScale(UI.speedPanelGui, autoUIScale) end
		if UI.jobIdJoinerGui then applyUIScale(UI.jobIdJoinerGui, autoUIScale) end
		if UI.mobileButtonsGui then applyUIScale(UI.mobileButtonsGui, autoUIScale) end
		if UI.flightHoldStopGui then applyUIScale(UI.flightHoldStopGui, autoUIScale) end
	end)
end

UI.discordBtn.MouseButton1Click:Connect(function()
	if setclipboard then
		setclipboard("discord.gg/nordichub")
		UI.discordBtn.Text = "Copied!"
		UI.discordBtn.TextColor3 = Theme.On
		task.delay(1.5, function()
			UI.discordBtn.Text = "Copy"
			UI.discordBtn.TextColor3 = Theme.Text
		end)
	end
end)
UI.adminPanel = {
	cooldowns = { rocket = 120, ragdoll = 30, balloon = 30, inverse = 60, nightvision = 60, jail = 60, tiny = 60, jumpscare = 60, morph = 60 },
	lastUse = {},
	commands = {"balloon", "jumpscare", "morph", "inverse", "nightvision", "tiny", "jail", "ragdoll", "rocket"},
	lastHit = {},
	playerPools = {},
	remote = nil,
	proximityEnabled = false,
	proximityRange = 60,
	proximityConnection = nil,
	proximityVisualizer = nil,
	visualizerConnection = nil,
	proximityHitPlayers = {},
	notifCleanerConnection = nil,
	notifContainer = nil,
}

-- Admin notification cleaner - removes "Successfully executed" and "ran X on you" popups instantly
UI.adminPanel.notifCleanerRunning = false
UI.adminPanel.notifCleanerConnections = {}

UI.adminPanel.showAttackedNotif = function(attackerName, cmd)
	if not UI.adminPanel.notifContainer or not UI.adminPanel.notifContainer.Parent then
		UI.adminPanel.createNotifContainer()
	end
	
	local notif = Instance.new("Frame")
	notif.Name = "AttackedNotif_" .. tick()
	notif.Size = UDim2.new(1, 0, 0, 36)
	notif.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	notif.BackgroundTransparency = 0.3
	notif.BorderSizePixel = 0
	notif.LayoutOrder = -tick()
	notif.ClipsDescendants = true
	Instance.new("UICorner", notif).CornerRadius = UDim.new(0, 6)
	
	local stroke = Instance.new("UIStroke", notif)
	stroke.Color = Color3.fromRGB(60, 35, 35)
	stroke.Thickness = 1
	stroke.Transparency = 0.5
	
	-- Left accent bar (red for incoming attack)
	local accentBar = Instance.new("Frame", notif)
	accentBar.Size = UDim2.new(0, 3, 1, 0)
	accentBar.Position = UDim2.new(0, 0, 0, 0)
	accentBar.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
	accentBar.BorderSizePixel = 0
	
	-- Single label with full text: "username COMMAND you"
	local textLabel = Instance.new("TextLabel", notif)
	textLabel.Size = UDim2.new(1, -20, 1, 0)
	textLabel.Position = UDim2.new(0, 12, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = attackerName .. " " .. cmd:upper() .. "'d you"
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.Font = Enum.Font.GothamMedium
	textLabel.TextSize = 11
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.TextTruncate = Enum.TextTruncate.AtEnd
	
	-- Animate in
	notif.Position = UDim2.new(1, 50, 0, 0)
	notif.Parent = UI.adminPanel.notifContainer
	
	TweenService:Create(notif, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.new(0, 0, 0, 0)
	}):Play()
	
	-- Fade out and remove
	task.delay(2.5, function()
		if notif and notif.Parent then
			TweenService:Create(notif, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(1, 50, 0, 0),
				BackgroundTransparency = 1
			}):Play()
			TweenService:Create(stroke, TweenInfo.new(0.25), {Transparency = 1}):Play()
			TweenService:Create(accentBar, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
			task.delay(0.3, function()
				if notif and notif.Parent then
					notif:Destroy()
				end
			end)
		end
	end)
end

UI.adminPanel.startNotifCleaner = function()
	if UI.adminPanel.notifCleanerRunning then return end
	UI.adminPanel.notifCleanerRunning = true
	
	local playerGui = player:FindFirstChild("PlayerGui")
	if not playerGui then return end
	
	local function parseAttack(text)
		-- Parse "username ran "command" on you!"
		local attacker, cmd = text:match("(.+) ran \"(.+)\" on you")
		return attacker, cmd
	end
	
	local function shouldRemove(text)
		if not text then return false, nil, nil end
		if text:find("Successfully executed") then return true, nil, nil end
		if text:find("ran \"") and text:find("\" on you") then 
			local attacker, cmd = parseAttack(text)
			return true, attacker, cmd
		end
		return false, nil, nil
	end
	
	-- Clean any existing ones first
	pcall(function()
		for _, gui in ipairs(playerGui:GetChildren()) do
			if gui:IsA("ScreenGui") and not gui.Name:find("Nordic") then
				for _, desc in ipairs(gui:GetDescendants()) do
					if (desc:IsA("TextLabel") or desc:IsA("TextButton")) and desc.Text then
						local remove, attacker, cmd = shouldRemove(desc.Text)
						if remove then
							if attacker and cmd then
								UI.adminPanel.showAttackedNotif(attacker, cmd)
							end
							desc.Visible = false
							pcall(function() desc:Destroy() end)
						end
					end
				end
			end
		end
	end)
	
	-- Watch for new ones being added
	local function checkAndDestroy(desc)
		if (desc:IsA("TextLabel") or desc:IsA("TextButton")) then
			task.defer(function()
				if desc and desc.Parent and desc.Text then
					local remove, attacker, cmd = shouldRemove(desc.Text)
					if remove then
						if attacker and cmd then
							UI.adminPanel.showAttackedNotif(attacker, cmd)
						end
						desc.Visible = false
						pcall(function() desc:Destroy() end)
					end
				end
			end)
		end
	end
	
	-- Connect to each existing ScreenGui
	for _, gui in ipairs(playerGui:GetChildren()) do
		if gui:IsA("ScreenGui") and not gui.Name:find("Nordic") then
			local conn = gui.DescendantAdded:Connect(checkAndDestroy)
			table.insert(UI.adminPanel.notifCleanerConnections, conn)
		end
	end
	
	-- Watch for new ScreenGuis
	local guiConn = playerGui.ChildAdded:Connect(function(gui)
		if gui:IsA("ScreenGui") and not gui.Name:find("Nordic") then
			local conn = gui.DescendantAdded:Connect(checkAndDestroy)
			table.insert(UI.adminPanel.notifCleanerConnections, conn)
		end
	end)
	table.insert(UI.adminPanel.notifCleanerConnections, guiConn)
end

UI.adminPanel.stopNotifCleaner = function()
	UI.adminPanel.notifCleanerRunning = false
	for _, conn in ipairs(UI.adminPanel.notifCleanerConnections) do
		pcall(function() conn:Disconnect() end)
	end
	UI.adminPanel.notifCleanerConnections = {}
end

-- Sexy notification system for AP commands
UI.adminPanel.createNotifContainer = function()
	if UI.adminPanel.notifContainer and UI.adminPanel.notifContainer.Parent then return end
	
	local notifGui = Instance.new("ScreenGui")
	notifGui.Name = "APNotifications"
	notifGui.ResetOnSpawn = false
	notifGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	notifGui.DisplayOrder = 9998
	notifGui.Parent = pgui
	
	local container = Instance.new("Frame", notifGui)
	container.Name = "NotifContainer"
	container.Size = UDim2.new(0, 220, 1, -20)
	container.Position = UDim2.new(1, -230, 0, 10)
	container.BackgroundTransparency = 1
	container.ClipsDescendants = false
	
	local layout = Instance.new("UIListLayout", container)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 6)
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	
	UI.adminPanel.notifContainer = container
end

UI.adminPanel.showNotif = function(targetName, cmd)
	if not UI.adminPanel.notifContainer or not UI.adminPanel.notifContainer.Parent then
		UI.adminPanel.createNotifContainer()
	end
	
	local notif = Instance.new("Frame")
	notif.Name = "Notif_" .. tick()
	notif.Size = UDim2.new(1, 0, 0, 36)
	notif.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	notif.BackgroundTransparency = 0.3
	notif.BorderSizePixel = 0
	notif.LayoutOrder = -tick()
	notif.ClipsDescendants = true
	Instance.new("UICorner", notif).CornerRadius = UDim.new(0, 6)
	
	local stroke = Instance.new("UIStroke", notif)
	stroke.Color = Color3.fromRGB(0, 0, 0)
	stroke.Thickness = 1
	stroke.Transparency = 0.5
	
	-- Left accent bar (black)
	local accentBar = Instance.new("Frame", notif)
	accentBar.Size = UDim2.new(0, 3, 1, 0)
	accentBar.Position = UDim2.new(0, 0, 0, 0)
	accentBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	accentBar.BorderSizePixel = 0
	
	-- Command label (white)
	local cmdLabel = Instance.new("TextLabel", notif)
	cmdLabel.Size = UDim2.new(0, 80, 1, 0)
	cmdLabel.Position = UDim2.new(0, 12, 0, 0)
	cmdLabel.BackgroundTransparency = 1
	cmdLabel.Text = cmd:upper()
	cmdLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	cmdLabel.Font = Enum.Font.GothamBold
	cmdLabel.TextSize = 11
	cmdLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	-- Target label
	local targetLabel = Instance.new("TextLabel", notif)
	targetLabel.Size = UDim2.new(1, -100, 1, 0)
	targetLabel.Position = UDim2.new(0, 95, 0, 0)
	targetLabel.BackgroundTransparency = 1
	targetLabel.Text = targetName
	targetLabel.TextColor3 = Color3.fromRGB(160, 160, 160)
	targetLabel.Font = Enum.Font.GothamMedium
	targetLabel.TextSize = 11
	targetLabel.TextXAlignment = Enum.TextXAlignment.Left
	targetLabel.TextTruncate = Enum.TextTruncate.AtEnd
	
	-- Animate in
	notif.Position = UDim2.new(1, 50, 0, 0)
	notif.Parent = UI.adminPanel.notifContainer
	
	TweenService:Create(notif, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.new(0, 0, 0, 0)
	}):Play()
	
	-- Fade out and remove
	task.delay(2, function()
		if notif and notif.Parent then
			TweenService:Create(notif, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(1, 50, 0, 0),
				BackgroundTransparency = 1
			}):Play()
			TweenService:Create(stroke, TweenInfo.new(0.25), {Transparency = 1}):Play()
			TweenService:Create(accentBar, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
			task.delay(0.3, function()
				if notif and notif.Parent then
					notif:Destroy()
				end
			end)
		end
	end)
end

-- Start cleaner immediately
UI.adminPanel.startNotifCleaner()
UI.adminPanel.createNotifContainer()
UI.adminPanel.findRemote = function()
	return true
end
UI.adminPanel.isOnCooldown = function(cmd)
	local last = UI.adminPanel.lastUse[cmd]
	if not last then return false end
	return (tick() - last) < (UI.adminPanel.cooldowns[cmd] or 0)
end
UI.adminPanel.executeCmd = function(targetPlayer, cmd)
	local targetName = targetPlayer.Name
	pcall(function()
		local panel = player.PlayerGui:FindFirstChild("AdminPanel")
		if not panel then return end
		local ap = panel:FindFirstChild("AdminPanel")
		if not ap then return end
		local cmdBox = ap:FindFirstChild("CommandBox")
		if not cmdBox then return end
		local tb = cmdBox:FindFirstChild("TextBox")
		if not tb then return end
		tb.Text = ";" .. cmd .. " " .. targetName
		task.wait(0.01)
		for _, conn in getconnections(tb.FocusLost) do
			conn:Fire(true)
		end
	end)
	if UI.adminPanel.showNotif then
		pcall(function() UI.adminPanel.showNotif(targetName, cmd) end)
	end
end
UI.adminPanel.resetPool = function(plr)
	UI.adminPanel.playerPools[plr] = {}
	for _, c in ipairs(UI.adminPanel.commands) do table.insert(UI.adminPanel.playerPools[plr], c) end
	for i = #UI.adminPanel.playerPools[plr], 2, -1 do
		local j = math.random(i)
		UI.adminPanel.playerPools[plr][i], UI.adminPanel.playerPools[plr][j] = UI.adminPanel.playerPools[plr][j], UI.adminPanel.playerPools[plr][i]
	end
end
UI.adminPanel.main = Instance.new("Frame")
UI.adminPanel.main.Name = GUI_NAMES.admin
UI.adminPanel.main.Size = UDim2.new(0, 300, 0, 420)
UI.adminPanel.main.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
UI.adminPanel.main.BackgroundTransparency = 0.1
UI.adminPanel.main.Visible = false
UI.adminPanel.main.Parent = UI.gui
UI.adminPanel.main.ClipsDescendants = true
Instance.new("UICorner", UI.adminPanel.main).CornerRadius = UDim.new(0, 12)
do
	local stroke = Instance.new("UIStroke", UI.adminPanel.main)
	stroke.Color = Color3.fromRGB(0, 0, 0)
	stroke.Thickness = 1.5
	stroke.Transparency = 0.3
end
UI.adminPanel.titleBar = Instance.new("Frame", UI.adminPanel.main)
UI.adminPanel.titleBar.Size = UDim2.new(1, 0, 0, 38)
UI.adminPanel.titleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
UI.adminPanel.titleBar.BackgroundTransparency = 0.1
UI.adminPanel.titleBar.Active = true
Instance.new("UICorner", UI.adminPanel.titleBar).CornerRadius = UDim.new(0, 12)

UISystem.positionRight(UI.adminPanel.main, 15, 300, "adminPanelPosX", "adminPanelPosY")
DragSystem.makeDraggable(UI.adminPanel.main, UI.adminPanel.titleBar, "adminPanelPosX", "adminPanelPosY")

local adminTitleLine = Instance.new("Frame", UI.adminPanel.titleBar)
adminTitleLine.Size = UDim2.new(1, -24, 0, 1)
adminTitleLine.Position = UDim2.new(0, 12, 1, -1)
adminTitleLine.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
adminTitleLine.BackgroundTransparency = 0.5
adminTitleLine.BorderSizePixel = 0
local adminAccent = Instance.new("Frame", UI.adminPanel.titleBar)
adminAccent.Size = UDim2.new(0, 4, 0, 18)
adminAccent.Position = UDim2.new(0, 12, 0.5, -9)
adminAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
adminAccent.BorderSizePixel = 0
Instance.new("UICorner", adminAccent).CornerRadius = UDim.new(0, 2)
local titleLbl = Instance.new("TextLabel", UI.adminPanel.titleBar)
titleLbl.Size = UDim2.new(1, -50, 0, 38)
titleLbl.Position = UDim2.new(0, 22, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "Admin Panel"
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 14
titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.TextYAlignment = Enum.TextYAlignment.Center

State.createToggle = createToggle
State.titleHeight = titleHeight
State.titleLbl = titleLbl
end -- do/end scope block

do -- scope block to reduce local register count
local HitBrainrot = State.HitBrainrot
local createToggle = State.createToggle
local titleHeight = State.titleHeight
local titleLbl = State.titleLbl

local closeBtn = Instance.new("TextButton", UI.adminPanel.titleBar)
closeBtn.Size = UDim2.new(0, 26, 0, 26)
closeBtn.Position = UDim2.new(1, -34, 0.5, -13)
closeBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
closeBtn.BackgroundTransparency = 0.3
closeBtn.Text = "Ã—"
closeBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.AutoButtonColor = false
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
local closeBtnStroke = Instance.new("UIStroke", closeBtn)
closeBtnStroke.Color = Color3.fromRGB(45, 45, 65)
closeBtnStroke.Transparency = 0.5
closeBtnStroke.Thickness = 1
closeBtn.MouseEnter:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(180, 50, 50), BackgroundTransparency = 0, TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
	TweenService:Create(closeBtnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(200, 70, 70), Transparency = 0.2}):Play()
end)
closeBtn.MouseLeave:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26), BackgroundTransparency = 0.3, TextColor3 = Color3.fromRGB(180, 180, 180)}):Play()
	TweenService:Create(closeBtnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(0, 0, 0), Transparency = 0.5}):Play()
end)
closeBtn.MouseButton1Click:Connect(function()
	UI.adminPanel.hide()
end)
local infoContainer = Instance.new("Frame", UI.adminPanel.main)
infoContainer.Size = UDim2.new(1, -20, 0, 44)
infoContainer.Position = UDim2.new(0, 10, 0, 44)
infoContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
infoContainer.BackgroundTransparency = 0.1
Instance.new("UICorner", infoContainer).CornerRadius = UDim.new(0, 8)
local infoStroke = Instance.new("UIStroke", infoContainer)
infoStroke.Color = Color3.fromRGB(45, 45, 65)
infoStroke.Transparency = 0.5
infoStroke.Thickness = 1
UI.adminPanel.baseOwnerLbl = Instance.new("TextLabel", infoContainer)
UI.adminPanel.baseOwnerLbl.Size = UDim2.new(1, -12, 0, 16)
UI.adminPanel.baseOwnerLbl.Position = UDim2.new(0, 8, 0, 6)
UI.adminPanel.baseOwnerLbl.BackgroundTransparency = 1
UI.adminPanel.baseOwnerLbl.Text = "Base Owner: None"
UI.adminPanel.baseOwnerLbl.Font = Enum.Font.Gotham
UI.adminPanel.baseOwnerLbl.TextSize = 11
UI.adminPanel.baseOwnerLbl.TextColor3 = Color3.fromRGB(160, 160, 160)
UI.adminPanel.baseOwnerLbl.TextXAlignment = Enum.TextXAlignment.Left
UI.adminPanel.stealerLbl = Instance.new("TextLabel", infoContainer)
UI.adminPanel.stealerLbl.Size = UDim2.new(0.6, 0, 0, 14)
UI.adminPanel.stealerLbl.Position = UDim2.new(0, 8, 0, 24)
UI.adminPanel.stealerLbl.BackgroundTransparency = 1
UI.adminPanel.stealerLbl.Text = "Stealer: None"
UI.adminPanel.stealerLbl.Font = Enum.Font.Gotham
UI.adminPanel.stealerLbl.TextSize = 10
UI.adminPanel.stealerLbl.TextColor3 = Color3.fromRGB(160, 160, 160)
UI.adminPanel.stealerLbl.TextXAlignment = Enum.TextXAlignment.Left
UI.adminPanel.playerCountLbl = Instance.new("TextLabel", infoContainer)
UI.adminPanel.playerCountLbl.Size = UDim2.new(0.35, 0, 0, 14)
UI.adminPanel.playerCountLbl.Position = UDim2.new(0.62, 0, 0, 24)
UI.adminPanel.playerCountLbl.BackgroundTransparency = 1
UI.adminPanel.playerCountLbl.Text = "0 players"
UI.adminPanel.playerCountLbl.Font = Enum.Font.GothamBold
UI.adminPanel.playerCountLbl.TextSize = 10
UI.adminPanel.playerCountLbl.TextColor3 = Color3.fromRGB(90, 145, 230)
UI.adminPanel.playerCountLbl.TextXAlignment = Enum.TextXAlignment.Right
UI.adminPanel.playerCountLbl.TextYAlignment = Enum.TextYAlignment.Center
local ragdollSelfBtn = Instance.new("TextButton", UI.adminPanel.main)
ragdollSelfBtn.Size = UDim2.new(0.48, -6, 0, 32)
ragdollSelfBtn.Position = UDim2.new(0, 10, 0, 94)
ragdollSelfBtn.BackgroundColor3 = Color3.fromRGB(70, 125, 210)
ragdollSelfBtn.BackgroundTransparency = 0.1
ragdollSelfBtn.Text = "Ragdoll Self"
ragdollSelfBtn.Font = Enum.Font.GothamBold
ragdollSelfBtn.TextSize = 11
ragdollSelfBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ragdollSelfBtn.AutoButtonColor = false
Instance.new("UICorner", ragdollSelfBtn).CornerRadius = UDim.new(0, 8)
local ragdollBtnStroke = Instance.new("UIStroke", ragdollSelfBtn)
ragdollBtnStroke.Color = Color3.fromRGB(90, 145, 230)
ragdollBtnStroke.Thickness = 1
ragdollBtnStroke.Transparency = 0.4
ragdollSelfBtn.MouseEnter:Connect(function()
	TweenService:Create(ragdollSelfBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(90, 145, 230), BackgroundTransparency = 0}):Play()
	TweenService:Create(ragdollBtnStroke, TweenInfo.new(0.15), {Transparency = 0.1}):Play()
end)
ragdollSelfBtn.MouseLeave:Connect(function()
	TweenService:Create(ragdollSelfBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(70, 125, 210), BackgroundTransparency = 0.1}):Play()
	TweenService:Create(ragdollBtnStroke, TweenInfo.new(0.15), {Transparency = 0.4}):Play()
end)
ragdollSelfBtn.MouseButton1Click:Connect(function()
	TweenService:Create(ragdollSelfBtn, TweenInfo.new(0.05), {Size = UDim2.new(0.48, -8, 0, 30)}):Play()
	task.delay(0.05, function()
		TweenService:Create(ragdollSelfBtn, TweenInfo.new(0.1), {Size = UDim2.new(0.48, -6, 0, 32)}):Play()
	end)
	pcall(function()
		local char = player.Character
		if char then
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum then
				hum:ChangeState(Enum.HumanoidStateType.Physics)
				task.delay(3, function()
					pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
				end)
			end
		end
	end)
end)
local apBaseOwnerBtn = Instance.new("TextButton", UI.adminPanel.main)
apBaseOwnerBtn.Size = UDim2.new(0.48, -6, 0, 32)
apBaseOwnerBtn.Position = UDim2.new(0.5, 4, 0, 94)
apBaseOwnerBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
apBaseOwnerBtn.BackgroundTransparency = 0.1
apBaseOwnerBtn.Text = "AP Base Owner"
apBaseOwnerBtn.Font = Enum.Font.GothamBold
apBaseOwnerBtn.TextSize = 10
apBaseOwnerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
apBaseOwnerBtn.AutoButtonColor = false
Instance.new("UICorner", apBaseOwnerBtn).CornerRadius = UDim.new(0, 8)
local apBaseOwnerStroke = Instance.new("UIStroke", apBaseOwnerBtn)
apBaseOwnerStroke.Color = Color3.fromRGB(60, 60, 60)
apBaseOwnerStroke.Thickness = 1
apBaseOwnerStroke.Transparency = 0.4
apBaseOwnerBtn.MouseEnter:Connect(function()
	TweenService:Create(apBaseOwnerBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(60, 60, 60), BackgroundTransparency = 0}):Play()
	TweenService:Create(apBaseOwnerStroke, TweenInfo.new(0.15), {Transparency = 0.1}):Play()
end)
apBaseOwnerBtn.MouseLeave:Connect(function()
	TweenService:Create(apBaseOwnerBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26), BackgroundTransparency = 0.1}):Play()
	TweenService:Create(apBaseOwnerStroke, TweenInfo.new(0.15), {Transparency = 0.4}):Play()
end)
apBaseOwnerBtn.MouseButton1Click:Connect(function()
	TweenService:Create(apBaseOwnerBtn, TweenInfo.new(0.05), {Size = UDim2.new(0.48, -8, 0, 30)}):Play()
	task.delay(0.05, function()
		TweenService:Create(apBaseOwnerBtn, TweenInfo.new(0.1), {Size = UDim2.new(0.48, -6, 0, 32)}):Play()
	end)
	local Scanner = _G.S1
	if not Scanner or not Scanner.allAnimalsCache then
		return
	end
	local highestPet = nil
	for _, animalData in ipairs(Scanner.allAnimalsCache) do
		if animalData.owner and animalData.owner ~= player.Name then
			local ownerPlayer = Players:FindFirstChild(animalData.owner)
			if ownerPlayer then
				highestPet = animalData
				break
			end
		end
	end
	if not highestPet or not highestPet.owner then
		return
	end
	local targetPlayer = Players:FindFirstChild(highestPet.owner)
	if not targetPlayer then
		return
	end
	local remote = UI.adminPanel.findRemote()
	if remote then
		for _, cmd in ipairs(UI.adminPanel.commands) do
			if not UI.adminPanel.isOnCooldown(cmd) then
				UI.adminPanel.lastUse[cmd] = tick()
				task.spawn(function()
					pcall(function()
						UI.adminPanel.executeCmd(targetPlayer, cmd)
					end)
				end)
			end
		end
	end
end)
UI.adminPanel.isBlacklisted = function(username)
	if not config.adminPanelBlacklist then return false end
	for _, name in ipairs(config.adminPanelBlacklist) do
		if name:lower() == username:lower() then
			return true
		end
	end
	return false
end

-- Proximity AP Functions
-- Proximity Visualizer Functions
UI.adminPanel.createVisualizer = function()
	if UI.adminPanel.proximityVisualizer then
		pcall(function() UI.adminPanel.proximityVisualizer:Destroy() end)
	end
	if UI.adminPanel.visualizerConnection then
		pcall(function() UI.adminPanel.visualizerConnection:Disconnect() end)
	end
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	
	-- Create a simple thin ring using a cylinder
	local ring = Instance.new("Part")
	ring.Name = "ProximityVisualizer"
	ring.Shape = Enum.PartType.Cylinder
	ring.Anchored = true
	ring.CanCollide = false
	ring.CastShadow = false
	ring.Material = Enum.Material.Neon
	ring.Color = Color3.fromRGB(200, 200, 200)
	ring.Transparency = 0.5
	
	local radius = UI.adminPanel.proximityRange
	ring.Size = Vector3.new(0.2, radius * 2, radius * 2)
	ring.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 2.9, hrp.Position.Z) * CFrame.Angles(0, 0, math.rad(90))
	ring.Parent = Workspace
	
	UI.adminPanel.proximityVisualizer = ring
	
	local lastVisualizerUpdate = 0
	UI.adminPanel.visualizerConnection = RunService.Heartbeat:Connect(function()
		local now = tick()
		if now - lastVisualizerUpdate < 0.033 then return end -- ~30 FPS
		lastVisualizerUpdate = now
		local char = player.Character
		if char then
			local hrp = char:FindFirstChild("HumanoidRootPart")
			if hrp and ring and ring.Parent then
				local radius = UI.adminPanel.proximityRange
				ring.Size = Vector3.new(0.2, radius * 2, radius * 2)
				ring.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 2.9, hrp.Position.Z) * CFrame.Angles(0, 0, math.rad(90))
			end
		end
	end)
end

UI.adminPanel.destroyVisualizer = function()
	if UI.adminPanel.visualizerConnection then
		pcall(function() UI.adminPanel.visualizerConnection:Disconnect() end)
		UI.adminPanel.visualizerConnection = nil
	end
	if UI.adminPanel.proximityVisualizer then
		pcall(function() UI.adminPanel.proximityVisualizer:Destroy() end)
		UI.adminPanel.proximityVisualizer = nil
	end
end

UI.adminPanel.startProximity = function()
	if UI.adminPanel.proximityEnabled then return end
	UI.adminPanel.proximityEnabled = true
	UI.adminPanel.proximityRange = config.proximityRange or 60
	UI.adminPanel.proximityHitPlayers = {} -- Track players already hit
	
	-- Create visualizer if enabled
	if config.proximityVisualizerEnabled then
		UI.adminPanel.createVisualizer()
	end
	
	if UI.adminPanel.proximityConnection then
		pcall(function() task.cancel(UI.adminPanel.proximityConnection) end)
	end
	
	UI.adminPanel.proximityConnection = task.spawn(function()
		while UI.adminPanel.proximityEnabled do
			local char = player.Character
			if char then
				local hrp = char:FindFirstChild("HumanoidRootPart")
				if hrp then
					local myPos = hrp.Position
					local remote = UI.adminPanel.findRemote()
					if remote then
						-- Check all players
						for _, plr in ipairs(Players:GetPlayers()) do
							if plr ~= player and not UI.adminPanel.isBlacklisted(plr.Name) then
								local targetChar = plr.Character
								if targetChar then
									local targetHRP = targetChar:FindFirstChild("HumanoidRootPart")
									if targetHRP then
										local distance = (targetHRP.Position - myPos).Magnitude
										local inRange = distance <= UI.adminPanel.proximityRange
										local wasHit = UI.adminPanel.proximityHitPlayers[plr]
										
										if inRange and not wasHit then
											-- Player just entered range - fire 4 commands
											UI.adminPanel.proximityHitPlayers[plr] = true
											
											-- Reset pool if needed
											if not UI.adminPanel.playerPools[plr] or #UI.adminPanel.playerPools[plr] == 0 then
												UI.adminPanel.resetPool(plr)
											end
											local pool = UI.adminPanel.playerPools[plr]
											
											-- Fire 4 commands at once (only non-cooldown ones)
											local fired = 0
											local attempts = 0
											while fired < 4 and attempts < 12 do
												attempts = attempts + 1
												if pool and #pool > 0 then
													local cmd = table.remove(pool, 1)
													if #pool == 0 then
														UI.adminPanel.resetPool(plr)
														pool = UI.adminPanel.playerPools[plr]
													end
													if not UI.adminPanel.isOnCooldown(cmd) then
														UI.adminPanel.lastUse[cmd] = tick()
														local targetName = plr.Name
														task.spawn(function()
															pcall(function()
																UI.adminPanel.executeCmd(plr, cmd)
															end)
															if UI.adminPanel.showNotif then
																pcall(function() UI.adminPanel.showNotif(targetName, cmd) end)
															end
														end)
														fired = fired + 1
													end
												else
													break
												end
											end
										elseif not inRange and wasHit then
											-- Player left range - reset so they can be hit again if they re-enter
											UI.adminPanel.proximityHitPlayers[plr] = nil
										end
									end
								end
							end
						end
					end
				end
			end
			task.wait(0.2)
		end
	end)
end

UI.adminPanel.stopProximity = function()
	UI.adminPanel.proximityEnabled = false
	UI.adminPanel.proximityHitPlayers = {}
	UI.adminPanel.destroyVisualizer()
	if UI.adminPanel.proximityConnection then
		if type(UI.adminPanel.proximityConnection) == "thread" then
			pcall(function() task.cancel(UI.adminPanel.proximityConnection) end)
		end
		UI.adminPanel.proximityConnection = nil
	end
end

UI.adminPanel.toggleProximity = function()
	if UI.adminPanel.proximityEnabled then
		UI.adminPanel.stopProximity()
	else
		UI.adminPanel.startProximity()
	end
	return UI.adminPanel.proximityEnabled
end

UI.adminPanel.playerList = Instance.new("ScrollingFrame", UI.adminPanel.main)
UI.adminPanel.playerList.Size = UDim2.new(1, -20, 1, -180)
UI.adminPanel.playerList.Position = UDim2.new(0, 10, 0, 132)
UI.adminPanel.playerList.BackgroundTransparency = 1
UI.adminPanel.playerList.BorderSizePixel = 0
UI.adminPanel.playerList.ScrollBarThickness = 4
UI.adminPanel.playerList.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
UI.adminPanel.playerList.ScrollBarImageTransparency = 0.3
UI.adminPanel.playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
UI.adminPanel.playerList.AutomaticCanvasSize = Enum.AutomaticSize.Y
do
	local layout = Instance.new("UIListLayout", UI.adminPanel.playerList)
	layout.SortOrder = Enum.SortOrder.Name
	layout.Padding = UDim.new(0, 4)
	local padding = Instance.new("UIPadding", UI.adminPanel.playerList)
	padding.PaddingRight = UDim.new(0, 4)
end
UI.adminPanel.createEntry = function(targetPlayer)
	if targetPlayer == player then return nil end
	if UI.adminPanel.isBlacklisted(targetPlayer.Name) then return nil end

	local existingEntry = UI.adminPanel.playerList:FindFirstChild("Player_" .. targetPlayer.Name)
	if existingEntry then
		pcall(function() existingEntry:Destroy() end)
	end
	if UI.adminPanel.entries[targetPlayer.Name] then
		UI.adminPanel.entries[targetPlayer.Name] = nil
	end

	local entry = Instance.new("Frame")
	entry.Name = "Player_" .. targetPlayer.Name
	entry.Size = UDim2.new(1, -6, 0, 52)
	entry.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	entry.BackgroundTransparency = 0.1
	entry.Parent = UI.adminPanel.playerList
	entry.ClipsDescendants = true
	Instance.new("UICorner", entry).CornerRadius = UDim.new(0, 8)
	local entryStroke = Instance.new("UIStroke", entry)
	entryStroke.Color = Color3.fromRGB(45, 45, 65)
	entryStroke.Thickness = 1
	entryStroke.Transparency = 0.5
	UI.adminPanel.entries[targetPlayer.Name] = entry
	local sideBar = Instance.new("Frame", entry)
	sideBar.Name = "SideBar"
	sideBar.Size = UDim2.new(0, 3, 1, -10)
	sideBar.Position = UDim2.new(0, 5, 0, 5)
	sideBar.BackgroundColor3 = Color3.fromRGB(90, 145, 230)
	sideBar.BackgroundTransparency = 0.4
	sideBar.BorderSizePixel = 0
	Instance.new("UICorner", sideBar).CornerRadius = UDim.new(0, 2)

	local displayLbl = Instance.new("TextLabel", entry)
	displayLbl.Name = "DisplayLbl"
	displayLbl.Size = UDim2.new(0.55, -15, 0, 18)
	displayLbl.Position = UDim2.new(0, 14, 0, 4)
	displayLbl.BackgroundTransparency = 1
	displayLbl.Text = targetPlayer.DisplayName
	displayLbl.Font = Enum.Font.GothamBold
	displayLbl.TextSize = 13
	displayLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	displayLbl.TextXAlignment = Enum.TextXAlignment.Left
	displayLbl.TextYAlignment = Enum.TextYAlignment.Center
	displayLbl.TextTruncate = Enum.TextTruncate.AtEnd

	local usernameLbl = Instance.new("TextLabel", entry)
	usernameLbl.Name = "UsernameLbl"
	usernameLbl.Size = UDim2.new(0.55, -15, 0, 14)
	usernameLbl.Position = UDim2.new(0, 14, 0, 21)
	usernameLbl.BackgroundTransparency = 1
	usernameLbl.Text = "@" .. targetPlayer.Name
	usernameLbl.Font = Enum.Font.Gotham
	usernameLbl.TextSize = 10
	usernameLbl.TextColor3 = Color3.fromRGB(150, 150, 150)
	usernameLbl.TextXAlignment = Enum.TextXAlignment.Left
	usernameLbl.TextTruncate = Enum.TextTruncate.AtEnd

	local stealingLbl = Instance.new("TextLabel", entry)
	stealingLbl.Name = "StealingLbl"
	stealingLbl.Size = UDim2.new(0.7, -15, 0, 14)
	stealingLbl.Position = UDim2.new(0, 14, 0, 36)
	stealingLbl.BackgroundTransparency = 1
	stealingLbl.Text = ""
	stealingLbl.Font = Enum.Font.GothamBold
	stealingLbl.TextSize = 10
	stealingLbl.TextColor3 = Color3.fromRGB(111, 167, 254)
	stealingLbl.TextXAlignment = Enum.TextXAlignment.Left
	stealingLbl.Visible = false

	local btnContainer = Instance.new("Frame", entry)
	btnContainer.Size = UDim2.new(0.45, -8, 0, 28)
	btnContainer.Position = UDim2.new(0.55, 0, 0, 12)
	btnContainer.BackgroundTransparency = 1
	do
		local layout = Instance.new("UIListLayout", btnContainer)
		layout.FillDirection = Enum.FillDirection.Horizontal
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 3)
		layout.VerticalAlignment = Enum.VerticalAlignment.Center
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	end
	local cmdColors = {
		jail = {color = Color3.fromRGB(200, 70, 70), hover = Color3.fromRGB(230, 90, 90)},
		ragdoll = {color = Color3.fromRGB(70, 125, 210), hover = Color3.fromRGB(90, 145, 230)},
		rocket = {color = Color3.fromRGB(220, 160, 60), hover = Color3.fromRGB(245, 185, 85)},
		balloon = {color = Color3.fromRGB(220, 110, 160), hover = Color3.fromRGB(245, 135, 185)},
		jumpscare = {color = Color3.fromRGB(140, 140, 140), hover = Color3.fromRGB(160, 160, 160)},
		morph = {color = Color3.fromRGB(90, 145, 230), hover = Color3.fromRGB(111, 167, 254)},
		inverse = {color = Color3.fromRGB(180, 180, 70), hover = Color3.fromRGB(210, 210, 100)},
		nightvision = {color = Color3.fromRGB(70, 125, 210), hover = Color3.fromRGB(90, 145, 230)},
		tiny = {color = Color3.fromRGB(120, 120, 120), hover = Color3.fromRGB(150, 150, 150)},
		all = {color = Color3.fromRGB(60, 60, 60), hover = Color3.fromRGB(130, 130, 130)},
	}
	local buttons = {
		{cmd = config.adminBtn1 or "jail", w = 26},
		{cmd = config.adminBtn2 or "ragdoll", w = 26},
		{cmd = config.adminBtn3 or "rocket", w = 26},
		{cmd = config.adminBtn4 or "all", w = 26}
	}
	for _, b in ipairs(buttons) do
		local cmdInfo = cmdColors[b.cmd] or cmdColors.jail
		local btn = Instance.new("TextButton", btnContainer)
		btn.Size = UDim2.new(0, b.w, 0, 26)
		btn.BackgroundColor3 = cmdInfo.color
		btn.BackgroundTransparency = 0.2
		btn.Text = b.cmd:sub(1,1):upper()
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 11
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.AutoButtonColor = false
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		local btnStroke = Instance.new("UIStroke", btn)
		btnStroke.Color = cmdInfo.color
		btnStroke.Thickness = 3
		btnStroke.Transparency = 0
		btn.MouseButton1Click:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.05), {Size = UDim2.new(0, b.w - 2, 0, 24)}):Play()
			task.delay(0.05, function()
				TweenService:Create(btn, TweenInfo.new(0.1), {Size = UDim2.new(0, b.w, 0, 26)}):Play()
			end)
			if b.cmd == "all" then
				for cmdName, _ in pairs(UI.adminPanel.cooldowns) do
					if not UI.adminPanel.isOnCooldown(cmdName) then
						task.spawn(function()
							UI.adminPanel.executeCmd(targetPlayer, cmdName)
						end)
					end
				end
			elseif not UI.adminPanel.isOnCooldown(b.cmd) then
				UI.adminPanel.executeCmd(targetPlayer, b.cmd)
			end
		end)
		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, State.twFast, {BackgroundColor3 = cmdInfo.hover, BackgroundTransparency = 0}):Play()
			TweenService:Create(btnStroke, State.twFast, {Transparency = 0}):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, State.twFast, {BackgroundColor3 = cmdInfo.color, BackgroundTransparency = 0.2}):Play()
			TweenService:Create(btnStroke, State.twFast, {Transparency = 0.5}):Play()
		end)
	end
	entry.MouseEnter:Connect(function()
		TweenService:Create(entry, State.twFast, {BackgroundTransparency = 0.1}):Play()
		TweenService:Create(entryStroke, State.twFast, {Color = Color3.fromRGB(70, 125, 210), Transparency = 0.3}):Play()
		TweenService:Create(sideBar, State.twFast, {BackgroundTransparency = 0}):Play()
	end)
	entry.MouseLeave:Connect(function()
		TweenService:Create(entry, State.twFast, {BackgroundTransparency = 0.3}):Play()
		TweenService:Create(entryStroke, State.twFast, {Color = Color3.fromRGB(0, 0, 0), Transparency = 0.5}):Play()
		TweenService:Create(sideBar, State.twFast, {BackgroundTransparency = 0.5}):Play()
	end)
	entry.BackgroundTransparency = 1
	entry.Position = UDim2.new(-0.1, 0, 0, 0)
	TweenService:Create(entry, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0.3, Position = UDim2.new(0, 0, 0, 0)}):Play()
	return entry
end
UI.adminPanel.entries = {}
UI.adminPanel.currentHighlights = {}
UI.adminPanel.highlightStealers = function(selectedTarget)
	UI.adminPanel.updateInfo()
end
UI.adminPanel.updateInfo = function()
	local baseOwnerName = nil
	local stealerNames = {}
	local stealerPets = {}
	local Scanner = _G.S1
	local AnimalsData = Scanner and Scanner.AnimalsData
	local cacheRef = Scanner and Scanner.allAnimalsCache or {}
	if State.selectedStealIndex and cacheRef[State.selectedStealIndex] then
		local petData = cacheRef[State.selectedStealIndex]
		baseOwnerName = petData.owner
		UI.adminPanel.baseOwnerLbl.Text = "Base Owner: " .. (petData.owner or "Unknown")
	else
		UI.adminPanel.baseOwnerLbl.Text = "Base Owner: None"
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr:GetAttribute("Stealing") then
			table.insert(stealerNames, plr.Name)
			local stealingIndex = plr:GetAttribute("StealingIndex")
			if stealingIndex then
				if AnimalsData and AnimalsData[stealingIndex] then
					stealerPets[plr.Name] = AnimalsData[stealingIndex].DisplayName or stealingIndex
				else
					stealerPets[plr.Name] = stealingIndex
				end
			end
		end
	end
	if #stealerNames > 0 then
		local displayNames = {}
		for _, name in ipairs(stealerNames) do
			local plr = Players:FindFirstChild(name)
			if plr then table.insert(displayNames, plr.DisplayName) end
		end
		UI.adminPanel.stealerLbl.Text = "Stealer: " .. table.concat(displayNames, ", ")
		UI.adminPanel.stealerLbl.TextColor3 = Color3.fromRGB(255, 80, 80)
	else
		UI.adminPanel.stealerLbl.Text = "Stealer: None"
		UI.adminPanel.stealerLbl.TextColor3 = Color3.fromRGB(120, 120, 120)
	end
	for playerName, entry in pairs(UI.adminPanel.entries) do
		if entry and entry.Parent then
			local sideBar = entry:FindFirstChild("SideBar")
			local entryStroke = entry:FindFirstChildOfClass("UIStroke")
			local stealingLbl = entry:FindFirstChild("StealingLbl")
			local isBaseOwner = (playerName == baseOwnerName)
			local isStealer = table.find(stealerNames, playerName) ~= nil
			if stealingLbl then
				if isStealer and stealerPets[playerName] then
					stealingLbl.Text = "STEALING: " .. stealerPets[playerName]
					stealingLbl.Visible = true
				else
					stealingLbl.Text = ""
					stealingLbl.Visible = false
				end
			end
			if isStealer then
				if sideBar then
					TweenService:Create(sideBar, State.twFast, {BackgroundColor3 = Color3.fromRGB(255, 80, 80), BackgroundTransparency = 0}):Play()
				end
				if entryStroke then
					TweenService:Create(entryStroke, State.twFast, {Color = Color3.fromRGB(255, 80, 80), Transparency = 0}):Play()
				end
				TweenService:Create(entry, State.twFast, {BackgroundColor3 = Color3.fromRGB(60, 25, 25)}):Play()
			elseif isBaseOwner then
				if sideBar then
					TweenService:Create(sideBar, State.twFast, {BackgroundColor3 = Color3.fromRGB(111, 167, 254), BackgroundTransparency = 0}):Play()
				end
				if entryStroke then
					TweenService:Create(entryStroke, State.twFast, {Color = Color3.fromRGB(111, 167, 254), Transparency = 0}):Play()
				end
				TweenService:Create(entry, State.twFast, {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			else
				if sideBar then
					TweenService:Create(sideBar, State.twFast, {BackgroundColor3 = Color3.fromRGB(70, 125, 210), BackgroundTransparency = 0.5}):Play()
				end
				if entryStroke then
					TweenService:Create(entryStroke, State.twFast, {Color = Color3.fromRGB(0, 0, 0), Transparency = 0.5}):Play()
				end
				TweenService:Create(entry, State.twFast, {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			end
		end
	end
end
UI.adminPanel.refresh = function()
	UI.adminPanel.entries = {}
	UI.adminPanel.currentHighlights = {}

	for _, child in ipairs(UI.adminPanel.playerList:GetChildren()) do
		if child:IsA("Frame") then
			pcall(function() child:Destroy() end)
		end
	end

	local allPlayers = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and not UI.adminPanel.isBlacklisted(plr.Name) then
			table.insert(allPlayers, plr)
		end
	end

	local count = #allPlayers
	if UI.adminPanel.playerCountLbl then
		UI.adminPanel.playerCountLbl.Text = count .. " player" .. (count ~= 1 and "s" or "")
	end

	task.spawn(function()
		for i, plr in ipairs(allPlayers) do
			if plr and plr.Parent then
				if not UI.adminPanel.playerPools[plr] then
					UI.adminPanel.resetPool(plr)
				end
				pcall(function()
					UI.adminPanel.createEntry(plr)
				end)
				task.wait(0.05)
			end
		end
		task.wait(0.1)
		if UI.adminPanel.updateInfo then
			pcall(UI.adminPanel.updateInfo)
		end
	end)
end
task.spawn(function()
	while true do
		task.wait(0.5)
		if UI.adminPanel.main.Visible then
			pcall(UI.adminPanel.updateInfo)

			local entryCount = 0
			for _, child in ipairs(UI.adminPanel.playerList:GetChildren()) do
				if child:IsA("Frame") then entryCount = entryCount + 1 end
			end
			local playerCount = #Players:GetPlayers() - 1
			if entryCount == 0 and playerCount > 0 then
				pcall(UI.adminPanel.refresh)
			end
		end
	end
end)
Players.PlayerAdded:Connect(function(plr)
	if UI.adminPanel.main.Visible and plr ~= player then
		task.wait(1)
		if UI.adminPanel.isBlacklisted(plr.Name) then return end
		local existingEntry = UI.adminPanel.playerList:FindFirstChild("Player_" .. plr.Name)
		if existingEntry then return end

		UI.adminPanel.resetPool(plr)
		UI.adminPanel.createEntry(plr)
		local count = 0
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and not UI.adminPanel.isBlacklisted(p.Name) then
				count = count + 1
			end
		end
		if UI.adminPanel.playerCountLbl then
			UI.adminPanel.playerCountLbl.Text = count .. " player" .. (count ~= 1 and "s" or "")
		end
		task.wait(0.1)
		UI.adminPanel.updateInfo()
	end
end)
Players.PlayerRemoving:Connect(function(plr)
	UI.adminPanel.playerPools[plr] = nil
	UI.adminPanel.entries[plr.Name] = nil
	local entry = UI.adminPanel.playerList:FindFirstChild("Player_" .. plr.Name)
	if entry then
		TweenService:Create(entry, TweenInfo.new(0.2), {BackgroundTransparency = 1, Position = UDim2.new(0.1, 0, 0, 0)}):Play()
		task.delay(0.2, function()
			entry:Destroy()
		end)
	end
	local count = #Players:GetPlayers() - 2
	if UI.adminPanel.playerCountLbl then
		UI.adminPanel.playerCountLbl.Text = math.max(0, count) .. " player" .. (count ~= 1 and "s" or "")
	end
end)

-- Proximity Button at bottom of admin panel
local proximityBtn = Instance.new("TextButton", UI.adminPanel.main)
proximityBtn.Name = "ProximityBtn"
proximityBtn.Size = UDim2.new(1, -20, 0, 32)
proximityBtn.Position = UDim2.new(0, 10, 1, -42)
proximityBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
proximityBtn.BackgroundTransparency = 0
proximityBtn.Text = "Proximity"
proximityBtn.Font = Enum.Font.GothamBold
proximityBtn.TextSize = 11
proximityBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
proximityBtn.AutoButtonColor = false
proximityBtn.ZIndex = 5
Instance.new("UICorner", proximityBtn).CornerRadius = UDim.new(0, 6)

proximityBtn.MouseButton1Click:Connect(function()
	TweenService:Create(proximityBtn, TweenInfo.new(0.05), {Size = UDim2.new(1, -22, 0, 30)}):Play()
	task.delay(0.05, function()
		TweenService:Create(proximityBtn, TweenInfo.new(0.1), {Size = UDim2.new(1, -20, 0, 32)}):Play()
	end)
	UI.adminPanel.toggleProximity()
	proximityBtn.BackgroundColor3 = UI.adminPanel.proximityEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 0, 0)
	proximityBtn.TextColor3 = UI.adminPanel.proximityEnabled and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(200, 200, 200)
	proximityBtn.Text = UI.adminPanel.proximityEnabled and "Proximity ON" or "Proximity"
end)

proximityBtn.MouseEnter:Connect(function()
	if not UI.adminPanel.proximityEnabled then
		TweenService:Create(proximityBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	else
		TweenService:Create(proximityBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
	end
end)
proximityBtn.MouseLeave:Connect(function()
	if not UI.adminPanel.proximityEnabled then
		TweenService:Create(proximityBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	else
		TweenService:Create(proximityBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
	end
end)

UI.adminPanel.show = function()
	UISystem.detectResolution()
	if config.adminPanelPosX == nil or config.adminPanelPosY == nil then
		if Screen.height >= 1440 then
			local panelW = 240
			local panelH = 380
			local centerX = (Screen.width - panelW) / 2
			local centerY = (Screen.height - panelH) / 2
			UI.adminPanel.main.Position = UDim2.new(0, centerX, 0, centerY)
		else
			UISystem.positionRight(UI.adminPanel.main, 15, 300, "adminPanelPosX", "adminPanelPosY")
		end
	else
		UI.adminPanel.main.Position = UDim2.new(0, config.adminPanelPosX, 0, config.adminPanelPosY)
	end
	UI.adminPanel.main.Visible = true
	UI.adminPanel.main.Size = UDim2.new(0, 240, 0, 0)
	UI.adminPanel.main.BackgroundTransparency = 1
	TweenService:Create(UI.adminPanel.main, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 240, 0, 380),
		BackgroundTransparency = 0.3
	}):Play()
	task.delay(0.15, function()
		UI.adminPanel.refresh()
	end)
end
UI.adminPanel.hide = function()
	TweenService:Create(UI.adminPanel.main, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 240, 0, 0),
		BackgroundTransparency = 1
	}):Play()
	task.delay(0.2, function()
		UI.adminPanel.main.Visible = false
		UI.adminPanel.main.Size = UDim2.new(0, 240, 0, 380)
		UI.adminPanel.main.BackgroundTransparency = 0.3
	end)
end
if config.adminPanelEnabled and UI.adminPanel.main and UI.gui then
	UI.adminPanel.main.Parent = UI.gui
	task.spawn(function()
		task.wait(0.3)
		UISystem.detectResolution()
		if config.adminPanelPosX == nil or config.adminPanelPosY == nil then
			if Screen.height >= 1440 then
				local panelW = 240
				local panelH = 380
				local centerX = (Screen.width - panelW) / 2
				local centerY = (Screen.height - panelH) / 2
				UI.adminPanel.main.Position = UDim2.new(0, centerX, 0, centerY)
			else
				UISystem.positionRight(UI.adminPanel.main, 15, 300, "adminPanelPosX", "adminPanelPosY")
			end
		else
			UI.adminPanel.main.Position = UDim2.new(0, config.adminPanelPosX, 0, config.adminPanelPosY)
		end
		UI.adminPanel.main.Visible = true
	end)
end
State.minimized = false
local function showMainUI()
	if not State.minimized then return end
	State.minimized = false
	UI.main.Visible = true
	if UI.topBarOpenBtn then
		UI.topBarOpenBtn.Visible = false
	end
end
local function hideMainUI()
	if State.minimized then return end
	State.minimized = true
	UI.main.Visible = false
	if UI.topBarOpenBtn then
		UI.topBarOpenBtn.Visible = true
	end
end
State.showMainUI = showMainUI
State.hideMainUI = hideMainUI
UserInputService.InputBegan:Connect(function(input, proc)
	if proc then return end
	if input.KeyCode == getKeyCode(config.toggleUiKey) and config.toggleUiKeyEnabled ~= false then
		if State.minimized then
			showMainUI()
		else
			hideMainUI()
		end
		return
	end
	if input.KeyCode == getKeyCode(config.adminPanelKey) and config.adminPanelKeyEnabled ~= false then
		if UI.adminPanel.main.Visible then
			UI.adminPanel.hide()
			config.adminPanelEnabled = false
		else
			UI.adminPanel.show()
			config.adminPanelEnabled = true
		end
		setToggle(UI.toggles.adminPanelToggle, config.adminPanelEnabled)
		saveConfig()
		return
	end
	if input.KeyCode == getKeyCode(config.quantumClonerKey) and config.quantumClonerKeyEnabled ~= false then State.useQuantumCloner()
	elseif input.KeyCode == getKeyCode(config.tpHighestKey) and config.tpHighestKeyEnabled ~= false then State.tpHighest()
	elseif input.KeyCode == getKeyCode(config.tpToPetKey) and config.tpToPetKeyEnabled ~= false then State.teleportToPet()
	elseif input.KeyCode == getKeyCode(config.grappleKey) and config.grappleKeyEnabled ~= false and config.grappleUseKey then State.toggleGrapple()
	elseif input.KeyCode == getKeyCode(config.walkToBaseKey) and config.walkToBaseKeyEnabled ~= false then
		if State.toggleWalkToBase then State.toggleWalkToBase() end
	elseif input.KeyCode == getKeyCode(config.ragdollSelfKey) and config.ragdollSelfKeyEnabled ~= false then
		pcall(function()
			local char = player.Character
			if char then
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					hum:ChangeState(Enum.HumanoidStateType.Physics)
					task.delay(3, function()
						pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
					end)
				end
			end
		end)
	elseif input.KeyCode == getKeyCode(config.kickKey) and config.kickKeyEnabled ~= false then game:Shutdown()
	elseif input.KeyCode == getKeyCode(config.hitBrainrotKey) and config.hitBrainrotKeyEnabled ~= false and config.hitBrainrotUseKey then
		if State.HitBrainrot.enabled then State.stopHitBrainrot() else State.startHitBrainrot() end
		config.hitBrainrotEnabled = State.HitBrainrot.enabled
		setToggle(UI.toggles.hitBrainrotToggle, State.HitBrainrot.enabled)
		saveConfig()
	elseif input.KeyCode == getKeyCode(config.rejoinKey) and config.rejoinKeyEnabled ~= false then
		task.spawn(function()
			game:GetService("TeleportService"):Teleport(game.PlaceId, player)
		end)
		player:Kick("rj")
	elseif input.KeyCode == getKeyCode(config.speedBoostKey) and config.speedBoostKeyEnabled ~= false then
		if UI.speedPanelToggle then
			UI.speedPanelToggle()
		end
	elseif input.KeyCode == getKeyCode(config.autoDestroyTurretKey) and config.autoDestroyTurretKeyEnabled ~= false then
		config.autoDestroySentry = not config.autoDestroySentry
		if config.autoDestroySentry then
			if State.startTurretDestroyer then pcall(State.startTurretDestroyer) end
		else
			if State.stopTurretDestroyer then pcall(State.stopTurretDestroyer) end
		end
		if UI.toggles.autoDestroySentryToggle then
			setToggle(UI.toggles.autoDestroySentryToggle, config.autoDestroySentry)
		end
		saveConfig()
	elseif input.KeyCode == getKeyCode(config.clickToAPKey) and config.clickToAPKeyEnabled ~= false then
		config.clickToAPEnabled = not config.clickToAPEnabled
		if config.clickToAPEnabled then
			if State.startClickToAP then pcall(State.startClickToAP) end
		else
			if State.stopClickToAP then pcall(State.stopClickToAP) end
		end
		if UI.toggles.clickToAPToggle then
			setToggle(UI.toggles.clickToAPToggle, config.clickToAPEnabled)
		end
		saveConfig()
	elseif input.KeyCode == getKeyCode(config.proximityKey) and config.proximityKeyEnabled ~= false then
		-- Proximity AP keybind
		if UI.adminPanel then
			UI.adminPanel.toggleProximity()
			-- Update button if visible
			local proximityBtn = UI.adminPanel.main and UI.adminPanel.main:FindFirstChild("ProximityBtn")
			if proximityBtn then
				proximityBtn.BackgroundColor3 = UI.adminPanel.proximityEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 0, 0)
				proximityBtn.TextColor3 = UI.adminPanel.proximityEnabled and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(200, 200, 200)
				proximityBtn.Text = UI.adminPanel.proximityEnabled and "Proximity ON" or "Proximity"
			end
		end
	end
end)
UI.minBtn.MouseButton1Click:Connect(hideMainUI)
UI.minBtn.TouchTap:Connect(hideMainUI)
UI.toggles.tpHighestToggle.MouseButton1Click:Connect(function() State.teleportToHighestMPS() end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		if UI.flightDropdown and UI.flightDropdown.list.Visible then
			task.delay(0.2, function()
				local openTime = UI.flightDropdown.list:GetAttribute("OpenTime")
				if openTime and (tick() - openTime) < 0.3 then return end
				local mousePos = UserInputService:GetMouseLocation()
				local listPos = UI.flightDropdown.list.AbsolutePosition
				local listSize = UI.flightDropdown.list.AbsoluteSize
				local btnPos = UI.flightDropdown.btn.AbsolutePosition
				local btnSize = UI.flightDropdown.btn.AbsoluteSize
				local inList = mousePos.X >= listPos.X - 5 and mousePos.X <= listPos.X + listSize.X + 5 and
				               mousePos.Y >= listPos.Y - 5 and mousePos.Y <= listPos.Y + listSize.Y + 5
				local inBtn = mousePos.X >= btnPos.X - 5 and mousePos.X <= btnPos.X + btnSize.X + 5 and
				              mousePos.Y >= btnPos.Y - 5 and mousePos.Y <= btnPos.Y + btnSize.Y + 5
				if not inList and not inBtn and UI.flightDropdown.list.Visible then
					UI.flightDropdown.list.Visible = false
				end
			end)
		end
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		if UI.adminBtnDropdowns then
			task.delay(0.25, function()
				local mousePos = UserInputService:GetMouseLocation()
				for _, dd in pairs(UI.adminBtnDropdowns) do
					if dd.list and dd.list.Visible then
						local openTime = dd.list:GetAttribute("OpenTime")
						local shouldCheck = not openTime or (tick() - openTime) >= 0.3
						if shouldCheck then
							local listPos = dd.list.AbsolutePosition
							local listSize = dd.list.AbsoluteSize
							local btnPos = dd.btn.AbsolutePosition
							local btnSize = dd.btn.AbsoluteSize
							local inList = mousePos.X >= listPos.X - 10 and mousePos.X <= listPos.X + listSize.X + 10 and
							               mousePos.Y >= listPos.Y - 10 and mousePos.Y <= listPos.Y + listSize.Y + 10
							local inBtn = mousePos.X >= btnPos.X - 5 and mousePos.X <= btnPos.X + btnSize.X + 5 and
							              mousePos.Y >= btnPos.Y - 5 and mousePos.Y <= btnPos.Y + btnSize.Y + 5
							if not inList and not inBtn then
								dd.list.Visible = false
							end
						end
					end
				end
			end)
		end
	end
end)
UI.toggles.quantumToggle.MouseButton1Click:Connect(State.useQuantumCloner)
UI.walkBaseBtn.MouseButton1Click:Connect(State.toggleWalkToBase)
local function updateStealStatus()
	local active = config.autoStealEnabled
	setStatus(UI.stealStatusLbl, active and "Active" or "Off", active and Theme.On or Theme.TextDim)
end
UI.toggles.plotTransToggle.MouseButton1Click:Connect(function()
	config.plotTransparencyEnabled = not config.plotTransparencyEnabled
	setToggle(UI.toggles.plotTransToggle, config.plotTransparencyEnabled)
	if config.plotTransparencyEnabled then State.startPlotTransparency() else State.stopPlotTransparency() end
	saveConfig()
end)
UI.toggles.beamToggle.MouseButton1Click:Connect(function()
	config.beamToBaseEnabled = not config.beamToBaseEnabled
	setToggle(UI.toggles.beamToggle, config.beamToBaseEnabled)
	if config.beamToBaseEnabled then State.startBeamToBase() else State.stopBeamToBase() end
	saveConfig()
end)
UI.toggles.infJumpToggle.MouseButton1Click:Connect(State.toggleInfiniteJump)
UI.toggles.antiRagdollToggle.MouseButton1Click:Connect(State.toggleAntiRagdoll)
UI.toggles.grappleToggle.MouseButton1Click:Connect(State.toggleGrapple)
UI.toggles.autoDestroySentryToggle.MouseButton1Click:Connect(function()
	config.autoDestroySentry = not config.autoDestroySentry
	setToggle(UI.toggles.autoDestroySentryToggle, config.autoDestroySentry)
	if config.autoDestroySentry then
		if State.startTurretDestroyer then pcall(State.startTurretDestroyer) end
	else
		if State.stopTurretDestroyer then pcall(State.stopTurretDestroyer) end
	end
	saveConfig()
end)
UI.toggles.hitBrainrotToggle.MouseButton1Click:Connect(function()
	if State.HitBrainrot.enabled then State.stopHitBrainrot() else State.startHitBrainrot() end
	config.hitBrainrotEnabled = State.HitBrainrot.enabled
	setToggle(UI.toggles.hitBrainrotToggle, State.HitBrainrot.enabled)
	saveConfig()
end)
UI.toggles.laserCapeAimbotToggle.MouseButton1Click:Connect(function()
	config.laserCapeAimbotEnabled = not config.laserCapeAimbotEnabled
	setToggle(UI.toggles.laserCapeAimbotToggle, config.laserCapeAimbotEnabled)
	if config.laserCapeAimbotEnabled then
		_G.S4.startLaserCape()
	else
		_G.S4.stopLaserCape()
	end
	saveConfig()
end)
UI.toggles.webSlingAimbotToggle.MouseButton1Click:Connect(function()
	config.webSlingAimbotEnabled = not config.webSlingAimbotEnabled
	setToggle(UI.toggles.webSlingAimbotToggle, config.webSlingAimbotEnabled)
	if config.webSlingAimbotEnabled then
		_G.S4.startWebSling()
	else
		_G.S4.stopWebSling()
	end
	saveConfig()
end)
UI.toggles.silentKillToggle.MouseButton1Click:Connect(function()
	config.silentKillEnabled = not config.silentKillEnabled
	setToggle(UI.toggles.silentKillToggle, config.silentKillEnabled)
	if config.silentKillEnabled then
		_G.S4.startSilentKill()
	else
		_G.S4.stopSilentKill()
	end
	saveConfig()
end)
UI.toggles.tpPriorityToggle.MouseButton1Click:Connect(function()
	config.tpPriorityEnabled = not config.tpPriorityEnabled
	setToggle(UI.toggles.tpPriorityToggle, config.tpPriorityEnabled)
	saveConfig()
end)
UI.toggles.cloneIntoBaseToggle.MouseButton1Click:Connect(function()
	config.tpHighestCloneIntoBase = not config.tpHighestCloneIntoBase
	setToggle(UI.toggles.cloneIntoBaseToggle, config.tpHighestCloneIntoBase)
	if UI.carpetFlyRow then
		UI.carpetFlyRow.Visible = config.tpHighestCloneIntoBase
	end
	saveConfig()
end)
UI.toggles.carpetFlyToggle.MouseButton1Click:Connect(function()
	config.carpetFlyToPet = not config.carpetFlyToPet
	setToggle(UI.toggles.carpetFlyToggle, config.carpetFlyToPet)
	saveConfig()
end)
UI.toggles.bodySwapToggle.MouseButton1Click:Connect(function()
	config.bodySwapEnabled = not config.bodySwapEnabled
	setToggle(UI.toggles.bodySwapToggle, config.bodySwapEnabled)
	saveConfig()
end)
UI.resetBtn.MouseButton1Click:Connect(function()
	for k, v in pairs(defaultConfig) do config[k] = v end
	saveConfig()
	if UI.keybindRows then
		if UI.keybindRows.toggleUiKey then UI.keybindRows.toggleUiKey.Text = config.toggleUiKey end
		if UI.keybindRows.tpHighestKey then UI.keybindRows.tpHighestKey.Text = config.tpHighestKey end
		if UI.keybindRows.quantumClonerKey then UI.keybindRows.quantumClonerKey.Text = config.quantumClonerKey end
		if UI.keybindRows.grappleKey then UI.keybindRows.grappleKey.Text = config.grappleKey end
		if UI.keybindRows.kickKey then UI.keybindRows.kickKey.Text = config.kickKey end
		if UI.keybindRows.rejoinKey then UI.keybindRows.rejoinKey.Text = config.rejoinKey end
		if UI.keybindRows.hitBrainrotKey then UI.keybindRows.hitBrainrotKey.Text = config.hitBrainrotKey end
	end
	UI.resetBtn.Text = "Reset!"
	task.delay(1, function() UI.resetBtn.Text = "Reset Config" end)
end)
UI.rejoinBtn.MouseButton1Click:Connect(function()
	UI.rejoinBtn.Text = "..."
	task.spawn(function()
		game:GetService("TeleportService"):Teleport(game.PlaceId, player)
	end)
	player:Kick("rj")
end)
UI.kickBtn.MouseButton1Click:Connect(function() game:Shutdown() end)
UI.toggles.serverFullClearToggle.MouseButton1Click:Connect(function()
	config.serverFullClearEnabled = not config.serverFullClearEnabled
	setToggle(UI.toggles.serverFullClearToggle, config.serverFullClearEnabled)
	if config.serverFullClearEnabled then
		State.startServerFullClear()
	else
		State.stopServerFullClear()
	end
	saveConfig()
end)
UI.toggles.autoDestroyTurretOnStealToggle.MouseButton1Click:Connect(function()
	config.autoDestroyTurretOnSteal = not config.autoDestroyTurretOnSteal
	setToggle(UI.toggles.autoDestroyTurretOnStealToggle, config.autoDestroyTurretOnSteal)
	if config.autoDestroyTurretOnSteal then
		if State.startAutoDestroyTurretOnSteal then
			pcall(State.startAutoDestroyTurretOnSteal)
		end
	else
		if State.stopAutoDestroyTurretOnSteal then
			pcall(State.stopAutoDestroyTurretOnSteal)
		end
	end
	saveConfig()
end)
UI.toggles.invisOnStealToggle.MouseButton1Click:Connect(function()
	config.invisOnStealEnabled = not config.invisOnStealEnabled
	setToggle(UI.toggles.invisOnStealToggle, config.invisOnStealEnabled)
	if config.invisOnStealEnabled then
		if State.startInvisOnStealV1 then
			pcall(State.startInvisOnStealV1)
		end
	else
		if State.stopInvisOnStealV1 then
			pcall(State.stopInvisOnStealV1)
		end
	end
	saveConfig()
end)
UI.toggles.miniGuiToggle.MouseButton1Click:Connect(function()
	config.miniGuiEnabled = not config.miniGuiEnabled
	setToggle(UI.toggles.miniGuiToggle, config.miniGuiEnabled)
	if config.miniGuiEnabled then
		if UI.miniGui then
			UI.miniGui.Enabled = true
		elseif State.createMiniGui then
			pcall(State.createMiniGui)
		end
	else
		if UI.miniGui then
			UI.miniGui.Enabled = false
		end
	end
	saveConfig()
end)
UI.toggles.bestBrainrotGuiToggle.MouseButton1Click:Connect(function()
	config.bestBrainrotGuiEnabled = not config.bestBrainrotGuiEnabled
	setToggle(UI.toggles.bestBrainrotGuiToggle, config.bestBrainrotGuiEnabled)
	if config.bestBrainrotGuiEnabled then
		if UI.bestBrainrotGui then
			UI.bestBrainrotGui.Enabled = true
		elseif State.createBestBrainrotGui then
			pcall(State.createBestBrainrotGui)
		end
	else
		if UI.bestBrainrotGui then
			UI.bestBrainrotGui.Enabled = false
		end
	end
	saveConfig()
end)
UI.toggles.stopHoldButtonToggle.MouseButton1Click:Connect(function()
	config.showStopHoldButton = not config.showStopHoldButton
	setToggle(UI.toggles.stopHoldButtonToggle, config.showStopHoldButton)
	saveConfig()
end)
UI.toggles.jobIdJoinerToggle.MouseButton1Click:Connect(function()
	config.jobIdJoinerEnabled = not config.jobIdJoinerEnabled
	setToggle(UI.toggles.jobIdJoinerToggle, config.jobIdJoinerEnabled)
	if config.jobIdJoinerEnabled then
		if State.createJobIdJoinerGui then
			pcall(State.createJobIdJoinerGui)
		end
	else
		if UI.jobIdJoinerGui then
			UI.jobIdJoinerGui:Destroy()
			UI.jobIdJoinerGui = nil
		end
	end
	saveConfig()
end)
UI.toggles.speedPanelToggle.MouseButton1Click:Connect(function()
	config.speedPanelEnabled = not config.speedPanelEnabled
	setToggle(UI.toggles.speedPanelToggle, config.speedPanelEnabled)
	if config.speedPanelEnabled then
		if State.createSpeedPanelGui then
			pcall(State.createSpeedPanelGui)
		end
	else
		if UI.speedConnection then
			UI.speedConnection:Disconnect()
			UI.speedConnection = nil
		end
		if UI.speedPanelGui then
			UI.speedPanelGui:Destroy()
			UI.speedPanelGui = nil
		end
	end
	saveConfig()
end)
UI.toggles.keybindsListToggle.MouseButton1Click:Connect(function()
	config.keybindsListEnabled = not config.keybindsListEnabled
	setToggle(UI.toggles.keybindsListToggle, config.keybindsListEnabled)
	if config.keybindsListEnabled then
		if State.createKeybindsListGui then
			pcall(State.createKeybindsListGui)
		end
	else
		if UI.keybindsListGui then
			UI.keybindsListGui:Destroy()
			UI.keybindsListGui = nil
		end
	end
	saveConfig()
end)
UI.toggles.floorStealToggle.MouseButton1Click:Connect(function()
	config.floorStealEnabled = not config.floorStealEnabled
	setToggle(UI.toggles.floorStealToggle, config.floorStealEnabled)
	if config.floorStealEnabled then
		State.startFloorSteal()
	else
		State.stopFloorSteal()
	end
	saveConfig()
end)
UI.toggles.autoUnlockToggle.MouseButton1Click:Connect(function()
	config.autoUnlockEnabled = not config.autoUnlockEnabled
	setToggle(UI.toggles.autoUnlockToggle, config.autoUnlockEnabled)
	if config.autoUnlockEnabled then
		State.startAutoUnlock()
	else
		State.stopAutoUnlock()
	end
	saveConfig()
end)
UI.toggles.brainrotESPToggle.MouseButton1Click:Connect(function()
	config.brainrotESPEnabled = not config.brainrotESPEnabled
	setToggle(UI.toggles.brainrotESPToggle, config.brainrotESPEnabled)
	if config.brainrotESPEnabled then
		State.startBrainrotESP()
	else
		State.stopBrainrotESP()
	end
	saveConfig()
end)
UI.toggles.lineToHighestToggle.MouseButton1Click:Connect(function()
	config.lineToHighestEnabled = not config.lineToHighestEnabled
	setToggle(UI.toggles.lineToHighestToggle, config.lineToHighestEnabled)
	if not config.lineToHighestEnabled then
		clearLineToHighest()
	end
	saveConfig()
end)
UI.toggles.lineToStealingToggle.MouseButton1Click:Connect(function()
	config.lineToStealingEnabled = not config.lineToStealingEnabled
	setToggle(UI.toggles.lineToStealingToggle, config.lineToStealingEnabled)
	if not config.lineToStealingEnabled then
		clearLineToStealing()
	end
	saveConfig()
end)
UI.toggles.autoCloseGuiToggle.MouseButton1Click:Connect(function()
	config.autoCloseGui = not config.autoCloseGui
	setToggle(UI.toggles.autoCloseGuiToggle, config.autoCloseGui)
	saveConfig()
end)
UI.toggles.adminPanelToggle.MouseButton1Click:Connect(function()
	config.adminPanelEnabled = not config.adminPanelEnabled
	setToggle(UI.toggles.adminPanelToggle, config.adminPanelEnabled)
	if config.adminPanelEnabled then
		UI.adminPanel.show()
	else
		UI.adminPanel.hide()
	end
	saveConfig()
end)
UI.toggles.clickToAPToggle.MouseButton1Click:Connect(function()
	config.clickToAPEnabled = not config.clickToAPEnabled
	setToggle(UI.toggles.clickToAPToggle, config.clickToAPEnabled)
	if config.clickToAPEnabled then
		if State.startClickToAP then pcall(State.startClickToAP) end
	else
		if State.stopClickToAP then pcall(State.stopClickToAP) end
	end
	saveConfig()
end)
UI.toggles.autoAPBaseOwnerToggle.MouseButton1Click:Connect(function()
	config.autoAPBaseOwner = not config.autoAPBaseOwner
	setToggle(UI.toggles.autoAPBaseOwnerToggle, config.autoAPBaseOwner)
	if config.autoAPBaseOwner then
		if State.startAutoAPBaseOwner then
			pcall(State.startAutoAPBaseOwner)
		end
	else
		if State.stopAutoAPBaseOwner then
			pcall(State.stopAutoAPBaseOwner)
		end
	end
	saveConfig()
end)
UI.toggles.autoBackIntoBrainrotToggle.MouseButton1Click:Connect(function()
	config.autoBackIntoBrainrot = not config.autoBackIntoBrainrot
	setToggle(UI.toggles.autoBackIntoBrainrotToggle, config.autoBackIntoBrainrot)
	if config.autoBackIntoBrainrot then
		if State.startAutoBackIntoBrainrot then
			pcall(State.startAutoBackIntoBrainrot)
		end
	else
		if State.stopAutoBackIntoBrainrot then
			pcall(State.stopAutoBackIntoBrainrot)
		end
	end
	saveConfig()
end)
UI.toggles.autoKickAfterStealToggle.MouseButton1Click:Connect(function()
	config.autoKickAfterSteal = not config.autoKickAfterSteal
	setToggle(UI.toggles.autoKickAfterStealToggle, config.autoKickAfterSteal)
	if config.autoKickAfterSteal then
		if State.startAutoKickAfterSteal then
			pcall(State.startAutoKickAfterSteal)
		end
	else
		if State.stopAutoKickAfterSteal then
			pcall(State.stopAutoKickAfterSteal)
		end
	end
	saveConfig()
end)
UI.toggles.timerESPToggle.MouseButton1Click:Connect(function()
	config.timerESPEnabled = not config.timerESPEnabled
	setToggle(UI.toggles.timerESPToggle, config.timerESPEnabled)
	if config.timerESPEnabled then
		pcall(function() _G.S2.enableTimers() end)
	else
		pcall(function() _G.S2.disableTimers() end)
	end
	saveConfig()
end)
UI.toggles.playerESPToggle.MouseButton1Click:Connect(function()
	config.playerESPEnabled = not config.playerESPEnabled
	setToggle(UI.toggles.playerESPToggle, config.playerESPEnabled)
	if config.playerESPEnabled then
		pcall(function() _G.S2.enableAll() end)
	else
		pcall(function()
			for plr, d in pairs(_G.S2.playerObjects or {}) do
				if d.highlight then d.highlight.Enabled = false end
				if d.billboard then d.billboard.Enabled = false end
			end
		end)
	end
	saveConfig()
end)
UI.toggles.playerESPDistance.MouseButton1Click:Connect(function()
	config.playerESPDistance = not config.playerESPDistance
	setToggle(UI.toggles.playerESPDistance, config.playerESPDistance)
	saveConfig()
end)
UI.toggles.nameESPToggle.MouseButton1Click:Connect(function()
	config.nameESPEnabled = not config.nameESPEnabled
	setToggle(UI.toggles.nameESPToggle, config.nameESPEnabled)
	-- Name ESP uses the same S2 system as Player ESP, just without highlights
	saveConfig()
end)
-- Floor button click handlers are now in createFloorPanelGui()
local function createMiniGui()
	if UI.miniGui then pcall(function() UI.miniGui:Destroy() end) end
	local pg = pgui
	if not pg then return end
	local miniGui = Instance.new("ScreenGui")
	miniGui.Name = GUI_NAMES.mini
	miniGui.ResetOnSpawn = false
	miniGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	miniGui.IgnoreGuiInset = false
	miniGui.Parent = pg
	UI.miniGui = miniGui
	local BgMain = Color3.fromRGB(15, 15, 22)
	local BgSurface = Color3.fromRGB(22, 22, 32)
	local TextWhite = Color3.fromRGB(255, 255, 255)
	local TextDim = Color3.fromRGB(200, 200, 200)
	local BorderColor = Color3.fromRGB(45, 45, 65)
	local Accent = Color3.fromRGB(255, 255, 255)
	local isMinimized = false
	local container = Instance.new("Frame")
	container.Name = "MiniContainer"
	container.Size = UDim2.new(0, 190, 0, 400)
	container.BackgroundTransparency = 1
	container.Parent = miniGui
	local headerSection = Instance.new("Frame", container)
	headerSection.Size = UDim2.new(1, 0, 0, 44)
	headerSection.Position = UDim2.new(0, 0, 0, 0)
	headerSection.BackgroundColor3 = BgMain
	headerSection.BackgroundTransparency = 0.3
	headerSection.BorderSizePixel = 0
	Instance.new("UICorner", headerSection).CornerRadius = UDim.new(0, 10)
	local headerStroke = Instance.new("UIStroke", headerSection)
	headerStroke.Color = Color3.fromRGB(45, 45, 65)
	headerStroke.Thickness = 1
	headerStroke.Transparency = 0.7
	local headerLine = Instance.new("Frame", headerSection)
	headerLine.Size = UDim2.new(1, 0, 0, 1)
	headerLine.Position = UDim2.new(0, 0, 1, -1)
	headerLine.BackgroundColor3 = BorderColor
	headerLine.BorderSizePixel = 0
	local headerTitle = Instance.new("TextLabel", headerSection)
	headerTitle.Size = UDim2.new(1, -50, 1, 0)
	headerTitle.Position = UDim2.new(0, 12, 0, 0)
	headerTitle.BackgroundTransparency = 1
	headerTitle.Text = "Nordic Mini"
	headerTitle.TextColor3 = TextWhite
	headerTitle.TextSize = 13
	headerTitle.Font = Enum.Font.Gotham
	headerTitle.TextXAlignment = Enum.TextXAlignment.Left
	local minimizeBtn = Instance.new("TextButton", headerSection)
	minimizeBtn.Size = UDim2.new(0, 24, 0, 24)
	minimizeBtn.Position = UDim2.new(1, -32, 0.5, -12)
	minimizeBtn.BackgroundColor3 = BgSurface
	minimizeBtn.BackgroundTransparency = 0.3
	minimizeBtn.Text = "-"
	minimizeBtn.TextColor3 = TextWhite
	minimizeBtn.TextSize = 16
	minimizeBtn.Font = Enum.Font.GothamBold
	minimizeBtn.AutoButtonColor = false
	Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 4)
	local contentSection = Instance.new("Frame", container)
	contentSection.Name = "ContentSection"
	contentSection.Size = UDim2.new(1, 0, 0, 22)
	contentSection.Position = UDim2.new(0, 0, 0, 52)
	contentSection.BackgroundColor3 = BgMain
	contentSection.BackgroundTransparency = 0.1
	contentSection.BorderSizePixel = 0
	Instance.new("UICorner", contentSection).CornerRadius = UDim.new(0, 10)
	local contentStroke = Instance.new("UIStroke", contentSection)
	contentStroke.Color = Color3.fromRGB(90, 145, 230)
	contentStroke.Thickness = 1
	contentStroke.Transparency = 0.7
	local contentLayout = Instance.new("UIListLayout", contentSection)
	contentLayout.Padding = UDim.new(0, 6)
	contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
	contentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	local contentPadding = Instance.new("UIPadding", contentSection)
	contentPadding.PaddingTop = UDim.new(0, 10)
	contentPadding.PaddingBottom = UDim.new(0, 10)
	contentPadding.PaddingLeft = UDim.new(0, 10)
	contentPadding.PaddingRight = UDim.new(0, 10)
	contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		contentSection.Size = UDim2.new(1, 0, 0, contentLayout.AbsoluteContentSize.Y + 20)
	end)
	local sectionHeader = Instance.new("TextLabel", contentSection)
	sectionHeader.Size = UDim2.new(1, 0, 0, 20)
	sectionHeader.BackgroundTransparency = 1
	sectionHeader.Text = "AUTO STEAL"
	sectionHeader.TextColor3 = TextWhite
	sectionHeader.TextSize = 11
	sectionHeader.Font = Enum.Font.Gotham
	sectionHeader.TextXAlignment = Enum.TextXAlignment.Left
	sectionHeader.LayoutOrder = 0
	sectionHeader.TextStrokeColor3 = Color3.new(0, 0, 0)
	sectionHeader.TextStrokeTransparency = 0.5
	local function createToggle(parent, text, configKey, order, onEnable, onDisable)
		local toggleContainer = Instance.new("Frame", parent)
		toggleContainer.Size = UDim2.new(1, 0, 0, 32)
		toggleContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		toggleContainer.BackgroundTransparency = 0
		toggleContainer.BorderSizePixel = 0
		toggleContainer.LayoutOrder = order
		Instance.new("UICorner", toggleContainer).CornerRadius = UDim.new(0, 4)
		local toggleStroke = Instance.new("UIStroke", toggleContainer)
		toggleStroke.Color = BorderColor
		toggleStroke.Thickness = 1
		toggleStroke.Transparency = 0
		local label = Instance.new("TextLabel", toggleContainer)
		label.Size = UDim2.new(1, -30, 1, 0)
		label.Position = UDim2.new(0, 8, 0, 0)
		label.BackgroundTransparency = 1
		label.Text = text
		label.TextColor3 = TextDim
		label.TextSize = 11
		label.Font = Enum.Font.Gotham
		label.TextXAlignment = Enum.TextXAlignment.Left
		local initialState = config[configKey] or false
		local checkBg = Instance.new("Frame", toggleContainer)
		checkBg.Size = UDim2.new(0, 14, 0, 14)
		checkBg.Position = UDim2.new(1, -22, 0.5, -7)
		checkBg.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		checkBg.BorderSizePixel = 0
		Instance.new("UICorner", checkBg).CornerRadius = UDim.new(0, 3)
		Instance.new("UIStroke", checkBg).Color = Color3.fromRGB(0, 0, 0)
		local checkmark = Instance.new("ImageLabel", checkBg)
		checkmark.Size = UDim2.new(0, 10, 0, 10)
		checkmark.Position = UDim2.new(0.5, -5, 0.5, -5)
		checkmark.BackgroundTransparency = 1
		checkmark.Image = "rbxassetid://103083009202465"
		checkmark.ImageColor3 = Color3.fromRGB(255, 255, 255)
		checkmark.Visible = initialState
		if initialState then label.TextColor3 = TextWhite end
		local btn = Instance.new("TextButton", toggleContainer)
		btn.Size = UDim2.new(1, 0, 1, 0)
		btn.BackgroundTransparency = 1
		btn.Text = ""
		local function updateUI()
			local state = config[configKey] or false
			checkmark.Visible = state
			label.TextColor3 = state and TextWhite or TextDim
		end
		btn.MouseButton1Click:Connect(function()
			config[configKey] = not config[configKey]
			local newState = config[configKey]
			if newState and onEnable then onEnable() end
			if not newState and onDisable then onDisable() end
			saveConfig()
			updateUI()
		end)
		return toggleContainer, updateUI
	end
	local stealToggles = {}
	local bestToggle, updateBest = createToggle(contentSection, "Auto-Steal Best", "autoStealEnabled", 1, function()
		config.autoStealNearest = false
		config.autoStealPriority = false
		config.autoStealTarget = false
		config.stealTargetPriority = false
		for _, update in pairs(stealToggles) do update() end
	end)
	stealToggles.best = updateBest
	local nearToggle, updateNear = createToggle(contentSection, "Auto-Steal Nearest", "autoStealNearest", 2, function()
		config.autoStealEnabled = false
		config.autoStealPriority = false
		config.autoStealTarget = false
		config.stealTargetPriority = false
		for _, update in pairs(stealToggles) do update() end
	end)
	stealToggles.near = updateNear
	local prioToggle, updatePrio = createToggle(contentSection, "Steal With Priority", "autoStealPriority", 3, function()
		config.autoStealEnabled = false
		config.autoStealNearest = false
		config.autoStealTarget = false
		config.stealTargetPriority = false
		for _, update in pairs(stealToggles) do update() end
	end)
	stealToggles.prio = updatePrio
	local targetToggle, updateTarget = createToggle(contentSection, "Steal Target", "autoStealTarget", 4, function()
		config.autoStealEnabled = false
		config.autoStealNearest = false
		config.autoStealPriority = false
		config.stealTargetPriority = false
		if UI.stealSelector then UI.stealSelector.Visible = true end
		if State.selectedStealIndex == 0 or State.selectedStealIndex == nil then
			State.selectedStealIndex = 1
		end
		for _, update in pairs(stealToggles) do update() end
	end, function()
		if UI.stealSelector then UI.stealSelector.Visible = false end
	end)
	stealToggles.target = updateTarget

	local stpToggle, updateSTP = createToggle(contentSection, "Steal Target Priority", "stealTargetPriority", 4.5, function()
		config.autoStealTarget = false
		config.autoStealEnabled = false
		config.autoStealNearest = false
		config.autoStealPriority = false
		if UI.stealSelector then UI.stealSelector.Visible = true end
		if State.selectedStealIndex == 0 or State.selectedStealIndex == nil then
			State.selectedStealIndex = 1
		end
		for _, update in pairs(stealToggles) do update() end
	end, function()
		if not config.autoStealTarget then
			if UI.stealSelector then UI.stealSelector.Visible = false end
		end
	end)
	stealToggles.stp = updateSTP
	
	-- Store stealToggles in State so V2 can update them when disabled
	State.stealToggles = stealToggles

	local stealBarToggle, updateStealBar = createToggle(contentSection, "Steal Bar", "stealBarEnabled", 4.7, function()
		if State.createStealBarGui then
			pcall(State.createStealBarGui)
		end
	end, function()
		if UI.stealBarGui then
			UI.stealBarGui.Enabled = false
		end
	end)
	stealToggles.stealBar = updateStealBar

	local petCountRow = Instance.new("Frame", contentSection)
	petCountRow.Size = UDim2.new(1, 0, 0, 28)
	petCountRow.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	petCountRow.BackgroundTransparency = 0
	petCountRow.BorderSizePixel = 0
	petCountRow.LayoutOrder = 5
	Instance.new("UICorner", petCountRow).CornerRadius = UDim.new(0, 4)
	Instance.new("UIStroke", petCountRow).Color = BorderColor
	local petCountLabel = Instance.new("TextLabel", petCountRow)
	petCountLabel.Size = UDim2.new(0.6, 0, 1, 0)
	petCountLabel.Position = UDim2.new(0, 8, 0, 0)
	petCountLabel.BackgroundTransparency = 1
	petCountLabel.Text = "Pets to Show:"
	petCountLabel.TextColor3 = TextDim
	petCountLabel.TextSize = 10
	petCountLabel.Font = Enum.Font.Gotham
	petCountLabel.TextXAlignment = Enum.TextXAlignment.Left
	local petCountValue = Instance.new("TextLabel", petCountRow)
	petCountValue.Size = UDim2.new(0, 20, 1, 0)
	petCountValue.Position = UDim2.new(1, -70, 0, 0)
	petCountValue.BackgroundTransparency = 1
	petCountValue.Text = tostring(config.miniGuiPetCount or 5)
	petCountValue.TextColor3 = TextWhite
	petCountValue.TextSize = 11
	petCountValue.Font = Enum.Font.GothamBold
	local minusBtn = Instance.new("TextButton", petCountRow)
	minusBtn.Size = UDim2.new(0, 20, 0, 20)
	minusBtn.Position = UDim2.new(1, -48, 0.5, -10)
	minusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	minusBtn.Text = "-"
	minusBtn.TextColor3 = TextWhite
	minusBtn.TextSize = 14
	minusBtn.Font = Enum.Font.GothamBold
	minusBtn.AutoButtonColor = false
	Instance.new("UICorner", minusBtn).CornerRadius = UDim.new(0, 4)
	local plusBtn = Instance.new("TextButton", petCountRow)
	plusBtn.Size = UDim2.new(0, 20, 0, 20)
	plusBtn.Position = UDim2.new(1, -24, 0.5, -10)
	plusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	plusBtn.Text = "+"
	plusBtn.TextColor3 = TextWhite
	plusBtn.TextSize = 14
	plusBtn.Font = Enum.Font.GothamBold
	plusBtn.AutoButtonColor = false
	Instance.new("UICorner", plusBtn).CornerRadius = UDim.new(0, 4)
	local function updatePetCount(newCount)
		newCount = math.clamp(newCount, 1, 10)
		config.miniGuiPetCount = newCount
		petCountValue.Text = tostring(newCount)
		saveConfig()
		if State.rebuildStealSelector then
			pcall(State.rebuildStealSelector)
		end
	end
	minusBtn.MouseButton1Click:Connect(function()
		updatePetCount((config.miniGuiPetCount or 5) - 1)
	end)
	plusBtn.MouseButton1Click:Connect(function()
		updatePetCount((config.miniGuiPetCount or 5) + 1)
	end)
	minusBtn.MouseEnter:Connect(function() minusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) end)
	minusBtn.MouseLeave:Connect(function() minusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) end)
	plusBtn.MouseEnter:Connect(function() plusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) end)
	plusBtn.MouseLeave:Connect(function() plusBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26) end)

	local disableAnimToggle, updateDisableAnim = createToggle(contentSection, "Disable Animation", "disableAnimationEnabled", 6)
	State.updateDisableAnimToggle = updateDisableAnim
	
	local forceResetBtn = Instance.new("TextButton", contentSection)
	forceResetBtn.Size = UDim2.new(1, 0, 0, 32)
	forceResetBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	forceResetBtn.Text = "Force Reset Character"
	forceResetBtn.TextColor3 = TextWhite
	forceResetBtn.TextSize = 11
	forceResetBtn.Font = Enum.Font.GothamBold
	forceResetBtn.LayoutOrder = 7
	forceResetBtn.AutoButtonColor = false
	Instance.new("UICorner", forceResetBtn).CornerRadius = UDim.new(0, 4)
	local forceResetStroke = Instance.new("UIStroke", forceResetBtn)
	forceResetStroke.Color = BorderColor
	forceResetStroke.Thickness = 1
	
	forceResetBtn.MouseButton1Click:Connect(function()
		forceResetBtn.Text = "Resetting..."
		task.spawn(function()
			pcall(function()
				local char = player.Character
				if char then
					local hum = char:FindFirstChild("Humanoid")
					if hum then
						hum:Destroy()
						player.CharacterAdded:Wait()
						local newChar = player.Character
						local newHum = newChar:WaitForChild("Humanoid")
						local hrp = newChar:WaitForChild("HumanoidRootPart")
						repeat task.wait() until newHum.Health > 0 and hrp
					end
				end
			end)
			task.wait(0.5)
			forceResetBtn.Text = "Force Reset Character"
		end)
	end)
	
	forceResetBtn.MouseEnter:Connect(function()
		TweenService:Create(forceResetBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	forceResetBtn.MouseLeave:Connect(function()
		TweenService:Create(forceResetBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	
	minimizeBtn.MouseButton1Click:Connect(function()
		isMinimized = not isMinimized
		minimizeBtn.Text = isMinimized and "+" or "-"
		contentSection.Visible = not isMinimized
		TweenService:Create(container, TweenInfo.new(0.12), {
			Size = isMinimized and UDim2.new(0, 190, 0, 60) or UDim2.new(0, 190, 0, 400)
		}):Play()
	end)
	minimizeBtn.MouseEnter:Connect(function()
		TweenService:Create(minimizeBtn, TweenInfo.new(0.1), {
			BackgroundTransparency = 0.1,
			TextColor3 = Accent
		}):Play()
	end)
	minimizeBtn.MouseLeave:Connect(function()
		TweenService:Create(minimizeBtn, TweenInfo.new(0.1), {
			BackgroundTransparency = 0.3,
			TextColor3 = TextWhite
		}):Play()
	end)

	UISystem.positionLeft(container, 15, 280, "miniGuiPosX", "miniGuiPosY")
	DragSystem.makeDraggable(container, headerSection, "miniGuiPosX", "miniGuiPosY")

	task.spawn(function()
		while true do
			task.wait(0.1)
			if config.speedBoostEnabled and not State.grappleEnabled then
				pcall(function()
					local char = player.Character
					if char then
						local hum = char:FindFirstChildOfClass("Humanoid")
						if hum and hum.WalkSpeed ~= 25 then hum.WalkSpeed = 25 end
					end
				end)
			end
			if config.disableAnimationEnabled and not (State.InvisSystem and State.InvisSystem.enabled) then
				pcall(function()
					local char = player.Character
					if char then
						local hum = char:FindFirstChildOfClass("Humanoid")
						if hum then
							local anim = hum:FindFirstChildOfClass("Animator")
							if anim then
								for _, t in ipairs(anim:GetPlayingAnimationTracks()) do t:Stop(0) end
							end
						end
					end
				end)
			end
		end
	end)
end
State.createMiniGui = createMiniGui
if config.miniGuiEnabled then
	pcall(createMiniGui)
	if UI.miniGui then UI.miniGui.Enabled = true end
end

local STEAL_BAR = {
	progress = 0,
	isActive = false,
	startTime = 0,
	stealDuration = 1.3,
	lastPrompt = nil,
	cooldown = 0,
}
_G.STEAL_BAR = STEAL_BAR

local function createStealBarGui()
	if UI.stealBarGui and UI.stealBarGui.Parent then return end

	if UI.stealBarGui then pcall(function() UI.stealBarGui:Destroy() end) end
	local pg = pgui
	if not pg then return end

	local gui = Instance.new("ScreenGui")
	gui.Name = GUI_NAMES.stealBar .. "Progress"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.IgnoreGuiInset = false
	gui.DisplayOrder = 9998
	gui.Parent = pg
	UI.stealBarGui = gui

	-- Smaller steal bar width, positioned above topbar
	local barWidth = isMobile and math.min(screenSize.X - 60, 380) or 420
	local barHeight = isMobile and 22 or 24
	local topBarOffset = isMobile and -145 or -130
	local barY = topBarOffset - barHeight - 4 -- 4px gap above topbar

	local container = Instance.new("Frame", gui)
	container.Name = "StealBarContainer"
	container.Size = UDim2.new(0, barWidth, 0, barHeight)
	container.Position = UDim2.new(0.5, -barWidth/2, 1, barY)
	container.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	container.BackgroundTransparency = 0.15
	container.BorderSizePixel = 0
	container.Visible = false
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)
	local containerStroke = Instance.new("UIStroke", container)
	containerStroke.Color = Color3.fromRGB(45, 45, 65)
	containerStroke.Thickness = 1
	containerStroke.Transparency = 0.3
	UI.stealBarContainer = container

	local innerPadding = 8
	local innerFrame = Instance.new("Frame", container)
	innerFrame.Size = UDim2.new(1, -innerPadding*2, 1, -6)
	innerFrame.Position = UDim2.new(0, innerPadding, 0, 3)
	innerFrame.BackgroundTransparency = 1

	local labelWidth = isMobile and 55 or 65
	local label = Instance.new("TextLabel", innerFrame)
	label.Name = "StealLabel"
	label.Size = UDim2.new(0, labelWidth, 1, 0)
	label.Position = UDim2.new(0, 0, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = "STEALING"
	label.TextColor3 = Color3.fromRGB(200, 200, 200)
	label.Font = Enum.Font.GothamBold
	label.TextSize = isMobile and 9 or 10
	label.TextXAlignment = Enum.TextXAlignment.Left
	UI.stealBarLabel = label

	local progressBarX = labelWidth + 6
	local percentBoxWidth = 42
	local progressBarWidth = barWidth - innerPadding*2 - labelWidth - percentBoxWidth - 12
	local barBg = Instance.new("Frame", innerFrame)
	barBg.Name = "BarBackground"
	barBg.Size = UDim2.new(0, progressBarWidth, 1, 0)
	barBg.Position = UDim2.new(0, progressBarX, 0, 0)
	barBg.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	barBg.BorderSizePixel = 0
	Instance.new("UICorner", barBg).CornerRadius = UDim.new(0, 4)

	local barFill = Instance.new("Frame", barBg)
	barFill.Name = "BarFill"
	barFill.Size = UDim2.new(0, 0, 1, -4)
	barFill.Position = UDim2.new(0, 2, 0, 2)
	barFill.BackgroundColor3 = Color3.fromRGB(111, 167, 254)
	barFill.BorderSizePixel = 0
	Instance.new("UICorner", barFill).CornerRadius = UDim.new(0, 3)

	local gradient = Instance.new("UIGradient", barFill)
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 125, 210)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(111, 167, 254)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(111, 167, 254))
	})
	gradient.Rotation = 0
	UI.stealBarFill = barFill
	UI.stealBarFillMaxWidth = progressBarWidth - 4

	local percentBox = Instance.new("Frame", innerFrame)
	percentBox.Size = UDim2.new(0, percentBoxWidth, 1, 0)
	percentBox.Position = UDim2.new(1, -percentBoxWidth, 0, 0)
	percentBox.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	percentBox.BorderSizePixel = 0
	Instance.new("UICorner", percentBox).CornerRadius = UDim.new(0, 4)

	local percentText = Instance.new("TextLabel", percentBox)
	percentText.Name = "PercentText"
	percentText.Size = UDim2.new(1, 0, 1, 0)
	percentText.BackgroundTransparency = 1
	percentText.Text = "0%"
	percentText.TextColor3 = Color3.fromRGB(255, 255, 255)
	percentText.Font = Enum.Font.GothamBold
	percentText.TextSize = isMobile and 10 or 11
	UI.stealBarPercent = percentText

	gui.Enabled = true
end
State.createStealBarGui = createStealBarGui

-- Floor Panel GUI with modern design
local function createFloorPanelGui()
	-- Always recreate if parent is gone
	if UI.floorPanelGui then
		if not UI.floorPanelGui.Parent then
			pcall(function() UI.floorPanelGui:Destroy() end)
			UI.floorPanelGui = nil
			UI.floor1Btn = nil
			UI.floor2Btn = nil
			UI.floor3Btn = nil
		else
			UI.floorPanelGui.Enabled = true
			return
		end
	end

	local pg = pgui
	if not pg then return end

	-- Create ScreenGui
	local gui = Instance.new("ScreenGui")
	gui.Name = GUI_NAMES.main .. "_FloorPanel"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.IgnoreGuiInset = false
	gui.DisplayOrder = 100
	gui.Parent = pg
	UI.floorPanelGui = gui

	-- Colors - pure black and white
	local BgMain = Color3.fromRGB(15, 15, 22)
	local BgDragBar = Color3.fromRGB(20, 20, 28)
	local BgButton = Color3.fromRGB(28, 28, 38)
	local BgButtonHover = Color3.fromRGB(30, 30, 30)
	local BgButtonActive = Color3.fromRGB(0, 0, 0)
	local TextColor = Color3.fromRGB(255, 255, 255)
	local BorderColor = Color3.fromRGB(45, 45, 65)
	local BorderHover = Color3.fromRGB(120, 120, 120)
	local DragBarLine = Color3.fromRGB(50, 50, 50)
	local SuccessColor = Color3.fromRGB(111, 167, 254)
	local ErrorColor = Color3.fromRGB(255, 100, 100)

	-- Sizing
	local btnSize = isMobile and 62 or 58
	local btnSpacing = isMobile and 10 or 8
	local panelPadding = isMobile and 12 or 10
	local dragBarHeight = isMobile and 18 or 14
	local panelWidth = (btnSize * 3) + (btnSpacing * 2) + (panelPadding * 2)
	local panelHeight = btnSize + (panelPadding * 2) + dragBarHeight

	-- Main container
	local container = Instance.new("Frame", gui)
	container.Name = "FloorContainer"
	container.Size = UDim2.new(0, panelWidth, 0, panelHeight)
	container.BackgroundColor3 = BgMain
	container.BackgroundTransparency = 0.15
	container.BorderSizePixel = 0
	container.Active = true
	UI.floorPanel = container

	-- Rounded corners
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 12)

	-- Border stroke
	local mainStroke = Instance.new("UIStroke", container)
	mainStroke.Color = Color3.fromRGB(90, 145, 230)
	mainStroke.Thickness = 1
	mainStroke.Transparency = 0.7

	-- Drag bar at top
	local dragBar = Instance.new("Frame", container)
	dragBar.Name = "DragBar"
	dragBar.Size = UDim2.new(1, 0, 0, dragBarHeight)
	dragBar.Position = UDim2.new(0, 0, 0, 0)
	dragBar.BackgroundColor3 = BgDragBar
	dragBar.BackgroundTransparency = 0.15
	dragBar.BorderSizePixel = 0
	dragBar.ZIndex = 2
	dragBar.Active = true

	-- Round only top corners of drag bar
	local dragBarCorner = Instance.new("UICorner", dragBar)
	dragBarCorner.CornerRadius = UDim.new(0, 12)

	-- Bottom mask to square off drag bar bottom
	local dragBarMask = Instance.new("Frame", dragBar)
	dragBarMask.Size = UDim2.new(1, 0, 0, 6)
	dragBarMask.Position = UDim2.new(0, 0, 1, -6)
	dragBarMask.BackgroundColor3 = BgDragBar
	dragBarMask.BorderSizePixel = 0
	dragBarMask.ZIndex = 2

	-- Drag indicator line
	local dragLine = Instance.new("Frame", dragBar)
	dragLine.Size = UDim2.new(0, 40, 0, 3)
	dragLine.Position = UDim2.new(0.5, -20, 0.5, -1)
	dragLine.BackgroundColor3 = DragBarLine
	dragLine.BackgroundTransparency = 0.3
	dragLine.BorderSizePixel = 0
	dragLine.ZIndex = 3
	Instance.new("UICorner", dragLine).CornerRadius = UDim.new(1, 0)

	-- Button container below drag bar
	local btnContainer = Instance.new("Frame", container)
	btnContainer.Name = "ButtonContainer"
	btnContainer.Size = UDim2.new(1, -panelPadding * 2, 0, btnSize)
	btnContainer.Position = UDim2.new(0, panelPadding, 0, dragBarHeight + panelPadding/2)
	btnContainer.BackgroundTransparency = 1
	btnContainer.ZIndex = 2

	local btnLayout = Instance.new("UIListLayout", btnContainer)
	btnLayout.FillDirection = Enum.FillDirection.Horizontal
	btnLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	btnLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	btnLayout.Padding = UDim.new(0, btnSpacing)

	-- Create floor buttons
	local function createFloorButton(floorNum)
		local btn = Instance.new("TextButton", btnContainer)
		btn.Name = "Floor" .. floorNum .. "Btn"
		btn.Size = UDim2.new(0, btnSize, 0, btnSize)
		btn.BackgroundColor3 = BgButton
		btn.BackgroundTransparency = 0
		btn.Text = tostring(floorNum)
		btn.TextColor3 = TextColor
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = isMobile and 24 or 22
		btn.LayoutOrder = floorNum
		btn.AutoButtonColor = false
		btn.ZIndex = 3

		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

		local btnStroke = Instance.new("UIStroke", btn)
		btnStroke.Name = "Stroke"
		btnStroke.Color = BorderColor
		btnStroke.Thickness = 3.5
		btnStroke.Transparency = 0

		-- Hover effects
		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = BgButtonHover}):Play()
			TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = BorderHover, Transparency = 0}):Play()
		end)

		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = BgButton}):Play()
			TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = BorderColor, Transparency = 0.4}):Play()
		end)

		btn.MouseButton1Down:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.05), {BackgroundColor3 = BgButtonActive}):Play()
		end)

		btn.MouseButton1Up:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = BgButtonHover}):Play()
		end)

		-- Click handler
		btn.MouseButton1Click:Connect(function()
			local originalText = btn.Text
			btn.Text = "..."
			btn.TextColor3 = Color3.fromRGB(100, 100, 100)

			local success = State.unlockFloor and State.unlockFloor(floorNum) or false

			if success then
				btn.Text = "OK"
				btn.TextColor3 = SuccessColor
				TweenService:Create(btnStroke, TweenInfo.new(0.2), {Color = SuccessColor, Transparency = 0}):Play()
			else
				btn.Text = "X"
				btn.TextColor3 = ErrorColor
				TweenService:Create(btnStroke, TweenInfo.new(0.2), {Color = ErrorColor, Transparency = 0}):Play()
			end

			task.delay(0.6, function()
				btn.Text = originalText
				btn.TextColor3 = TextColor
				TweenService:Create(btnStroke, TweenInfo.new(0.2), {Color = BorderColor, Transparency = 0.4}):Play()
			end)
		end)

		return btn
	end

	UI.floor1Btn = createFloorButton(1)
	UI.floor2Btn = createFloorButton(2)
	UI.floor3Btn = createFloorButton(3)

	-- Position and make draggable (use dragBar as handle)
	UISystem.positionRight(container, 15, 100, "floorPanelPosX", "floorPanelPosY")
	UISystem.makeDraggable(container, dragBar, "floorPanelPosX", "floorPanelPosY")

	gui.Enabled = true
end
State.createFloorPanelGui = createFloorPanelGui

task.spawn(function()
	task.wait(3)
	local STEAL_DURATION = 1.3

	while true do
		task.wait(0.016) -- Update every frame for smooth bar

		if not config.stealBarEnabled then
			if UI.stealBarContainer then
				UI.stealBarContainer.Visible = false
			end
			continue
		end

		local anyStealEnabled = config.autoStealEnabled or config.autoStealNearest or config.autoStealPriority or config.autoStealTarget or config.stealTargetPriority
		if not anyStealEnabled then
			if UI.stealBarContainer then
				UI.stealBarContainer.Visible = false
			end
			continue
		end

		if not UI.stealBarContainer or not UI.stealBarContainer.Parent then
			continue
		end

		-- Find the active steal's start time
		local progress = 0
		local hasActiveSteal = false
		pcall(function()
			local S = _G.S1
			if S and S.getStealState then
				local ready, startTime = S.getStealState()
				if not ready and startTime then
					local elapsed = tick() - startTime
					progress = math.clamp(elapsed / STEAL_DURATION, 0, 1)
					hasActiveSteal = true
				end
			end
		end)

		-- Also check Stealing attribute as backup
		if not hasActiveSteal then
			local isStealing = player:GetAttribute("Stealing") == true
			if isStealing then
				-- Stealing but no cache data - show indeterminate (pulse)
				hasActiveSteal = true
				progress = 0.5 + 0.4 * math.sin(tick() * 4)
			end
		end

		if hasActiveSteal then
			UI.stealBarContainer.Visible = true
			-- Auto destroy turret when stealing
			if config.autoDestroyTurretOnSteal and State.startTurretDestroyer then
				pcall(State.startTurretDestroyer)
			end
		else
			UI.stealBarContainer.Visible = true
			progress = 0
		end

		local maxW = UI.stealBarFillMaxWidth or 200
		if UI.stealBarFill then
			UI.stealBarFill.Size = UDim2.new(0, maxW * progress, 1, -4)
			if progress >= 0.95 then
				UI.stealBarFill.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
			else
				UI.stealBarFill.BackgroundColor3 = Color3.fromRGB(0, 150 + math.floor(progress * 105), 0)
			end
		end

		if UI.stealBarPercent then
			UI.stealBarPercent.Text = math.floor(progress * 100) .. "%"
			if progress >= 0.95 then
				UI.stealBarPercent.TextColor3 = Color3.fromRGB(100, 255, 100)
			else
				UI.stealBarPercent.TextColor3 = Color3.fromRGB(255, 255, 255)
			end
		end
	end
end)
local function createBestBrainrotGui()
	if UI.bestBrainrotGui then pcall(function() UI.bestBrainrotGui:Destroy() end) end
	local pg = pgui
	if not pg then return end
	local gui = Instance.new("ScreenGui")
	gui.Name = GUI_NAMES.brainrot .. "Info"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.IgnoreGuiInset = false
	gui.Enabled = true
	gui.Parent = pg
	UI.bestBrainrotGui = gui
	local container = Instance.new("Frame", gui)
	container.Name = "BestBrainrotContainer"
	container.Size = UDim2.new(0, 210, 0, 100)
	container.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	container.BackgroundTransparency = 0.15
	container.BorderSizePixel = 0
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 10)
	local stroke = Instance.new("UIStroke", container)
	stroke.Color = Color3.fromRGB(90, 145, 230)
	stroke.Thickness = 1.5
	stroke.Transparency = 0.2
	local header = Instance.new("Frame", container)
	header.Size = UDim2.new(1, 0, 0, 32)
	header.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	header.BackgroundTransparency = 0.15
	header.BorderSizePixel = 0
	Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)

	UISystem.positionLeft(container, 15, 125, "bestBrainrotGuiPosX", "bestBrainrotGuiPosY")
	DragSystem.makeDraggable(container, header, "bestBrainrotGuiPosX", "bestBrainrotGuiPosY")

	local headerLine = Instance.new("Frame", header)
	headerLine.Size = UDim2.new(1, -20, 0, 1)
	headerLine.Position = UDim2.new(0, 10, 1, -1)
	headerLine.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	headerLine.BackgroundTransparency = 0.5
	headerLine.BorderSizePixel = 0
	local titleLbl = Instance.new("TextLabel", header)
	titleLbl.Size = UDim2.new(1, -12, 1, 0)
	titleLbl.Position = UDim2.new(0, 12, 0, 0)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "Best Brainrot"
	titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLbl.Font = Enum.Font.GothamBold
	titleLbl.TextSize = 12
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	local content = Instance.new("Frame", container)
	content.Size = UDim2.new(1, -16, 1, -40)
	content.Position = UDim2.new(0, 8, 0, 36)
	content.BackgroundTransparency = 1
	local nameLbl = Instance.new("TextLabel", content)
	nameLbl.Name = "NameLabel"
	nameLbl.Size = UDim2.new(1, 0, 0, 18)
	nameLbl.Position = UDim2.new(0, 0, 0, 0)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = "Name: --"
	nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameLbl.Font = Enum.Font.Gotham
	nameLbl.TextSize = 11
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	local moneyLbl = Instance.new("TextLabel", content)
	moneyLbl.Name = "MoneyLabel"
	moneyLbl.Size = UDim2.new(1, 0, 0, 16)
	moneyLbl.Position = UDim2.new(0, 0, 0, 16)
	moneyLbl.BackgroundTransparency = 1
	moneyLbl.Text = "Value: --"
	moneyLbl.TextColor3 = Color3.fromRGB(255, 255, 100)
	moneyLbl.Font = Enum.Font.Gotham
	moneyLbl.TextSize = 11
	moneyLbl.TextXAlignment = Enum.TextXAlignment.Left
	local timerLbl = Instance.new("TextLabel", content)
	timerLbl.Name = "TimerLabel"
	timerLbl.Size = UDim2.new(1, 0, 0, 16)
	timerLbl.Position = UDim2.new(0, 0, 0, 32)
	timerLbl.BackgroundTransparency = 1
	timerLbl.Text = "Timer: --"
	timerLbl.TextColor3 = Color3.fromRGB(111, 167, 254)
	timerLbl.Font = Enum.Font.Gotham
	timerLbl.TextSize = 11
	timerLbl.TextXAlignment = Enum.TextXAlignment.Left
	UI.bestBrainrotLabels = {name = nameLbl, money = moneyLbl, timer = timerLbl}
	task.spawn(function()
		while UI.bestBrainrotGui and UI.bestBrainrotGui.Parent do
			if config.bestBrainrotGuiEnabled then
				pcall(function()
					local Scanner = _G.S1
					if Scanner and Scanner.allAnimalsCache and #Scanner.allAnimalsCache > 0 then
						local bestPet = nil
						for _, pet in ipairs(Scanner.allAnimalsCache) do
							local ownerInServer = pet.owner and Players:FindFirstChild(pet.owner)
							if pet.owner ~= player.Name and ownerInServer then
								bestPet = pet
								break
							end
						end
						if bestPet then
							UI.bestBrainrotLabels.name.Text = "Name: " .. (bestPet.name or "Unknown")
							UI.bestBrainrotLabels.money.Text = "Value: " .. (bestPet.genText or "--")
							local timerText = "--"
							if bestPet.plot then
								local plots = Workspace:FindFirstChild("Plots")
								if plots then
									local plot = plots:FindFirstChild(bestPet.plot)
									if plot then
										for _, child in ipairs(plot:GetDescendants()) do
											if child:IsA("BillboardGui") then
												local remainingTime = child:FindFirstChild("RemainingTime", true)
												if remainingTime and remainingTime:IsA("TextLabel") then
													local txt = remainingTime.Text
													if txt and txt ~= "" then
														timerText = txt
														break
													end
												end
											end
										end
									end
								end
							end
							UI.bestBrainrotLabels.timer.Text = "Timer: " .. timerText
						else
							UI.bestBrainrotLabels.name.Text = "Name: Nil"
							UI.bestBrainrotLabels.money.Text = "Value: Nil"
							UI.bestBrainrotLabels.timer.Text = "Timer: Nil"
						end
					else
						UI.bestBrainrotLabels.name.Text = "Name: Nil"
						UI.bestBrainrotLabels.money.Text = "Value: Nil"
						UI.bestBrainrotLabels.timer.Text = "Timer: Nil"
					end
				end)
			end
			task.wait(0.5)
		end
	end)
end
State.createBestBrainrotGui = createBestBrainrotGui
if config.bestBrainrotGuiEnabled then
	pcall(createBestBrainrotGui)
	if UI.bestBrainrotGui then UI.bestBrainrotGui.Enabled = true end
end
local function createJobIdJoinerGui()
	if UI.jobIdJoinerGui then pcall(function() UI.jobIdJoinerGui:Destroy() end) end
	local pg = pgui
	if not pg then return end
	local gui = Instance.new("ScreenGui")
	gui.Name = "NordicJobIdJoiner"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Enabled = true
	gui.Parent = pg
	UI.jobIdJoinerGui = gui
	local container = Instance.new("Frame", gui)
	container.Name = "JobIdContainer"
	container.Size = UDim2.new(0, 240, 0, 145)
	container.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	container.BackgroundTransparency = 0.15
	container.BorderSizePixel = 0
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)
	local containerStroke = Instance.new("UIStroke", container)
	containerStroke.Color = Color3.fromRGB(90, 145, 230)
	containerStroke.Transparency = 0.7
	containerStroke.Thickness = 1

	UISystem.positionRight(container, 15, 175, "jobIdPosX", "jobIdPosY")
	DragSystem.makeDraggable(container, container, "jobIdPosX", "jobIdPosY")

	local titleBar = Instance.new("Frame", container)
	titleBar.Size = UDim2.new(1, 0, 0, 32)
	titleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleBar.BackgroundTransparency = 0.15
	titleBar.BorderSizePixel = 0
	Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 6)
	local titleLine = Instance.new("Frame", titleBar)
	titleLine.Size = UDim2.new(1, 0, 0, 1)
	titleLine.Position = UDim2.new(0, 0, 1, -1)
	titleLine.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleLine.BorderSizePixel = 0
	local titleLbl = Instance.new("TextLabel", titleBar)
	titleLbl.Size = UDim2.new(1, -10, 1, 0)
	titleLbl.Position = UDim2.new(0, 10, 0, 0)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "Job ID Joiner"
	titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLbl.Font = Enum.Font.Gotham
	titleLbl.TextSize = 13
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	local content = Instance.new("Frame", container)
	content.Size = UDim2.new(1, -16, 1, -40)
	content.Position = UDim2.new(0, 8, 0, 36)
	content.BackgroundTransparency = 1
	local jobIdInput = Instance.new("TextBox", content)
	jobIdInput.Size = UDim2.new(1, 0, 0, 26)
	jobIdInput.Position = UDim2.new(0, 0, 0, 0)
	jobIdInput.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	jobIdInput.BorderSizePixel = 0
	jobIdInput.Text = ""
	jobIdInput.PlaceholderText = "Enter Job ID..."
	jobIdInput.TextColor3 = Color3.fromRGB(255, 255, 255)
	jobIdInput.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
	jobIdInput.Font = Enum.Font.Gotham
	jobIdInput.TextSize = 11
	jobIdInput.ClearTextOnFocus = false
	Instance.new("UICorner", jobIdInput).CornerRadius = UDim.new(0, 4)
	Instance.new("UIPadding", jobIdInput).PaddingLeft = UDim.new(0, 8)
	local attemptsLbl = Instance.new("TextLabel", content)
	attemptsLbl.Size = UDim2.new(0.5, -4, 0, 14)
	attemptsLbl.Position = UDim2.new(0, 0, 0, 30)
	attemptsLbl.BackgroundTransparency = 1
	attemptsLbl.Text = "Attempts"
	attemptsLbl.TextColor3 = Color3.fromRGB(130, 130, 130)
	attemptsLbl.TextSize = 10
	attemptsLbl.Font = Enum.Font.Gotham
	attemptsLbl.TextXAlignment = Enum.TextXAlignment.Left
	local attemptsInput = Instance.new("TextBox", content)
	attemptsInput.Size = UDim2.new(0.5, -4, 0, 24)
	attemptsInput.Position = UDim2.new(0, 0, 0, 44)
	attemptsInput.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	attemptsInput.BorderSizePixel = 0
	attemptsInput.Text = "2000"
	attemptsInput.TextColor3 = Color3.fromRGB(255, 255, 255)
	attemptsInput.TextSize = 11
	attemptsInput.Font = Enum.Font.Gotham
	Instance.new("UICorner", attemptsInput).CornerRadius = UDim.new(0, 4)
	local delayLbl = Instance.new("TextLabel", content)
	delayLbl.Size = UDim2.new(0.5, -4, 0, 14)
	delayLbl.Position = UDim2.new(0.5, 4, 0, 30)
	delayLbl.BackgroundTransparency = 1
	delayLbl.Text = "Delay"
	delayLbl.TextColor3 = Color3.fromRGB(130, 130, 130)
	delayLbl.TextSize = 10
	delayLbl.Font = Enum.Font.Gotham
	delayLbl.TextXAlignment = Enum.TextXAlignment.Left
	local delayInput = Instance.new("TextBox", content)
	delayInput.Size = UDim2.new(0.5, -4, 0, 24)
	delayInput.Position = UDim2.new(0.5, 4, 0, 44)
	delayInput.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	delayInput.BorderSizePixel = 0
	delayInput.Text = "0.01"
	delayInput.TextColor3 = Color3.fromRGB(255, 255, 255)
	delayInput.TextSize = 11
	delayInput.Font = Enum.Font.Gotham
	Instance.new("UICorner", delayInput).CornerRadius = UDim.new(0, 4)
	local joinBtn = Instance.new("TextButton", content)
	joinBtn.Size = UDim2.new(0.5, -4, 0, 26)
	joinBtn.Position = UDim2.new(0, 0, 0, 74)
	joinBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	joinBtn.Text = "Join"
	joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	joinBtn.TextSize = 11
	joinBtn.Font = Enum.Font.GothamBold
	joinBtn.AutoButtonColor = false
	Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 4)
	local clearBtn = Instance.new("TextButton", content)
	clearBtn.Size = UDim2.new(0.5, -4, 0, 26)
	clearBtn.Position = UDim2.new(0.5, 4, 0, 74)
	clearBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	clearBtn.Text = "Clear"
	clearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	clearBtn.TextSize = 11
	clearBtn.Font = Enum.Font.GothamBold
	clearBtn.AutoButtonColor = false
	Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 4)
	joinBtn.MouseEnter:Connect(function()
		TweenService:Create(joinBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	joinBtn.MouseLeave:Connect(function()
		TweenService:Create(joinBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	clearBtn.MouseEnter:Connect(function()
		TweenService:Create(clearBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	clearBtn.MouseLeave:Connect(function()
		TweenService:Create(clearBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
	end)
	local running = false
	clearBtn.MouseButton1Click:Connect(function()
		running = false
		jobIdInput.Text = ""
		joinBtn.Text = "Join"
	end)
	joinBtn.MouseButton1Click:Connect(function()
		if running then
			running = false
			joinBtn.Text = "Join"
			return
		end
		local jobId = jobIdInput.Text:gsub("%s+", "")
		if jobId == "" then return end
		local attempts = tonumber(attemptsInput.Text) or 2000
		local delayTime = math.clamp(tonumber(delayInput.Text) or 0.01, 0.01, 5)
		running = true
		joinBtn.Text = "Stop"
		task.spawn(function()
			for i = 1, attempts do
				if not running then break end
				pcall(function()
					game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, jobId, player)
				end)
				if i < attempts and running then task.wait(delayTime) end
			end
			running = false
			joinBtn.Text = "Join"
		end)
	end)
end
State.createJobIdJoinerGui = createJobIdJoinerGui
if config.jobIdJoinerEnabled then
	task.spawn(function()
		task.wait(0.5)
		if not UI.jobIdJoinerGui then
			pcall(createJobIdJoinerGui)
			if UI.jobIdJoinerGui then UI.jobIdJoinerGui.Enabled = true end
		end
		task.wait(1)
		if not UI.jobIdJoinerGui then
			pcall(createJobIdJoinerGui)
			if UI.jobIdJoinerGui then UI.jobIdJoinerGui.Enabled = true end
		end
		task.wait(2)
		if not UI.jobIdJoinerGui then
			pcall(createJobIdJoinerGui)
			if UI.jobIdJoinerGui then UI.jobIdJoinerGui.Enabled = true end
		end
	end)
end
local function createSpeedPanelGui()
	if UI.speedPanelGui then pcall(function() UI.speedPanelGui:Destroy() end) end
	local pg = pgui
	if not pg then return end
	local gui = Instance.new("ScreenGui")
	gui.Name = "NordicSpeedPanel"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Enabled = true
	gui.Parent = pg
	UI.speedPanelGui = gui
	local container = Instance.new("Frame", gui)
	container.Name = "SpeedContainer"
	container.Size = UDim2.new(0, 160, 0, 88)
	container.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	container.BackgroundTransparency = 0.15
	container.BorderSizePixel = 0
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)
	local containerStroke = Instance.new("UIStroke", container)
	containerStroke.Color = Color3.fromRGB(90, 145, 230)
	containerStroke.Transparency = 0.7
	containerStroke.Thickness = 1

	UISystem.positionRight(container, 15, 580, "speedPanelPosX", "speedPanelPosY")
	DragSystem.makeDraggable(container, container, "speedPanelPosX", "speedPanelPosY")

	local titleBar = Instance.new("Frame", container)
	titleBar.Size = UDim2.new(1, 0, 0, 26)
	titleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleBar.BackgroundTransparency = 0.15
	titleBar.BorderSizePixel = 0
	Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 6)
	local titleLine = Instance.new("Frame", titleBar)
	titleLine.Size = UDim2.new(1, 0, 0, 1)
	titleLine.Position = UDim2.new(0, 0, 1, -1)
	titleLine.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleLine.BorderSizePixel = 0
	local titleLbl = Instance.new("TextLabel", titleBar)
	titleLbl.Size = UDim2.new(1, -10, 1, 0)
	titleLbl.Position = UDim2.new(0, 10, 0, 0)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "Speed Panel"
	titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLbl.Font = Enum.Font.GothamBold
	titleLbl.TextSize = 12
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	local content = Instance.new("Frame", container)
	content.Size = UDim2.new(1, -12, 0, 24)
	content.Position = UDim2.new(0, 6, 0, 30)
	content.BackgroundTransparency = 1
	local enableLbl = Instance.new("TextLabel", content)
	enableLbl.Size = UDim2.new(0.6, 0, 1, 0)
	enableLbl.Position = UDim2.new(0, 0, 0, 0)
	enableLbl.BackgroundTransparency = 1
	enableLbl.Text = "Speed Boost"
	enableLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
	enableLbl.TextSize = 13
	enableLbl.Font = Enum.Font.Gotham
	enableLbl.TextXAlignment = Enum.TextXAlignment.Left
	local toggleBg = Instance.new("TextButton", content)
	toggleBg.Size = UDim2.new(0, 44, 0, 22)
	toggleBg.Position = UDim2.new(1, -44, 0.5, -11)
	toggleBg.BackgroundColor3 = config.stealSpeedBoost and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 0, 0)
	toggleBg.Text = ""
	toggleBg.AutoButtonColor = false
	Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(1, 0)
	local toggleCircle = Instance.new("Frame", toggleBg)
	toggleCircle.Size = UDim2.new(0, 18, 0, 18)
	toggleCircle.Position = config.stealSpeedBoost and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
	toggleCircle.BackgroundColor3 = config.stealSpeedBoost and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(160, 160, 160)
	Instance.new("UICorner", toggleCircle).CornerRadius = UDim.new(1, 0)
	
	local speedRow = Instance.new("Frame", container)
	speedRow.Size = UDim2.new(1, -12, 0, 24)
	speedRow.Position = UDim2.new(0, 6, 0, 58)
	speedRow.BackgroundTransparency = 1
	local speedLbl = Instance.new("TextLabel", speedRow)
	speedLbl.Size = UDim2.new(0.6, 0, 1, 0)
	speedLbl.Position = UDim2.new(0, 0, 0, 0)
	speedLbl.BackgroundTransparency = 1
	speedLbl.Text = "Speed (20-28)"
	speedLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
	speedLbl.TextSize = 11
	speedLbl.Font = Enum.Font.Gotham
	speedLbl.TextXAlignment = Enum.TextXAlignment.Left
	local speedInput = Instance.new("TextBox", speedRow)
	speedInput.Size = UDim2.new(0, 44, 0, 20)
	speedInput.Position = UDim2.new(1, -44, 0.5, -10)
	speedInput.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	speedInput.Text = tostring(config.stealSpeedValue or 26)
	speedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
	speedInput.Font = Enum.Font.GothamBold
	speedInput.TextSize = 11
	speedInput.ClearTextOnFocus = false
	Instance.new("UICorner", speedInput).CornerRadius = UDim.new(0, 4)
	local inputStroke = Instance.new("UIStroke", speedInput)
	inputStroke.Color = Color3.fromRGB(45, 45, 65)
	inputStroke.Thickness = 1
	speedInput.FocusLost:Connect(function()
		local val = tonumber(speedInput.Text)
		if val then
			val = math.clamp(math.floor(val), 20, 28)
			speedInput.Text = tostring(val)
			config.stealSpeedValue = val
			saveConfig()
		else
			speedInput.Text = tostring(config.stealSpeedValue or 26)
		end
	end)
	
	local enabled = config.stealSpeedBoost or false
	
	local function updateSpeedBoostState(newState)
		enabled = newState
		config.stealSpeedBoost = enabled
		saveConfig()
		if enabled then
			TweenService:Create(toggleBg, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
			TweenService:Create(toggleCircle, TweenInfo.new(0.15), {Position = UDim2.new(1, -20, 0.5, -9), BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
		else
			TweenService:Create(toggleBg, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 18, 26)}):Play()
			TweenService:Create(toggleCircle, TweenInfo.new(0.15), {Position = UDim2.new(0, 2, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
		end
		if enabled then
			if UI.speedConnection then UI.speedConnection:Disconnect() end
			UI.speedConnection = RunService.RenderStepped:Connect(function()
				if State.grappleEnabled then return end
				local char = player.Character
				if char and config.stealSpeedBoost then
					local hum = char:FindFirstChildOfClass("Humanoid")
					local hrp = char:FindFirstChild("HumanoidRootPart")
					if hum and hrp then
						local isStealing = player:GetAttribute("Stealing") == true
						if isStealing then
							local customSpeed = config.stealSpeedValue or 26
							local moveDirection = hum.MoveDirection
							if moveDirection.Magnitude > 0 then
								hrp.AssemblyLinearVelocity = Vector3.new(moveDirection.X * customSpeed, hrp.AssemblyLinearVelocity.Y, moveDirection.Z * customSpeed)
							end
						end
					end
				end
			end)
		else
			if UI.speedConnection then UI.speedConnection:Disconnect() UI.speedConnection = nil end
			pcall(function()
				local char = player.Character
				if char then
					local hrp = char:FindFirstChild("HumanoidRootPart")
					if hrp then
						hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
					end
				end
			end)
		end
	end
	
	toggleBg.MouseButton1Click:Connect(function()
		updateSpeedBoostState(not enabled)
	end)
	
	UI.speedPanelToggle = function()
		updateSpeedBoostState(not config.stealSpeedBoost)
	end
	
	if enabled then
		UI.speedConnection = RunService.RenderStepped:Connect(function()
			if State.grappleEnabled then return end
			local char = player.Character
			if char and config.stealSpeedBoost then
				local hum = char:FindFirstChildOfClass("Humanoid")
				local hrp = char:FindFirstChild("HumanoidRootPart")
				if hum and hrp then
					local isStealing = player:GetAttribute("Stealing") == true
					if isStealing then
						local customSpeed = config.stealSpeedValue or 26
						local moveDirection = hum.MoveDirection
						if moveDirection.Magnitude > 0 then
							hrp.AssemblyLinearVelocity = Vector3.new(moveDirection.X * customSpeed, hrp.AssemblyLinearVelocity.Y, moveDirection.Z * customSpeed)
						end
					end
				end
			end
		end)
	end
end
State.createSpeedPanelGui = createSpeedPanelGui
if config.speedPanelEnabled then
	pcall(createSpeedPanelGui)
	if UI.speedPanelGui then UI.speedPanelGui.Enabled = true end
end


local function createKeybindsListGui()
	if UI.keybindsListGui then pcall(function() UI.keybindsListGui:Destroy() end) end
	local pg = pgui
	if not pg then return end
	
	local allKeybinds = {
		{name = "Toggle UI", key = "toggleUiKey"},
		{name = "TP Highest", key = "tpHighestKey"},
		{name = "Insta Clone", key = "quantumClonerKey"},
		{name = "TP To Pet", key = "tpToPetKey"},
		{name = "Grapple", key = "grappleKey"},
		{name = "Walk to Base", key = "walkToBaseKey"},
		{name = "Ragdoll Self", key = "ragdollSelfKey"},
		{name = "Kick Self", key = "kickKey"},
		{name = "Rejoin", key = "rejoinKey"},
		{name = "Hit Brainrot", key = "hitBrainrotKey"},
		{name = "Admin Panel", key = "adminPanelKey"},
		{name = "Speed Boost", key = "speedBoostKey"},
		{name = "Auto Destroy Turret", key = "autoDestroyTurretKey"},
		{name = "Click to AP", key = "clickToAPKey"},
		{name = "Toggle Proximity", key = "proximityKey"},

	}
	
	-- Filter to only enabled keybinds
	local keybindsList = {}
	for _, kb in ipairs(allKeybinds) do
		local enabledKey = kb.key .. "Enabled"
		if config[enabledKey] ~= false then
			table.insert(keybindsList, kb)
		end
	end
	
	local rowHeight = 28
	local panelWidth = 220
	local titleHeight = 34
	local contentHeight = #keybindsList * rowHeight + 10
	local panelHeight = math.min(titleHeight + contentHeight, 450)
	
	local gui = Instance.new("ScreenGui")
	gui.Name = "NordicKeybindsList"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Enabled = true
	gui.Parent = pg
	UI.keybindsListGui = gui
	
	local container = Instance.new("Frame", gui)
	container.Name = "KeybindsContainer"
	container.Size = UDim2.new(0, panelWidth, 0, panelHeight)
	container.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	container.BackgroundTransparency = 0.15
	container.BorderSizePixel = 0
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 8)
	local containerStroke = Instance.new("UIStroke", container)
	containerStroke.Color = Color3.fromRGB(90, 145, 230)
	containerStroke.Transparency = 0.7
	containerStroke.Thickness = 1
	
	UISystem.positionLeft(container, 15, 150, "keybindsListPosX", "keybindsListPosY")
	DragSystem.makeDraggable(container, container, "keybindsListPosX", "keybindsListPosY")
	
	local titleBar = Instance.new("Frame", container)
	titleBar.Size = UDim2.new(1, 0, 0, titleHeight)
	titleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleBar.BackgroundTransparency = 0.15
	titleBar.BorderSizePixel = 0
	Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 8)
	
	local titleCornerFix = Instance.new("Frame", titleBar)
	titleCornerFix.Size = UDim2.new(1, 0, 0, 8)
	titleCornerFix.Position = UDim2.new(0, 0, 1, -8)
	titleCornerFix.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleCornerFix.BackgroundTransparency = 0.15
	titleCornerFix.BorderSizePixel = 0
	
	local titleLine = Instance.new("Frame", titleBar)
	titleLine.Size = UDim2.new(1, 0, 0, 1)
	titleLine.Position = UDim2.new(0, 0, 1, -1)
	titleLine.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	titleLine.BorderSizePixel = 0
	
	local titleLbl = Instance.new("TextLabel", titleBar)
	titleLbl.Size = UDim2.new(1, -10, 1, 0)
	titleLbl.Position = UDim2.new(0, 12, 0, 0)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "Keybinds"
	titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLbl.Font = Enum.Font.GothamBold
	titleLbl.TextSize = 14
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	
	local content = Instance.new("ScrollingFrame", container)
	content.Size = UDim2.new(1, -10, 1, -titleHeight - 6)
	content.Position = UDim2.new(0, 5, 0, titleHeight + 3)
	content.BackgroundTransparency = 1
	content.BorderSizePixel = 0
	content.ScrollBarThickness = 4
	content.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
	content.CanvasSize = UDim2.new(0, 0, 0, contentHeight)
	content.ScrollingDirection = Enum.ScrollingDirection.Y
	
	local layout = Instance.new("UIListLayout", content)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 3)
	
	for i, kb in ipairs(keybindsList) do
		local row = Instance.new("Frame", content)
		row.Size = UDim2.new(1, -6, 0, rowHeight - 3)
		row.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		row.BackgroundTransparency = 0.2
		row.LayoutOrder = i
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
		
		local nameLbl = Instance.new("TextLabel", row)
		nameLbl.Size = UDim2.new(0.6, 0, 1, 0)
		nameLbl.Position = UDim2.new(0, 10, 0, 0)
		nameLbl.BackgroundTransparency = 1
		nameLbl.Text = kb.name
		nameLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
		nameLbl.Font = Enum.Font.Gotham
		nameLbl.TextSize = 12
		nameLbl.TextXAlignment = Enum.TextXAlignment.Left
		
		local keyLbl = Instance.new("TextLabel", row)
		keyLbl.Size = UDim2.new(0, 50, 0, 20)
		keyLbl.Position = UDim2.new(1, -56, 0.5, -10)
		keyLbl.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		keyLbl.Text = config[kb.key] or "?"
		keyLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		keyLbl.Font = Enum.Font.GothamBold
		keyLbl.TextSize = 11
		Instance.new("UICorner", keyLbl).CornerRadius = UDim.new(0, 4)
		local keyStroke = Instance.new("UIStroke", keyLbl)
		keyStroke.Color = Color3.fromRGB(45, 45, 65)
		keyStroke.Thickness = 1
	end
end
State.createKeybindsListGui = createKeybindsListGui

if config.keybindsListEnabled then
	pcall(createKeybindsListGui)
	if UI.keybindsListGui then UI.keybindsListGui.Enabled = true end
end

task.spawn(function()
	if not player.Character then
		player.CharacterAdded:Wait()
	end
	task.wait(1.5)
	if config.antiRagdollEnabled then
		pcall(function() State.startAntiRagdoll() end)
	end
	if config.plotTransparencyEnabled then
		pcall(function() State.startPlotTransparency() end)
	end
	if config.hitBrainrotEnabled then
		pcall(function() State.startHitBrainrot() end)
	end
	if config.beamToBaseEnabled then
		pcall(function() State.startBeamToBase() end)
	end
	if config.serverFullClearEnabled then
		pcall(function() State.startServerFullClear() end)
	end
	if config.antiBeeDiscoEnabled then
		pcall(function() State.startAntiBeeDisc() end)
	end
	if config.antiLagEnabled then
		pcall(function() State.startAntiLag() end)
	end
	if config.optimizerEnabled then
		pcall(function() State.startOptimizer() end)
	end
	if config.floorStealEnabled then
		pcall(function() State.startFloorSteal() end)
	end
	if config.autoUnlockEnabled then
		pcall(function() State.startAutoUnlock() end)
	end
	if config.brainrotESPEnabled then
		pcall(function() State.startBrainrotESP() end)
	end
	if config.turretDestroyerEnabled or config.autoDestroySentry then
		pcall(function() State.startTurretDestroyer() end)
	end
	if config.playerESPEnabled then
		pcall(function() _G.S2.enableAll() end)
	end
	if config.timerESPEnabled then
		pcall(function() _G.S2.enableTimers() end)
	end
	if config.laserCapeAimbotEnabled then
		pcall(function() _G.S4.startLaserCape() end)
	end
	if config.webSlingAimbotEnabled then
		pcall(function() _G.S4.startWebSling() end)
	end
	if config.silentKillEnabled then
		pcall(function() _G.S4.startSilentKill() end)
	end
	if config.autoAPBaseOwner then
		pcall(function() State.startAutoAPBaseOwner() end)
	end
	if config.clickToAPEnabled then
		pcall(function() State.startClickToAP() end)
	end
	pcall(function()
		if UI.toggles then
			if UI.toggles.floorStealToggle then setToggle(UI.toggles.floorStealToggle, config.floorStealEnabled) end
			if UI.toggles.autoUnlockToggle then setToggle(UI.toggles.autoUnlockToggle, config.autoUnlockEnabled) end
			if UI.toggles.brainrotESPToggle then setToggle(UI.toggles.brainrotESPToggle, config.brainrotESPEnabled) end
			if UI.toggles.lineToHighestToggle then setToggle(UI.toggles.lineToHighestToggle, config.lineToHighestEnabled) end
			if UI.toggles.lineToStealingToggle then setToggle(UI.toggles.lineToStealingToggle, config.lineToStealingEnabled) end
			if UI.toggles.timerESPToggle then setToggle(UI.toggles.timerESPToggle, config.timerESPEnabled) end
			if UI.toggles.playerESPToggle then setToggle(UI.toggles.playerESPToggle, config.playerESPEnabled) end
			if UI.toggles.infJumpToggle then setToggle(UI.toggles.infJumpToggle, config.infiniteJumpEnabled) end
			if UI.toggles.antiRagdollToggle then setToggle(UI.toggles.antiRagdollToggle, config.antiRagdollEnabled) end
			if UI.toggles.plotTransToggle then setToggle(UI.toggles.plotTransToggle, config.plotTransparencyEnabled) end
			if UI.toggles.beamToggle then setToggle(UI.toggles.beamToggle, config.beamToBaseEnabled) end
			if UI.toggles.serverFullClearToggle then setToggle(UI.toggles.serverFullClearToggle, config.serverFullClearEnabled) end
			if UI.toggles.hitBrainrotToggle then setToggle(UI.toggles.hitBrainrotToggle, config.hitBrainrotEnabled) end
			if UI.toggles.autoDestroySentryToggle then setToggle(UI.toggles.autoDestroySentryToggle, config.autoDestroySentry) end
			if UI.toggles.laserCapeAimbotToggle then setToggle(UI.toggles.laserCapeAimbotToggle, config.laserCapeAimbotEnabled) end
			if UI.toggles.webSlingAimbotToggle then setToggle(UI.toggles.webSlingAimbotToggle, config.webSlingAimbotEnabled) end
			if UI.toggles.silentKillToggle then setToggle(UI.toggles.silentKillToggle, config.silentKillEnabled) end
			if UI.toggles.grappleToggle then setToggle(UI.toggles.grappleToggle, config.grappleEnabled) end
			if UI.toggles.adminPanelToggle then setToggle(UI.toggles.adminPanelToggle, config.adminPanelEnabled) end
			if UI.toggles.autoAPBaseOwnerToggle then setToggle(UI.toggles.autoAPBaseOwnerToggle, config.autoAPBaseOwner) end
			if UI.toggles.miniGuiToggle then setToggle(UI.toggles.miniGuiToggle, config.miniGuiEnabled) end
		end
		State.grappleEnabled = config.grappleEnabled or false
		if State.grappleEnabled and State.startGrapple then
			pcall(State.startGrapple)
		end
	end)
end)
local stealDetectorFn = initStealDetector or State.initStealDetector
if stealDetectorFn then
	task.spawn(stealDetectorFn)
end
if config.autoCloseGui then
	UI.main.Visible = false
	State.minimized = true
else
	UI.main.Visible = true
	State.minimized = false
end
if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
UI.gui.Enabled = true
task.spawn(function()
	local attempts = 0
	while not UI.topBarOpenBtn and attempts < 50 do
		task.wait(0.1)
		attempts = attempts + 1
	end
	if UI.topBarOpenBtn then
		UI.topBarOpenBtn.Visible = State.minimized
	end
end)
if config.timerESPEnabled then
	task.spawn(function()
		task.wait(3)
		pcall(function() _G.S2.enableTimers() end)
	end)
end
if config.playerESPEnabled then
	task.spawn(function()
		task.wait(3)
		pcall(function() _G.S2.enableAll() end)
	end)
end
if config.nameESPEnabled then
	task.spawn(function()
		task.wait(3)
		pcall(function() _G.NameESP.enableAll() end)
	end)
end
do
	local originalBatSize = nil
	local nextSentryIsMine = false
	local myTurret = nil
	local activeSentryThreads = {}
	local function safeGetCharacter()
		local char = player.Character
		if not char then return nil, nil end
		local hum = char:FindFirstChildOfClass("Humanoid")
		return char, hum
	end
	local function equipBat()
		local char, hum = safeGetCharacter()
		if not char or not hum then return nil, nil end
		local bat = player.Backpack:FindFirstChild("Bat") or char:FindFirstChild("Bat")
		if not bat then return nil, nil end
		hum:EquipTool(bat)
		local handle = bat:FindFirstChild("Handle")
		if handle and not originalBatSize then
			originalBatSize = handle.Size
		end
		return bat, handle
	end
	local function restoreBat(bat, handle)
		pcall(function()
			if handle and originalBatSize then
				handle.Size = originalBatSize
				handle.CanCollide = true
				handle.Transparency = 0
			end
			local char, hum = safeGetCharacter()
			if bat and char and bat.Parent == char and hum then
				hum:UnequipTools()
			end
		end)
	end
	local function forceHitTurret(bat, handle, turret)
		if not (bat and handle and turret and turret.Parent) then return end
		handle.Size = Vector3.new(99991002, 190, 999922)
		handle.CanCollide = false
		handle.Transparency = 1
		while turret and turret.Parent do
			local char, hum = safeGetCharacter()
			if not char or not hum then break end
			if bat.Parent ~= char then
				pcall(function() hum:EquipTool(bat) end)
			end
			pcall(function() bat:Activate() end)
			task.wait(0.05)
		end
		restoreBat(bat, handle)
	end
	local function getTurretTimer(turret)
		for _, desc in ipairs(turret:GetDescendants()) do
			if desc:IsA("TextLabel") or desc:IsA("TextBox") then
				local num = desc.Text:match("(%d+)s!")
				if num then return tonumber(num) end
			end
		end
		return nil
	end
	local function watchTool(tool)
		if tool.Name == "All Seeing Sentry" then
			tool.Activated:Once(function()
				nextSentryIsMine = true
				task.delay(5, function() nextSentryIsMine = false end)
			end)
		end
	end
	local function markMyTurret(sentry)
		if myTurret then return end
		myTurret = sentry
		local highlight = Instance.new("Highlight")
		highlight.FillColor = Color3.fromRGB(70, 125, 210)
		highlight.FillTransparency = 0.7
		highlight.OutlineColor = Color3.fromRGB(111, 167, 254)
		highlight.OutlineTransparency = 0
		highlight.Parent = sentry
		local tag = Instance.new("BoolValue")
		tag.Name = "YourTurret"
		tag.Parent = sentry
		sentry.AncestryChanged:Connect(function(_, parent)
			if not parent then
				myTurret = nil
			end
		end)
	end
	local function processSentry(obj)
		if not obj.Name:match("^Sentry_%d+$") then return end
		if obj:FindFirstChild("YourTurret") then return end
		if activeSentryThreads[obj] then return end
		if nextSentryIsMine then
			markMyTurret(obj)
			nextSentryIsMine = false
			return
		end
		activeSentryThreads[obj] = true
		task.spawn(function()
			local bat, handle = nil, nil
			while obj and obj.Parent and obj ~= myTurret do
				local timer = getTurretTimer(obj)
				if timer then
					if not bat or not handle or not bat.Parent then
						bat, handle = equipBat()
					end
					if bat and handle then
						forceHitTurret(bat, handle, obj)
						break
					end
				end
				task.wait(0.1)
			end
			activeSentryThreads[obj] = nil
		end)
	end
	player.Backpack.ChildAdded:Connect(watchTool)
	for _, tool in ipairs(player.Backpack:GetChildren()) do
		watchTool(tool)
	end
	local function setupCharacterWatcher(char)
		if not char then return end
		for _, tool in ipairs(char:GetChildren()) do
			watchTool(tool)
		end
		char.ChildAdded:Connect(watchTool)
	end
	if player.Character then
		setupCharacterWatcher(player.Character)
	end
	player.CharacterAdded:Connect(setupCharacterWatcher)
	workspace.ChildAdded:Connect(processSentry)
	for _, obj in ipairs(workspace:GetChildren()) do
		task.defer(processSentry, obj)
	end
end

local function createTopBar()
	-- Check if already exists and has parent
	if UI.topBarGui then
		if not UI.topBarGui.Parent then
			pcall(function() UI.topBarGui:Destroy() end)
			UI.topBarGui = nil
		else
			UI.topBarGui.Enabled = true
			return
		end
	end
	local pg = pgui
	if not pg then return end
	
	-- Wait for character to be ready for auto-execute scenarios
	if not player.Character then
		player.CharacterAdded:Wait()
		task.wait(0.5)
	end
	
	local gui = Instance.new("ScreenGui")
	gui.Name = GUI_NAMES.status .. "TopBar"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.IgnoreGuiInset = false
	gui.DisplayOrder = 9999
	gui.Parent = pg
	gui.Enabled = true
	UI.topBarGui = gui
	
	-- Wider, sleeker dimensions - positioned above toolbar
	local topBarWidth = isMobile and math.min(screenSize.X - 40, 500) or 580
	local topBarHeight = isMobile and 48 or 52
	
	local container = Instance.new("Frame", gui)
	container.Name = "TopBarContainer"
	container.Size = UDim2.new(0, topBarWidth, 0, topBarHeight)
	-- Position above toolbar (bottom of screen, offset up)
	container.Position = UDim2.new(0.5, -topBarWidth/2, 1, isMobile and -145 or -130)
	container.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	container.BackgroundTransparency = 0.15
	container.BorderSizePixel = 0
	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 8)
	local containerStroke = Instance.new("UIStroke", container)
	containerStroke.Color = Color3.fromRGB(45, 45, 65)
	containerStroke.Thickness = 1
	containerStroke.Transparency = 0.3
	UI.topBarContainer = container
	
	-- Left section: Title and Discord
	local titleLbl = Instance.new("TextLabel", container)
	titleLbl.Size = UDim2.new(0, 180, 0, 14)
	titleLbl.Position = UDim2.new(0, 14, 0, 8)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "Nordic Hub | Steal A Brainrot"
	titleLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
	titleLbl.Font = Enum.Font.GothamBold
	titleLbl.TextSize = isMobile and 11 or 12
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	
	local discordLbl = Instance.new("TextLabel", container)
	discordLbl.Size = UDim2.new(0, 140, 0, 12)
	discordLbl.Position = UDim2.new(0, 14, 0, 24)
	discordLbl.BackgroundTransparency = 1
	discordLbl.Text = "discord.gg/nordichub"
	discordLbl.TextColor3 = Color3.fromRGB(60, 60, 60)
	discordLbl.Font = Enum.Font.Gotham
	discordLbl.TextSize = isMobile and 9 or 10
	discordLbl.TextXAlignment = Enum.TextXAlignment.Left
	
	-- Stats section in the middle
	local statsFrame = Instance.new("Frame", container)
	statsFrame.Size = UDim2.new(0, 200, 0, 32)
	statsFrame.Position = UDim2.new(0.5, -100, 0.5, -16)
	statsFrame.BackgroundTransparency = 1
	
	-- FPS Box
	local fpsBox = Instance.new("Frame", statsFrame)
	fpsBox.Size = UDim2.new(0, 60, 1, 0)
	fpsBox.Position = UDim2.new(0, 0, 0, 0)
	fpsBox.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	fpsBox.BorderSizePixel = 0
	Instance.new("UICorner", fpsBox).CornerRadius = UDim.new(0, 6)
	
	local fpsLabel = Instance.new("TextLabel", fpsBox)
	fpsLabel.Size = UDim2.new(1, 0, 0, 10)
	fpsLabel.Position = UDim2.new(0, 0, 0, 4)
	fpsLabel.BackgroundTransparency = 1
	fpsLabel.Text = "FPS"
	fpsLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	fpsLabel.Font = Enum.Font.Gotham
	fpsLabel.TextSize = 8
	
	local fpsValue = Instance.new("TextLabel", fpsBox)
	fpsValue.Name = "FPSValue"
	fpsValue.Size = UDim2.new(1, 0, 0, 14)
	fpsValue.Position = UDim2.new(0, 0, 0, 14)
	fpsValue.BackgroundTransparency = 1
	fpsValue.Text = "--"
	fpsValue.TextColor3 = Color3.fromRGB(255, 255, 255)
	fpsValue.Font = Enum.Font.GothamBold
	fpsValue.TextSize = 13
	
	-- PING Box
	local pingBox = Instance.new("Frame", statsFrame)
	pingBox.Size = UDim2.new(0, 60, 1, 0)
	pingBox.Position = UDim2.new(0, 68, 0, 0)
	pingBox.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	pingBox.BorderSizePixel = 0
	Instance.new("UICorner", pingBox).CornerRadius = UDim.new(0, 6)
	
	local pingLabel = Instance.new("TextLabel", pingBox)
	pingLabel.Size = UDim2.new(1, 0, 0, 10)
	pingLabel.Position = UDim2.new(0, 0, 0, 4)
	pingLabel.BackgroundTransparency = 1
	pingLabel.Text = "PING"
	pingLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	pingLabel.Font = Enum.Font.Gotham
	pingLabel.TextSize = 8
	
	local pingValue = Instance.new("TextLabel", pingBox)
	pingValue.Name = "PingValue"
	pingValue.Size = UDim2.new(1, 0, 0, 14)
	pingValue.Position = UDim2.new(0, 0, 0, 14)
	pingValue.BackgroundTransparency = 1
	pingValue.Text = "--"
	pingValue.TextColor3 = Color3.fromRGB(255, 255, 255)
	pingValue.Font = Enum.Font.GothamBold
	pingValue.TextSize = 13
	
	-- Invisibility indicator (compact)
	local invisIndicator = Instance.new("Frame", statsFrame)
	invisIndicator.Name = "InvisIndicator"
	invisIndicator.Size = UDim2.new(0, 60, 1, 0)
	invisIndicator.Position = UDim2.new(0, 136, 0, 0)
	invisIndicator.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	Instance.new("UICorner", invisIndicator).CornerRadius = UDim.new(0, 6)
	local invisStroke = Instance.new("UIStroke", invisIndicator)
	invisStroke.Color = Color3.fromRGB(45, 45, 65)
	invisStroke.Thickness = 1
	invisStroke.Transparency = 0.5
	
	local invisDot = Instance.new("Frame", invisIndicator)
	invisDot.Name = "Dot"
	invisDot.Size = UDim2.new(0, 6, 0, 6)
	invisDot.Position = UDim2.new(0.5, -3, 0, 6)
	invisDot.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	Instance.new("UICorner", invisDot).CornerRadius = UDim.new(1, 0)
	
	local invisLbl = Instance.new("TextLabel", invisIndicator)
	invisLbl.Name = "Label"
	invisLbl.Size = UDim2.new(1, 0, 0, 12)
	invisLbl.Position = UDim2.new(0, 0, 0, 16)
	invisLbl.BackgroundTransparency = 1
	invisLbl.Text = "INVIS"
	invisLbl.TextColor3 = Color3.fromRGB(0, 0, 0)
	invisLbl.Font = Enum.Font.GothamBold
	invisLbl.TextSize = 8
	
	UI.topBarInvisIndicator = invisIndicator
	UI.topBarInvisDot = invisDot
	UI.topBarInvisLbl = invisLbl
	UI.topBarInvisStroke = invisStroke
	
	-- Right section: Target name
	local targetBox = Instance.new("Frame", container)
	targetBox.Size = UDim2.new(0, 150, 0, 32)
	targetBox.Position = UDim2.new(1, -164, 0.5, -16)
	targetBox.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	targetBox.BorderSizePixel = 0
	Instance.new("UICorner", targetBox).CornerRadius = UDim.new(0, 6)
	
	local targetLabel = Instance.new("TextLabel", targetBox)
	targetLabel.Size = UDim2.new(1, -12, 0, 10)
	targetLabel.Position = UDim2.new(0, 6, 0, 4)
	targetLabel.BackgroundTransparency = 1
	targetLabel.Text = "TARGET"
	targetLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	targetLabel.Font = Enum.Font.Gotham
	targetLabel.TextSize = 8
	targetLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	local stealValue = Instance.new("TextLabel", targetBox)
	stealValue.Name = "StealValue"
	stealValue.Size = UDim2.new(1, -12, 0, 14)
	stealValue.Position = UDim2.new(0, 6, 0, 14)
	stealValue.BackgroundTransparency = 1
	stealValue.Text = "Disabled"
	stealValue.TextColor3 = Color3.fromRGB(60, 60, 60)
	stealValue.Font = Enum.Font.GothamBold
	stealValue.TextSize = 11
	stealValue.TextXAlignment = Enum.TextXAlignment.Left
	stealValue.TextTruncate = Enum.TextTruncate.AtEnd
	
	UI.topBarFPS = fpsValue
	UI.topBarPing = pingValue
	UI.topBarSteal = stealValue
	
	-- Open UI button (hidden when UI is open)
	local openBtn = Instance.new("TextButton", container)
	openBtn.Name = "OpenUIBtn"
	openBtn.Size = UDim2.new(0, 50, 0, 20)
	openBtn.Position = UDim2.new(0, 200, 0.5, -10)
	openBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
	openBtn.Text = "OPEN"
	openBtn.TextColor3 = Color3.fromRGB(160, 160, 160)
	openBtn.Font = Enum.Font.GothamBold
	openBtn.TextSize = 9
	openBtn.AutoButtonColor = false
	openBtn.Visible = State.minimized or false
	Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 4)
	
	openBtn.MouseEnter:Connect(function()
		TweenService:Create(openBtn, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(18, 18, 26),
			TextColor3 = Color3.fromRGB(255, 255, 255)
		}):Play()
	end)
	openBtn.MouseLeave:Connect(function()
		TweenService:Create(openBtn, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(18, 18, 26),
			TextColor3 = Color3.fromRGB(160, 160, 160)
		}):Play()
	end)
	openBtn.MouseButton1Click:Connect(function()
		if State.showMainUI then State.showMainUI() end
	end)
	openBtn.TouchTap:Connect(function()
		if State.showMainUI then State.showMainUI() end
	end)
	UI.topBarOpenBtn = openBtn
	
	local frameCount = 0
	local lastFPSUpdate = tick()
	if State.topBarConnection then
		pcall(function() State.topBarConnection:Disconnect() end)
		State.topBarConnection = nil
	end
	State.topBarConnection = RunService.Heartbeat:Connect(function()
		if not UI.topBarGui or not UI.topBarGui.Parent then
			return
		end
		frameCount = frameCount + 1
		local now = tick()
		if now - lastFPSUpdate >= 0.5 then
			local fps = math.floor(frameCount / (now - lastFPSUpdate))
			frameCount = 0
			lastFPSUpdate = now
			if UI.topBarFPS and UI.topBarFPS.Parent then
				UI.topBarFPS.Text = tostring(fps)
				UI.topBarFPS.TextColor3 = Color3.fromRGB(255, 255, 255)
			end
			pcall(function()
				local stats = game:GetService("Stats")
				local ping = math.floor(stats.Network.ServerStatsItem["Data Ping"]:GetValue())
				if UI.topBarPing and UI.topBarPing.Parent then
					UI.topBarPing.Text = ping .. "ms"
					UI.topBarPing.TextColor3 = Color3.fromRGB(255, 255, 255)
				end
			end)
			pcall(function()
				if not UI.topBarSteal or not UI.topBarSteal.Parent then return end
				local anyStealEnabled = config.autoStealEnabled or config.autoStealNearest or config.autoStealPriority or config.autoStealTarget or config.stealTargetPriority
				if anyStealEnabled then
					local S = _G.S1
					local targetAnimal = nil
					if S then
						if (config.autoStealTarget or config.stealTargetPriority) and State.selectedStealIndex then
							local targets
							if config.stealTargetPriority and S.getPriorityStealTargets then
								targets = S.getPriorityStealTargets()
							elseif S.getTopStealTargets then
								targets = S.getTopStealTargets()
							end
							if targets and #targets > 0 then
								local targetIndex = math.min(State.selectedStealIndex or 1, #targets)
								if targetIndex > 0 and targets[targetIndex] then
									targetAnimal = targets[targetIndex].animalData
								end
							end
						elseif config.autoStealPriority then
							if S.getPriorityAnimal then targetAnimal = S.getPriorityAnimal() end
						elseif config.autoStealNearest then
							if S.getNearestAnimal then targetAnimal = S.getNearestAnimal() end
						elseif config.autoStealEnabled and S.allAnimalsCache then
							for _, animal in ipairs(S.allAnimalsCache) do
								local ownerInServer = animal.owner and Players:FindFirstChild(animal.owner)
								local isFusing = S.isAnimalFusing and S.isAnimalFusing(animal) or false
								if animal.owner ~= player.Name and not isFusing and ownerInServer then
									targetAnimal = animal
									break
								end
							end
						end
					end
					if targetAnimal and targetAnimal.name then
						UI.topBarSteal.Text = targetAnimal.name
						UI.topBarSteal.TextColor3 = Color3.fromRGB(255, 255, 255)
					else
						UI.topBarSteal.Text = "Searching..."
						UI.topBarSteal.TextColor3 = Color3.fromRGB(130, 130, 130)
					end
				else
					UI.topBarSteal.Text = "Disabled"
					UI.topBarSteal.TextColor3 = Color3.fromRGB(60, 60, 60)
				end
			end)
			-- Update status indicators
			pcall(function()
				-- Invisibility indicator - checks main invis AND V1 invis on steal
				if UI.topBarInvisDot and UI.topBarInvisLbl then
					local isInvis = (State.InvisSystem and State.InvisSystem.enabled) or 
						(State.InvisOnStealV1 and State.InvisOnStealV1.semiInvisEnabled)
					if isInvis then
						UI.topBarInvisDot.BackgroundColor3 = Color3.fromRGB(111, 167, 254)
						UI.topBarInvisLbl.TextColor3 = Color3.fromRGB(111, 167, 254)
						if UI.topBarInvisIndicator then
							UI.topBarInvisIndicator.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
						end
						if UI.topBarInvisStroke then
							UI.topBarInvisStroke.Color = Color3.fromRGB(55, 110, 195)
						end
					else
						UI.topBarInvisDot.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
						UI.topBarInvisLbl.TextColor3 = Color3.fromRGB(0, 0, 0)
						if UI.topBarInvisIndicator then
							UI.topBarInvisIndicator.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
						end
						if UI.topBarInvisStroke then
							UI.topBarInvisStroke.Color = Color3.fromRGB(45, 45, 65)
						end
					end
				end
			end)
		end
	end)
end
State.createTopBar = createTopBar
task.spawn(function()
	-- Wait for player to be fully loaded
	if not player.Character then
		player.CharacterAdded:Wait()
	end
	task.wait(0.5)
	if not UI.topBarGui or not UI.topBarGui.Parent then
		pcall(createTopBar)
	end
	task.wait(1)
	if not UI.topBarGui or not UI.topBarGui.Parent then
		pcall(createTopBar)
	end
	task.wait(2)
	if not UI.topBarGui or not UI.topBarGui.Parent then
		pcall(createTopBar)
	end
	task.wait(3)
	if not UI.topBarGui or not UI.topBarGui.Parent then
		pcall(createTopBar)
	end
	-- Force enable after all attempts
	if UI.topBarGui then
		UI.topBarGui.Enabled = true
	end
end)

-- Continuous top bar monitoring - recreate if it disappears
task.spawn(function()
	task.wait(5)
	while true do
		task.wait(2)
		pcall(function()
			if not UI.topBarGui or not UI.topBarGui.Parent then
				pcall(createTopBar)
			elseif UI.topBarGui and not UI.topBarGui.Enabled then
				UI.topBarGui.Enabled = true
			end
		end)
	end
end)

-- Recreate top bar when character respawns
player.CharacterAdded:Connect(function()
	task.wait(0.5)
	-- Reset TP busy state on respawn to prevent stuck state
	State.tpHighestBusy = false
	State.tpToPetBusy = false
	pcall(function()
		if not UI.topBarGui or not UI.topBarGui.Parent then
			pcall(createTopBar)
		end
	end)
	task.wait(1)
	pcall(function()
		if not UI.topBarGui or not UI.topBarGui.Parent then
			pcall(createTopBar)
		elseif UI.topBarGui then
			UI.topBarGui.Enabled = true
		end
	end)
end)

local function initAllGuis()
	task.wait(1)

	if UI.gui then
		UI.gui.Enabled = true
		if UI.main then UI.main.Visible = not State.minimized end
	end

	-- Create Floor Panel GUI
	if State.createFloorPanelGui then
		local ok = pcall(State.createFloorPanelGui)
		if ok and UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	end

	if State.createTopBar then
		pcall(State.createTopBar)
	end

	if config.miniGuiEnabled and State.createMiniGui then
		local ok = pcall(State.createMiniGui)
		if ok and UI.miniGui then UI.miniGui.Enabled = true end
	end

	if config.speedPanelEnabled and State.createSpeedPanelGui then
		local ok = pcall(State.createSpeedPanelGui)
		if ok and UI.speedPanelGui then UI.speedPanelGui.Enabled = true end
	end

	if config.jobIdJoinerEnabled and State.createJobIdJoinerGui then
		local ok = pcall(State.createJobIdJoinerGui)
		if ok and UI.jobIdJoinerGui then UI.jobIdJoinerGui.Enabled = true end
	end

	if config.bestBrainrotGuiEnabled and State.createBestBrainrotGui then
		local ok = pcall(State.createBestBrainrotGui)
		if ok and UI.bestBrainrotGui then UI.bestBrainrotGui.Enabled = true end
	end

	if config.stealBarEnabled and State.createStealBarGui then
		pcall(State.createStealBarGui)
	end

	if config.adminPanelEnabled and UI.adminPanel and UI.adminPanel.main and UI.gui then
		UI.adminPanel.main.Parent = UI.gui
		UI.adminPanel.main.Visible = true
	end

	task.wait(0.3)
	if UI.stealSelector then DragSystem.ensureOnScreen(UI.stealSelector) end
	if UI.adminPanel and UI.adminPanel.main then DragSystem.ensureOnScreen(UI.adminPanel.main) end
	if UI.floorPanel then DragSystem.ensureOnScreen(UI.floorPanel) end
	if UI.miniGui then
		local container = UI.miniGui:FindFirstChild("Container")
		if container then DragSystem.ensureOnScreen(container) end
	end
	if UI.speedPanelGui then
		local container = UI.speedPanelGui:FindFirstChild("Container")
		if container then DragSystem.ensureOnScreen(container) end
	end
	if UI.jobIdJoinerGui then
		local container = UI.jobIdJoinerGui:FindFirstChild("Container")
		if container then DragSystem.ensureOnScreen(container) end
	end
	if UI.bestBrainrotGui then
		local container = UI.bestBrainrotGui:FindFirstChild("Container")
		if container then DragSystem.ensureOnScreen(container) end
	end
	if UI.keybindsListGui then
		local container = UI.keybindsListGui:FindFirstChild("KeybindsContainer")
		if container then DragSystem.ensureOnScreen(container) end
	end
	if UI.invisStealGui then
		local container = UI.invisStealGui:FindFirstChild("Container")
		if container then DragSystem.ensureOnScreen(container) end
	end
end

task.spawn(function()
	task.wait(1.5)
	initAllGuis()
end)

task.delay(3, function()
	if UI.gui then UI.gui.Enabled = true end
	if UI.main then UI.main.Visible = not State.minimized end
	if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	if not UI.floorPanelGui and State.createFloorPanelGui then pcall(State.createFloorPanelGui) end
	if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	if UI.topBarGui then UI.topBarGui.Enabled = true end
	if not UI.topBarGui and State.createTopBar then pcall(State.createTopBar) end
	if UI.topBarGui then UI.topBarGui.Enabled = true end

	if config.miniGuiEnabled and State.createMiniGui and not UI.miniGui then
		pcall(State.createMiniGui)
		if UI.miniGui then UI.miniGui.Enabled = true end
	end
	if config.speedPanelEnabled and State.createSpeedPanelGui and not UI.speedPanelGui then
		pcall(State.createSpeedPanelGui)
		if UI.speedPanelGui then UI.speedPanelGui.Enabled = true end
	end
	if config.keybindsListEnabled and State.createKeybindsListGui and not UI.keybindsListGui then
		pcall(State.createKeybindsListGui)
		if UI.keybindsListGui then UI.keybindsListGui.Enabled = true end
	end
	if config.jobIdJoinerEnabled and State.createJobIdJoinerGui and not UI.jobIdJoinerGui then
		pcall(State.createJobIdJoinerGui)
		if UI.jobIdJoinerGui then UI.jobIdJoinerGui.Enabled = true end
	end
	if config.bestBrainrotGuiEnabled and State.createBestBrainrotGui and not UI.bestBrainrotGui then
		pcall(State.createBestBrainrotGui)
		if UI.bestBrainrotGui then UI.bestBrainrotGui.Enabled = true end
	end
	if config.adminPanelEnabled and UI.adminPanel and UI.adminPanel.main then
		UI.adminPanel.main.Visible = true
	end
	if State.createTopBar and not UI.topBarGui then
		pcall(State.createTopBar)
	end
end)

task.delay(5, function()
	if UI.gui then UI.gui.Enabled = true end
	if UI.main then UI.main.Visible = not State.minimized end
	if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	if not UI.floorPanelGui and State.createFloorPanelGui then pcall(State.createFloorPanelGui) end
	if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	if UI.topBarGui then UI.topBarGui.Enabled = true end
	if not UI.topBarGui and State.createTopBar then pcall(State.createTopBar) end
	if UI.topBarGui then UI.topBarGui.Enabled = true end

	if config.miniGuiEnabled and State.createMiniGui and not UI.miniGui then
		pcall(State.createMiniGui)
		if UI.miniGui then UI.miniGui.Enabled = true end
	end
	if config.speedPanelEnabled and State.createSpeedPanelGui and not UI.speedPanelGui then
		pcall(State.createSpeedPanelGui)
		if UI.speedPanelGui then UI.speedPanelGui.Enabled = true end
	end
	if config.keybindsListEnabled and State.createKeybindsListGui and not UI.keybindsListGui then
		pcall(State.createKeybindsListGui)
		if UI.keybindsListGui then UI.keybindsListGui.Enabled = true end
	end
	if config.jobIdJoinerEnabled and State.createJobIdJoinerGui and not UI.jobIdJoinerGui then
		pcall(State.createJobIdJoinerGui)
		if UI.jobIdJoinerGui then UI.jobIdJoinerGui.Enabled = true end
	end
	if config.bestBrainrotGuiEnabled and State.createBestBrainrotGui and not UI.bestBrainrotGui then
		pcall(State.createBestBrainrotGui)
		if UI.bestBrainrotGui then UI.bestBrainrotGui.Enabled = true end
	end
	if config.adminPanelEnabled and UI.adminPanel and UI.adminPanel.main then
		UI.adminPanel.main.Visible = true
	end
end)

player.CharacterAdded:Connect(function()
	task.wait(1)
	if UI.gui then UI.gui.Enabled = true end
	if UI.main then UI.main.Visible = not State.minimized end
	if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	if not UI.floorPanelGui and State.createFloorPanelGui then pcall(State.createFloorPanelGui) end
	if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	if UI.topBarGui then UI.topBarGui.Enabled = true end
	if not UI.topBarGui and State.createTopBar then pcall(State.createTopBar) end
	if UI.topBarGui then UI.topBarGui.Enabled = true end
	if config.jobIdJoinerEnabled and not UI.jobIdJoinerGui then
		task.spawn(function()
			task.wait(0.5)
			if State.createJobIdJoinerGui then
				pcall(State.createJobIdJoinerGui)
				if UI.jobIdJoinerGui then UI.jobIdJoinerGui.Enabled = true end
			end
		end)
	end
end)

_G.ForceAllGuis = function()
	-- Top Bar
	if State.createTopBar then
		if not UI.topBarGui or not UI.topBarGui.Parent then
			pcall(State.createTopBar)
		end
		if UI.topBarGui then UI.topBarGui.Enabled = true end
	end
	-- Floor Panel (123 buttons)
	if State.createFloorPanelGui then
		if not UI.floorPanelGui or not UI.floorPanelGui.Parent then
			pcall(State.createFloorPanelGui)
		end
		if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
	end
	-- Mini GUI
	if config.miniGuiEnabled and State.createMiniGui then
		if not UI.miniGui or not UI.miniGui.Parent then
			pcall(State.createMiniGui)
		end
		if UI.miniGui then UI.miniGui.Enabled = true end
	end
	-- Invis Steal GUI
	if config.invisOnStealEnabled and State.startInvisOnStealV1 then
		if not UI.invisStealGui or not UI.invisStealGui.Parent then
			pcall(State.startInvisOnStealV1)
		end
		if UI.invisStealGui then UI.invisStealGui.Enabled = true end
	end
	-- Main GUI
	if UI.gui then UI.gui.Enabled = true end
	if UI.main then UI.main.Visible = not State.minimized end
	UISystem.forceAllOnScreen()
end
_G.RefreshGuis = _G.ForceAllGuis
_G.FixUIs = UISystem.forceAllOnScreen
_G.GetResolution = UISystem.getResolutionInfo

-- Continuous monitoring loop to keep critical GUIs alive
task.spawn(function()
	task.wait(5)
	while true do
		task.wait(2)
		pcall(function()
			-- Check and recreate Top Bar if missing
			if not UI.topBarGui or not UI.topBarGui.Parent then
				if State.createTopBar then
					pcall(State.createTopBar)
					if UI.topBarGui then UI.topBarGui.Enabled = true end
				end
			elseif UI.topBarGui then
				UI.topBarGui.Enabled = true
			end
			-- Check and recreate Floor Panel if missing
			if not UI.floorPanelGui or not UI.floorPanelGui.Parent then
				if State.createFloorPanelGui then
					pcall(State.createFloorPanelGui)
					if UI.floorPanelGui then UI.floorPanelGui.Enabled = true end
				end
			elseif UI.floorPanelGui then
				UI.floorPanelGui.Enabled = true
			end
			-- Check and recreate Invis Steal GUI if missing
			if config.invisOnStealEnabled then
				if not UI.invisStealGui or not UI.invisStealGui.Parent then
					if State.startInvisOnStealV1 then
						pcall(State.startInvisOnStealV1)
						if UI.invisStealGui then UI.invisStealGui.Enabled = true end
					end
				elseif UI.invisStealGui then
					UI.invisStealGui.Enabled = true
				end
			end
		end)
	end
end)

_G.ResetUIPositions = function()
	config.mainPosX = nil
	config.mainPosY = nil
	config.adminPanelPosX = nil
	config.adminPanelPosY = nil
	config.miniGuiPosX = nil
	config.miniGuiPosY = nil
	config.stealSelectorPosX = nil
	config.stealSelectorPosY = nil
	config.speedPanelPosX = nil
	config.speedPanelPosY = nil
	config.jobIdPosX = nil
	config.jobIdPosY = nil
	config.bestBrainrotGuiPosX = nil
	config.bestBrainrotGuiPosY = nil
	config.mobileBtnPosX = nil
	config.mobileBtnPosY = nil
	config.floorPanelPosX = nil
	config.floorPanelPosY = nil
	config.keybindsListPosX = nil
	config.keybindsListPosY = nil
	config.invisStealGuiPosX = nil
	config.invisStealGuiPosY = nil
	saveConfig()
	UISystem.forceAllOnScreen()
	print("peak")
end

pcall(function()
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		UISystem.detectResolution()
		task.defer(UISystem.forceAllOnScreen)
	end)
end)

task.spawn(function()
	local lastW, lastH = UISystem.getScreen()
	while true do
		task.wait(1)
		local w, h = UISystem.getScreen()
		if w ~= lastW or h ~= lastH then
			lastW, lastH = w, h
			UISystem.forceAllOnScreen()
		end
	end
end)

if isMobile then
	local mobileButtonsGui = Instance.new("ScreenGui")
	mobileButtonsGui.Name = "MobileButtons"
	mobileButtonsGui.ResetOnSpawn = false
	mobileButtonsGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	mobileButtonsGui.DisplayOrder = 9999
	mobileButtonsGui.Parent = pgui

	local buttonContainer = Instance.new("Frame", mobileButtonsGui)
	buttonContainer.Name = "ButtonContainer"
	buttonContainer.Size = UDim2.new(0, 75, 0, 290)
	buttonContainer.BackgroundTransparency = 1
	buttonContainer.Active = true

	UISystem.positionRight(buttonContainer, 10, 300, "mobileBtnPosX", "mobileBtnPosY")
	UISystem.makeDraggable(buttonContainer, buttonContainer, "mobileBtnPosX", "mobileBtnPosY")

	local layout = Instance.new("UIListLayout", buttonContainer)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 8)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

	local function createMobileButton(name, text, order, callback)
		local btn = Instance.new("TextButton", buttonContainer)
		btn.Name = name
		btn.Size = UDim2.new(0, 70, 0, 60)
		btn.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
		btn.BackgroundTransparency = 0.1
		btn.Text = text
		btn.TextColor3 = Color3.fromRGB(200, 200, 200)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 11
		btn.TextWrapped = true
		btn.LayoutOrder = order
		btn.AutoButtonColor = false

		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
		local stroke = Instance.new("UIStroke", btn)
		stroke.Color = Color3.fromRGB(0, 0, 0)
		stroke.Transparency = 0.2
		stroke.Thickness = 1.5

		btn.MouseButton1Click:Connect(callback)
		return btn
	end

	createMobileButton("TPHighest", "TP\nHighest", 1, function()
		if State.tpHighest then State.tpHighest() end
	end)

	createMobileButton("InstaClone", "Insta\nClone", 2, function()
		if State.useQuantumCloner then State.useQuantumCloner() end
	end)

	createMobileButton("TPToPet", "TP To\nPet", 3, function()
		if State.teleportToPet then State.teleportToPet() end
	end)

	createMobileButton("HitBrainrot", "Hit\nBrainrot", 4, function()
		if State.hitBrainrotOnce then State.hitBrainrotOnce() end
	end)

	local invisBtn = createMobileButton("Invis", "Enable\nInvis", 5, function()
		if State.InvisSystem then
			if State.InvisSystem.enabled then
				pcall(State.deactivateInvisibility)
			elseif not State.InvisSystem.activating then
				pcall(State.activateInvisibility)
			end
		end
	end)
	
	-- Update invis button text based on state
	task.spawn(function()
		while true do
			task.wait(0.5)
			if invisBtn and invisBtn.Parent then
				if State.InvisSystem and State.InvisSystem.enabled then
					invisBtn.Text = "Disable\nInvis"
					invisBtn.TextColor3 = Color3.fromRGB(111, 167, 254)
				else
					invisBtn.Text = "Enable\nInvis"
					invisBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
				end
			end
		end
	end)

	UI.mobileButtonsGui = mobileButtonsGui
end

-- Auto TP function - returns true on success, false on fail
local function performAutoTP()
	-- Use TP Highest function instead of simple teleport
	if State.tpHighest then
		local success = State.tpHighest()
		return success
	end
	return false
end

-- Auto TP on script load
if config.autoTPEnabled and config.autoTPDelay and config.autoTPDelay >= 1.5 then
	task.spawn(function()
		task.wait(math.max(config.autoTPDelay, 1.5))
		
		local success = performAutoTP()
		
		-- Retry on fail if enabled
		if not success and config.autoTPRetryOnFail then
			local maxRetries = 5
			local retryDelay = 2
			
			for attempt = 1, maxRetries do
				task.wait(retryDelay)
				success = performAutoTP()
				if success then break end
			end
			
			-- Final fallback to regular TP highest
			if not success and State.tpHighest then
				State.tpHighest()
			end
		elseif not success then
			-- No retry enabled, fallback to regular TP highest
			if State.tpHighest then State.tpHighest() end
		end
	end)
end
end -- do/end scope block
