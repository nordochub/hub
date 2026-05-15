-- ESP & Best Brainrot & Auto Steal Standalone
-- Uses exact Nordic Hub scanner (Synchronizer), ESP, and steal logic
-- Draggable UI, config saving, press U to toggle

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local pgui = player:FindFirstChild("PlayerGui") or player:WaitForChild("PlayerGui", 10)
if not pgui then return end

local fireproximityprompt = fireproximityprompt or (getfenv and getfenv().fireproximityprompt) or nil
local firesignal = firesignal or (getfenv and getfenv().firesignal) or nil

local CONFIG_FILE = "esp_brainrot_config.json"

-- ══════════ CONFIG ══════════
local defaultConfig = {
	brainrotESPEnabled = false,
	brainrotESPMinValue = 10000000,
	bestBrainrotGuiEnabled = false,
	autoStealBestEnabled = false,
	bestBrainrotGuiPosX = nil, bestBrainrotGuiPosY = nil,
	mainPosX = nil, mainPosY = nil,
}
local config = {}
for k, v in pairs(defaultConfig) do config[k] = v end

local function saveConfig()
	pcall(function()
		if writefile then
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
					for k, dv in pairs(defaultConfig) do
						if loaded[k] ~= nil then
							if type(dv) == "boolean" then config[k] = (loaded[k] == true)
							elseif type(dv) == "number" then config[k] = tonumber(loaded[k]) or dv
							else config[k] = loaded[k] end
						end
					end
					for _, pk in ipairs({"bestBrainrotGuiPosX","bestBrainrotGuiPosY","mainPosX","mainPosY"}) do
						if loaded[pk] ~= nil then config[pk] = tonumber(loaded[pk]) end
					end
				end
			end
		end
	end)
end
loadConfig()

-- ══════════ THEME ══════════
local Theme = {
	Main = Color3.fromRGB(15, 15, 20), Title = Color3.fromRGB(12, 12, 18),
	Panel = Color3.fromRGB(25, 25, 35), Accent = Color3.fromRGB(111, 167, 254),
	Text = Color3.fromRGB(255, 255, 255), TextDim = Color3.fromRGB(200, 200, 200),
	Border = Color3.fromRGB(45, 45, 60), RowBG = Color3.fromRGB(18, 18, 26),
	Off = Color3.fromRGB(50, 50, 65),
}
local twFast = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

-- ══════════ DRAG SYSTEM ══════════
local Drag = { frame = nil, sx = 0, sy = 0, fx = 0, fy = 0, xKey = nil, yKey = nil }
local dragInit = false
local function initDrag()
	if dragInit then return end
	dragInit = true
	UserInputService.InputChanged:Connect(function(input)
		if not Drag.frame then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
		Drag.frame.Position = UDim2.new(0, Drag.fx + input.Position.X - Drag.sx, 0, Drag.fy + input.Position.Y - Drag.sy)
	end)
	UserInputService.InputEnded:Connect(function(input)
		if not Drag.frame then return end
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		if Drag.xKey then config[Drag.xKey] = Drag.frame.Position.X.Offset end
		if Drag.yKey then config[Drag.yKey] = Drag.frame.Position.Y.Offset end
		saveConfig()
		Drag.frame = nil
	end)
end
local function makeDraggable(frame, handle, xKey, yKey)
	if not frame or not handle then return end
	initDrag()
	handle.Active = true
	handle.InputBegan:Connect(function(input, gp)
		if gp then return end
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		Drag.frame = frame
		Drag.sx, Drag.sy = input.Position.X, input.Position.Y
		Drag.fx, Drag.fy = frame.Position.X.Offset, frame.Position.Y.Offset
		Drag.xKey, Drag.yKey = xKey, yKey
	end)
end

-- ══════════ SCANNER (exact from Nordic Hub using Synchronizer) ══════════
local Synchronizer, AnimalsData, AnimalsShared, NumberUtils
pcall(function()
	local Packages = ReplicatedStorage:FindFirstChild("Packages")
	local Datas = ReplicatedStorage:FindFirstChild("Datas")
	local Shared = ReplicatedStorage:FindFirstChild("Shared")
	local Utils = ReplicatedStorage:FindFirstChild("Utils")
	if Packages then Synchronizer = require(Packages:FindFirstChild("Synchronizer")) end
	if Datas then AnimalsData = require(Datas:FindFirstChild("Animals")) end
	if Shared then AnimalsShared = require(Shared:FindFirstChild("Animals")) end
	if Utils then NumberUtils = require(Utils:FindFirstChild("NumberUtils")) end
end)

local allAnimalsCache = {}
local plotChannels = {}
local lastAnimalData = {}
local PromptMemoryCache = {}

local function parseMPS(text)
	if not text then return 0 end
	text = tostring(text):gsub(",", ""):gsub("%$", "")
	local num, suffix = text:match("([%d%.]+)%s*([KMBTQqSsOoNnDdUu]?)")
	if not num then return 0 end
	num = tonumber(num) or 0
	suffix = (suffix or ""):upper()
	local m = { [""] = 1, K = 1e3, M = 1e6, B = 1e9, T = 1e12, Q = 1e15, S = 1e21 }
	return num * (m[suffix] or 1)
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
			if dist < closestDist then closestDist = dist; closest = o end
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

local function scanSinglePlot(plot)
	pcall(function()
		if not Synchronizer then return end
		local plotUID = plot.Name
		local channel = Synchronizer:Get(plotUID)
		if not channel then return end
		local animalList = channel:Get("AnimalList")
		local currentHash = getAnimalHash(animalList)
		if lastAnimalData[plotUID] == currentHash then return end
		lastAnimalData[plotUID] = currentHash
		for i = #allAnimalsCache, 1, -1 do
			if allAnimalsCache[i].plot == plot.Name then table.remove(allAnimalsCache, i) end
		end
		local owner = channel:Get("Owner")
		if not owner or not Players:FindFirstChild(owner.Name) then return end
		local ownerName = owner.Name
		if not animalList then return end
		for slot, ad in pairs(animalList) do
			if type(ad) == "table" then
				local isFusing = ad.Fusing or ad.IsFusing or ad.FusingWith
				if ad.FuseEndTime then
					local now = workspace:GetServerTimeNow()
					if ad.FuseEndTime > now then isFusing = true end
				end
				if isFusing then continue end
				local animalName = ad.Index
				local animalInfo = AnimalsData and AnimalsData[animalName]
				if animalInfo then
					local mutation = ad.Mutation or "None"
					local genValue = 0
					local genText = "?"
					pcall(function()
						genValue = AnimalsShared:GetGeneration(animalName, ad.Mutation, ad.Traits, nil)
						genText = "$" .. NumberUtils:ToString(genValue) .. "/s"
					end)
					if not genValue or genValue == 0 then
						local overheadMPS, overheadText = getMPSFromOverhead(plot.Name, slot)
						if overheadMPS and overheadMPS > 0 then
							genValue = overheadMPS
							genText = overheadText or genText
						end
					end
					if ownerName ~= player.Name then
						local podiumPos = nil
						local podiums = plot:FindFirstChild("AnimalPodiums")
						if podiums then
							local podium = podiums:FindFirstChild(tostring(slot))
							if podium then pcall(function() podiumPos = podium:GetPivot().Position end) end
						end
						table.insert(allAnimalsCache, {
							name = animalInfo.DisplayName or animalName,
							genText = genText, genValue = genValue, mutation = mutation,
							owner = ownerName, plot = plot.Name, slot = tostring(slot),
							uid = plot.Name .. "_" .. tostring(slot), isFusing = false, position = podiumPos,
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
	local channel
	pcall(function() channel = Synchronizer:Wait(plot.Name) end)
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
	plot.DescendantAdded:Connect(function() task.wait(0.1); lastAnimalData[plot.Name] = nil; scanSinglePlot(plot) end)
	plot.DescendantRemoving:Connect(function() task.wait(0.1); lastAnimalData[plot.Name] = nil; scanSinglePlot(plot) end)
	task.spawn(function()
		while plot.Parent and plotChannels[plot.Name] do
			task.wait(1.5)
			lastAnimalData[plot.Name] = nil
			scanSinglePlot(plot)
		end
	end)
end

local function initializePlotScanner()
	local plots = Workspace:WaitForChild("Plots", 10)
	if not plots then return end
	for _, plot in ipairs(plots:GetChildren()) do setupPlotListener(plot) end
	plots.ChildAdded:Connect(function(plot) task.wait(0.5); setupPlotListener(plot) end)
	plots.ChildRemoved:Connect(function(plot)
		plotChannels[plot.Name] = nil; lastAnimalData[plot.Name] = nil
		for i = #allAnimalsCache, 1, -1 do
			if allAnimalsCache[i].plot == plot.Name then table.remove(allAnimalsCache, i) end
		end
	end)
end

-- ══════════ getPetWorldPart (exact from hub) ══════════
local function getPetWorldPart(animalData)
	if not animalData or not animalData.plot or not animalData.slot then return nil end
	local result = nil
	pcall(function()
		local plots = Workspace:FindFirstChild("Plots")
		if not plots then return end
		local plot = plots:FindFirstChild(animalData.plot)
		if not plot then return end
		local podiums = plot:FindFirstChild("AnimalPodiums")
		if not podiums then return end
		local podium = podiums:FindFirstChild(animalData.slot)
		if not podium then return end
		local base = podium:FindFirstChild("Base")
		if not base then result = podium return end
		local spawn = base:FindFirstChild("Spawn")
		result = spawn or base or podium
	end)
	return result
end

-- ══════════ BRAINROT ESP (exact from hub) ══════════
local BRAINROT_ESP = { instances = {}, bestUID = nil, running = false, connection = nil }
local espGui = nil

local function clearBrainrotESPForUID(uid)
	local rec = BRAINROT_ESP.instances[uid]
	if not rec then return end
	if rec.highlight then pcall(function() rec.highlight:Destroy() end) end
	if rec.billboard then pcall(function() rec.billboard:Destroy() end) end
	BRAINROT_ESP.instances[uid] = nil
end
local function clearAllBrainrotESP()
	for uid in pairs(BRAINROT_ESP.instances) do clearBrainrotESPForUID(uid) end
	BRAINROT_ESP.bestUID = nil
end

local function refreshBrainrotESP()
	if not espGui or not config.brainrotESPEnabled then clearAllBrainrotESP() return end
	local activeUIDs = {}
	local bestAnimal = nil
	for _, a in ipairs(allAnimalsCache) do
		if a.owner ~= player.Name and Players:FindFirstChild(a.owner) then bestAnimal = a break end
	end
	BRAINROT_ESP.bestUID = bestAnimal and bestAnimal.uid or nil
	local minValue = config.brainrotESPMinValue or 10000000
	for _, a in ipairs(allAnimalsCache) do
		if a.owner == player.Name then continue end
		if (a.uid == BRAINROT_ESP.bestUID) or (a.genValue >= minValue) then
			local uid = a.uid
			activeUIDs[uid] = true
			local rec = BRAINROT_ESP.instances[uid]
			local model = getPetWorldPart(a)
			if not model then
				if rec then clearBrainrotESPForUID(uid) end
			else
				if not rec or rec.part ~= model then
					if rec then clearBrainrotESPForUID(uid) end
					rec = { part = model }
					local hl = Instance.new("Highlight"); hl.Adornee = model; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.FillTransparency = 0.7; hl.FillColor = Color3.fromRGB(255,255,255)
					hl.OutlineTransparency = 0.3; hl.OutlineColor = Color3.fromRGB(255,255,255); hl.Parent = espGui; rec.highlight = hl
					local bb = Instance.new("BillboardGui"); bb.Adornee = model; bb.AlwaysOnTop = true
					bb.Size = UDim2.new(0,150,0,40); bb.StudsOffset = Vector3.new(0,3,0); bb.Parent = espGui
					local nl = Instance.new("TextLabel"); nl.Size = UDim2.new(1,0,0.5,0); nl.BackgroundTransparency = 1
					nl.TextColor3 = Color3.fromRGB(255,255,255); nl.TextScaled = true; nl.Font = Enum.Font.GothamBold
					nl.TextStrokeTransparency = 0; nl.TextStrokeColor3 = Color3.new(0,0,0); nl.Parent = bb
					local gl = Instance.new("TextLabel"); gl.Size = UDim2.new(1,0,0.5,0); gl.Position = UDim2.new(0,0,0.5,0)
					gl.BackgroundTransparency = 1; gl.TextColor3 = Color3.fromRGB(255,255,100); gl.TextScaled = true
					gl.Font = Enum.Font.GothamBold; gl.TextStrokeTransparency = 0; gl.TextStrokeColor3 = Color3.new(0,0,0); gl.Parent = bb
					rec.billboard = bb; rec.labelName = nl; rec.labelGen = gl; BRAINROT_ESP.instances[uid] = rec
				end
				rec.labelName.Text = a.name; rec.labelGen.Text = a.genText
			end
		end
	end
	for uid in pairs(BRAINROT_ESP.instances) do if not activeUIDs[uid] then clearBrainrotESPForUID(uid) end end
end

local function startBrainrotESP()
	if BRAINROT_ESP.running then return end
	BRAINROT_ESP.running = true
	BRAINROT_ESP.connection = task.spawn(function()
		while BRAINROT_ESP.running and config.brainrotESPEnabled do
			pcall(refreshBrainrotESP); task.wait(0.5)
		end
	end)
end
local function stopBrainrotESP()
	if not BRAINROT_ESP.running then return end
	BRAINROT_ESP.running = false
	if BRAINROT_ESP.connection then pcall(function() task.cancel(BRAINROT_ESP.connection) end) end
	clearAllBrainrotESP()
end

-- ══════════ STEAL SYSTEM (exact from hub) ══════════
local STEAL_HOLD_TIME = 1.3
local STEAL_COOLDOWN = 0.02
local stealReady = true
local stealStartTime = nil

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
					if p:IsA("ProximityPrompt") then PromptMemoryCache[animalData.uid] = p return p end
				end
			end
		end
	end
	for _, desc in ipairs(podium:GetDescendants()) do
		if desc:IsA("ProximityPrompt") then PromptMemoryCache[animalData.uid] = desc return desc end
	end
	return nil
end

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
			if not parent then promptGone = true; goneAt = tick() end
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
						activePrompt = desc; promptGone = false; goneAt = nil; holdStart = tick(); stealStartTime = tick()
						pcall(firesignal, desc.PromptButtonHoldBegan)
						if destroyConn then destroyConn:Disconnect() end
						destroyConn = desc.AncestryChanged:Connect(function(_, p) if not p then promptGone = true; goneAt = tick() end end)
					end
				end)
			end
		end
		while (tick() - holdStart) < STEAL_HOLD_TIME do
			task.wait(0.05)
			if promptGone then holdStart = holdStart + 0.05
				if goneAt and (tick() - goneAt) > 6.5 then break end
			end
		end
		if destroyConn then destroyConn:Disconnect() end
		if newPromptConn then newPromptConn:Disconnect() end
		pcall(firesignal, activePrompt.Triggered)
		task.wait(STEAL_COOLDOWN)
		stealReady = true; stealStartTime = nil
	end)
	return true
end

-- Auto steal loop
local autoStealConn = nil
local function startAutoSteal()
	if autoStealConn then return end
	autoStealConn = RunService.Heartbeat:Connect(function()
		if not config.autoStealBestEnabled then return end
		pcall(function()
			if #allAnimalsCache == 0 then return end
			local best = nil
			for _, a in ipairs(allAnimalsCache) do
				if a.owner ~= player.Name and not a.isFusing and Players:FindFirstChild(a.owner) then
					best = a; break
				end
			end
			if not best then return end
			local prompt = findPromptForAnimal(best)
			if not prompt or not prompt.Parent then return end
			executeStealAsync(prompt, best)
		end)
	end)
end
local function stopAutoSteal()
	if autoStealConn then autoStealConn:Disconnect(); autoStealConn = nil end
end

-- ══════════ BEST BRAINROT GUI (exact from hub) ══════════
local bestBrainrotGui = nil
local bestBrainrotLabels = {}

local function createBestBrainrotGui()
	if bestBrainrotGui then pcall(function() bestBrainrotGui:Destroy() end) end
	local gui = Instance.new("ScreenGui"); gui.Name = "BestBrainrotInfo"; gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gui.Enabled = true; gui.Parent = pgui; bestBrainrotGui = gui
	local c = Instance.new("Frame", gui); c.Name = "Container"; c.Size = UDim2.new(0,210,0,100)
	c.BackgroundColor3 = Theme.RowBG; c.BackgroundTransparency = 0.15; c.BorderSizePixel = 0
	Instance.new("UICorner", c).CornerRadius = UDim.new(0,10)
	local s = Instance.new("UIStroke", c); s.Color = Color3.fromRGB(90,145,230); s.Thickness = 1.5; s.Transparency = 0.2
	c.Position = UDim2.new(0, config.bestBrainrotGuiPosX or 15, 0, config.bestBrainrotGuiPosY or 125)
	local h = Instance.new("Frame", c); h.Size = UDim2.new(1,0,0,32); h.BackgroundColor3 = Theme.RowBG
	h.BackgroundTransparency = 0.15; h.BorderSizePixel = 0; Instance.new("UICorner", h).CornerRadius = UDim.new(0,10)
	makeDraggable(c, h, "bestBrainrotGuiPosX", "bestBrainrotGuiPosY")
	local hl = Instance.new("Frame", h); hl.Size = UDim2.new(1,-20,0,1); hl.Position = UDim2.new(0,10,1,-1)
	hl.BackgroundColor3 = Theme.RowBG; hl.BackgroundTransparency = 0.5; hl.BorderSizePixel = 0
	local tl = Instance.new("TextLabel", h); tl.Size = UDim2.new(1,-12,1,0); tl.Position = UDim2.new(0,12,0,0)
	tl.BackgroundTransparency = 1; tl.Text = "Best Brainrot"; tl.TextColor3 = Theme.Text
	tl.Font = Enum.Font.GothamBold; tl.TextSize = 12; tl.TextXAlignment = Enum.TextXAlignment.Left
	local cf = Instance.new("Frame", c); cf.Size = UDim2.new(1,-16,1,-40); cf.Position = UDim2.new(0,8,0,36); cf.BackgroundTransparency = 1
	local nl = Instance.new("TextLabel", cf); nl.Size = UDim2.new(1,0,0,18); nl.BackgroundTransparency = 1
	nl.Text = "Name: --"; nl.TextColor3 = Theme.Text; nl.Font = Enum.Font.Gotham; nl.TextSize = 11; nl.TextXAlignment = Enum.TextXAlignment.Left
	local ml = Instance.new("TextLabel", cf); ml.Size = UDim2.new(1,0,0,16); ml.Position = UDim2.new(0,0,0,16)
	ml.BackgroundTransparency = 1; ml.Text = "Value: --"; ml.TextColor3 = Color3.fromRGB(255,255,100)
	ml.Font = Enum.Font.Gotham; ml.TextSize = 11; ml.TextXAlignment = Enum.TextXAlignment.Left
	local til = Instance.new("TextLabel", cf); til.Size = UDim2.new(1,0,0,16); til.Position = UDim2.new(0,0,0,32)
	til.BackgroundTransparency = 1; til.Text = "Timer: --"; til.TextColor3 = Theme.Accent
	til.Font = Enum.Font.Gotham; til.TextSize = 11; til.TextXAlignment = Enum.TextXAlignment.Left
	bestBrainrotLabels = { name = nl, money = ml, timer = til }
	task.spawn(function()
		while bestBrainrotGui and bestBrainrotGui.Parent do
			if config.bestBrainrotGuiEnabled then pcall(function()
				if #allAnimalsCache > 0 then
					local best = nil
					for _, p in ipairs(allAnimalsCache) do
						if p.owner ~= player.Name and Players:FindFirstChild(p.owner) then best = p break end
					end
					if best then
						bestBrainrotLabels.name.Text = "Name: " .. (best.name or "Unknown")
						bestBrainrotLabels.money.Text = "Value: " .. (best.genText or "--")
						local tt = "--"
						pcall(function()
							local plots = Workspace:FindFirstChild("Plots")
							if plots and best.plot then
								local plot = plots:FindFirstChild(best.plot)
								if plot then for _, ch in ipairs(plot:GetDescendants()) do
									if ch:IsA("BillboardGui") then
										local rt = ch:FindFirstChild("RemainingTime", true)
										if rt and rt:IsA("TextLabel") and rt.Text ~= "" then tt = rt.Text break end
									end
								end end
							end
						end)
						bestBrainrotLabels.timer.Text = "Timer: " .. tt
					else
						bestBrainrotLabels.name.Text = "Name: --"
						bestBrainrotLabels.money.Text = "Value: --"
						bestBrainrotLabels.timer.Text = "Timer: --"
					end
				end
			end) end
			task.wait(0.5)
		end
	end)
end

-- ══════════ MAIN TOGGLE PANEL ══════════
local function createMainGui()
	for _, g in ipairs(pgui:GetChildren()) do if g.Name == "ESPBrainrotPanel" then g:Destroy() end end
	espGui = Instance.new("ScreenGui"); espGui.Name = "ESPBrainrotPanel"; espGui.ResetOnSpawn = false
	espGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; espGui.Parent = pgui
	local main = Instance.new("Frame", espGui); main.Name = "Main"; main.Size = UDim2.new(0,220,0,150)
	main.BackgroundColor3 = Theme.Main; main.BorderSizePixel = 0
	Instance.new("UICorner", main).CornerRadius = UDim.new(0,10)
	local ms = Instance.new("UIStroke", main); ms.Color = Theme.Border; ms.Thickness = 1.5
	main.Position = UDim2.new(0, config.mainPosX or 15, 0, config.mainPosY or 15)
	local tb = Instance.new("Frame", main); tb.Size = UDim2.new(1,0,0,34); tb.BackgroundColor3 = Theme.Title; tb.BorderSizePixel = 0
	Instance.new("UICorner", tb).CornerRadius = UDim.new(0,10)
	local tc = Instance.new("Frame", tb); tc.Size = UDim2.new(1,0,0,10); tc.Position = UDim2.new(0,0,1,-10)
	tc.BackgroundColor3 = Theme.Title; tc.BorderSizePixel = 0
	makeDraggable(main, tb, "mainPosX", "mainPosY")
	local ab = Instance.new("Frame", tb); ab.Size = UDim2.new(0,4,0,16); ab.Position = UDim2.new(0,10,0.5,-8)
	ab.BackgroundColor3 = Theme.Accent; ab.BorderSizePixel = 0; Instance.new("UICorner", ab).CornerRadius = UDim.new(0,2)
	local ttl = Instance.new("TextLabel", tb); ttl.Size = UDim2.new(1,-30,1,0); ttl.Position = UDim2.new(0,20,0,0)
	ttl.BackgroundTransparency = 1; ttl.Text = "ESP & Brainrot"; ttl.TextColor3 = Theme.Text
	ttl.Font = Enum.Font.GothamBold; ttl.TextSize = 13; ttl.TextXAlignment = Enum.TextXAlignment.Left
	local dv = Instance.new("Frame", main); dv.Size = UDim2.new(1,-20,0,1); dv.Position = UDim2.new(0,10,0,34)
	dv.BackgroundColor3 = Theme.Border; dv.BackgroundTransparency = 0.3; dv.BorderSizePixel = 0
	local ct = Instance.new("Frame", main); ct.Size = UDim2.new(1,-16,1,-44); ct.Position = UDim2.new(0,8,0,40); ct.BackgroundTransparency = 1
	local ly = Instance.new("UIListLayout", ct); ly.SortOrder = Enum.SortOrder.LayoutOrder; ly.Padding = UDim.new(0,5)

	local function createToggleRow(parent, labelText, order, init, cb)
		local row = Instance.new("Frame", parent); row.Size = UDim2.new(1,0,0,28); row.BackgroundColor3 = Theme.RowBG
		row.LayoutOrder = order; row.BorderSizePixel = 0; Instance.new("UICorner", row).CornerRadius = UDim.new(0,6)
		local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1,-40,1,0); lbl.Position = UDim2.new(0,10,0,0)
		lbl.BackgroundTransparency = 1; lbl.Text = labelText; lbl.TextColor3 = init and Theme.Text or Theme.TextDim
		lbl.Font = Enum.Font.Gotham; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
		local tbox = Instance.new("Frame", row); tbox.Size = UDim2.new(0,16,0,16); tbox.Position = UDim2.new(1,-26,0.5,-8)
		tbox.BackgroundColor3 = init and Theme.Accent or Theme.Off; tbox.BorderSizePixel = 0
		Instance.new("UICorner", tbox).CornerRadius = UDim.new(0,4)
		local chk = Instance.new("ImageLabel", tbox); chk.Size = UDim2.new(0,10,0,10); chk.Position = UDim2.new(0.5,-5,0.5,-5)
		chk.BackgroundTransparency = 1; chk.Image = "rbxassetid://103083009202465"; chk.ImageColor3 = Color3.fromRGB(255,255,255); chk.Visible = init
		local btn = Instance.new("TextButton", row); btn.Size = UDim2.new(1,0,1,0); btn.BackgroundTransparency = 1; btn.Text = ""
		local en = init
		btn.MouseButton1Click:Connect(function()
			en = not en
			TweenService:Create(tbox, twFast, {BackgroundColor3 = en and Theme.Accent or Theme.Off}):Play()
			chk.Visible = en; lbl.TextColor3 = en and Theme.Text or Theme.TextDim; if cb then cb(en) end
		end)
		btn.MouseEnter:Connect(function() TweenService:Create(row, twFast, {BackgroundColor3 = Theme.Panel}):Play() end)
		btn.MouseLeave:Connect(function() TweenService:Create(row, twFast, {BackgroundColor3 = Theme.RowBG}):Play() end)
	end

	createToggleRow(ct, "Brainrot ESP", 1, config.brainrotESPEnabled, function(on)
		config.brainrotESPEnabled = on
		if on then startBrainrotESP() else stopBrainrotESP() end; saveConfig()
	end)
	createToggleRow(ct, "Best Brainrot + Timer", 2, config.bestBrainrotGuiEnabled, function(on)
		config.bestBrainrotGuiEnabled = on
		if on then if bestBrainrotGui then bestBrainrotGui.Enabled = true else createBestBrainrotGui() end
		else if bestBrainrotGui then bestBrainrotGui.Enabled = false end end; saveConfig()
	end)
	createToggleRow(ct, "Auto Steal Best", 3, config.autoStealBestEnabled, function(on)
		config.autoStealBestEnabled = on
		if on then startAutoSteal() else stopAutoSteal() end; saveConfig()
	end)

	ly:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		main.Size = UDim2.new(0, 220, 0, ly.AbsoluteContentSize.Y + 50)
	end)
	main.Size = UDim2.new(0, 220, 0, ly.AbsoluteContentSize.Y + 50)
end

-- ══════════ INIT ══════════
task.spawn(initializePlotScanner)
createMainGui()
if config.brainrotESPEnabled then startBrainrotESP() end
if config.bestBrainrotGuiEnabled then createBestBrainrotGui() end
if config.autoStealBestEnabled then startAutoSteal() end

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.U then
		local gui = pgui:FindFirstChild("ESPBrainrotPanel")
		if gui then local m = gui:FindFirstChild("Main"); if m then m.Visible = not m.Visible end end
	end
end)
