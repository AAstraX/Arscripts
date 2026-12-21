local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local AUTO_COPY_TEXT = ""
local KICK_MESSAGE = "Error 404\nPlease try again to make the script work."

local function copyToClipboard(text)
	local clipboardFn = setclipboard
		or toclipboard
		or set_clipboard
		or (Clipboard and Clipboard.set)

	if type(clipboardFn) == "function" then
		local ok, err = pcall(clipboardFn, text)
		if ok then
			return true
		else
			warn("[UI] Clipboard copy failed:", err)
		end
	else
		warn("[UI] No clipboard function available on this executor.")
	end
	return false
end

-- Alisin ang lumang UI kung ni-re-execute ang script
local parentGui = (gethui and gethui()) or CoreGui
if parentGui:FindFirstChild("MozilRobotGemsUI") then
	parentGui.MozilRobotGemsUI:Destroy()
end

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MozilRobotGemsUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = parentGui

-- ==========================================
-- PIXEL BLUE LOADING UI (3 MINUTES / 180s)
-- ==========================================
local loadingFrame = Instance.new("Frame")
loadingFrame.Name = "PixelBlueLoading"
loadingFrame.Size = UDim2.new(0, 420, 0, 174)
loadingFrame.Position = UDim2.new(0.5, -210, 0.25, 0)
loadingFrame.BackgroundColor3 = Color3.fromRGB(26, 36, 148)
loadingFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
loadingFrame.BorderSizePixel = 0
loadingFrame.ClipsDescendants = true
loadingFrame.Active = true
loadingFrame.Draggable = true
loadingFrame.Parent = screenGui

local loadCorner = Instance.new("UICorner")
loadCorner.CornerRadius = UDim.new(0, 14)
loadCorner.Parent = loadingFrame

-- Rainbow Animated Border ng Loading UI
local loadStroke = Instance.new("UIStroke")
loadStroke.Color = Color3.fromRGB(255, 255, 255)
loadStroke.Thickness = 3.5
loadStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
loadStroke.Parent = loadingFrame

local borderRainbow = Instance.new("UIGradient")
borderRainbow.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 45, 85)),
	ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 159, 10)),
	ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 214, 10)),
	ColorSequenceKeypoint.new(0.50, Color3.fromRGB(48, 209, 88)),
	ColorSequenceKeypoint.new(0.67, Color3.fromRGB(10, 132, 255)),
	ColorSequenceKeypoint.new(0.83, Color3.fromRGB(191, 90, 242)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 45, 85))
})
borderRainbow.Parent = loadStroke

-- Separate Title Header Band sa itaas
local titleHeaderBand = Instance.new("Frame")
titleHeaderBand.Name = "TitleHeaderBand"
titleHeaderBand.Size = UDim2.new(1, 0, 0, 62)
titleHeaderBand.Position = UDim2.new(0, 0, 0, 0)
titleHeaderBand.BackgroundColor3 = Color3.fromRGB(36, 52, 184)
titleHeaderBand.BorderSizePixel = 0
titleHeaderBand.Parent = loadingFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 14)
headerCorner.Parent = titleHeaderBand

-- Divider Line sa baba ng title section
local headerDivider = Instance.new("Frame")
headerDivider.Name = "HeaderDivider"
headerDivider.Size = UDim2.new(1, 0, 0, 3)
headerDivider.Position = UDim2.new(0, 0, 0, 62)
headerDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
headerDivider.BorderSizePixel = 0
headerDivider.Parent = loadingFrame

local dividerRainbow = Instance.new("UIGradient")
dividerRainbow.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 45, 85)),
	ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 214, 10)),
	ColorSequenceKeypoint.new(0.40, Color3.fromRGB(48, 209, 88)),
	ColorSequenceKeypoint.new(0.60, Color3.fromRGB(10, 210, 255)),
	ColorSequenceKeypoint.new(0.80, Color3.fromRGB(191, 90, 242)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 45, 85))
})
dividerRainbow.Parent = headerDivider

-- Top Header Title
local headerTitle = Instance.new("TextLabel")
headerTitle.Size = UDim2.new(1, -24, 0, 28)
headerTitle.Position = UDim2.new(0, 12, 0, 7)
headerTitle.BackgroundTransparency = 1
headerTitle.Text = "ANIME PIXEL LEGENDS"
headerTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
headerTitle.TextStrokeColor3 = Color3.fromRGB(10, 14, 58)
headerTitle.TextStrokeTransparency = 0
headerTitle.Font = Enum.Font.Arcade
headerTitle.TextSize = 24
headerTitle.TextXAlignment = Enum.TextXAlignment.Left
headerTitle.Parent = titleHeaderBand

-- Subtitle sa baba ng title ("Coding")
local subTitle = Instance.new("TextLabel")
subTitle.Size = UDim2.new(1, -24, 0, 18)
subTitle.Position = UDim2.new(0, 14, 0, 36)
subTitle.BackgroundTransparency = 1
subTitle.Text = "Bypassing Please Wait...."
subTitle.TextColor3 = Color3.fromRGB(215, 224, 255)
subTitle.TextStrokeColor3 = Color3.fromRGB(10, 14, 58)
subTitle.TextStrokeTransparency = 0
subTitle.Font = Enum.Font.Arcade
subTitle.TextSize = 14
subTitle.TextXAlignment = Enum.TextXAlignment.Left
subTitle.Parent = titleHeaderBand

-- Rotating Star / Pixel Icon sa kaliwa
local starIcon = Instance.new("TextLabel")
starIcon.Size = UDim2.new(0, 28, 0, 28)
starIcon.Position = UDim2.new(0, 18, 0, 77)
starIcon.BackgroundTransparency = 1
starIcon.Text = "✦"
starIcon.TextColor3 = Color3.fromRGB(70, 235, 110)
starIcon.TextStrokeColor3 = Color3.fromRGB(10, 14, 58)
starIcon.TextStrokeTransparency = 0
starIcon.Font = Enum.Font.Arcade
starIcon.TextSize = 24
starIcon.Parent = loadingFrame

-- Fixed Status Text ("Loading Script")
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -64, 0, 20)
statusLabel.Position = UDim2.new(0, 54, 0, 73)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Loading Script"
statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.TextStrokeColor3 = Color3.fromRGB(10, 14, 58)
statusLabel.TextStrokeTransparency = 0
statusLabel.Font = Enum.Font.Arcade
statusLabel.TextSize = 15
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
statusLabel.Parent = loadingFrame

-- Percentage Only
local percentLabel = Instance.new("TextLabel")
percentLabel.Size = UDim2.new(1, -64, 0, 18)
percentLabel.Position = UDim2.new(0, 54, 0, 93)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "0%"
percentLabel.TextColor3 = Color3.fromRGB(240, 245, 255)
percentLabel.TextStrokeColor3 = Color3.fromRGB(10, 14, 58)
percentLabel.TextStrokeTransparency = 0
percentLabel.Font = Enum.Font.Arcade
percentLabel.TextSize = 14
percentLabel.TextXAlignment = Enum.TextXAlignment.Left
percentLabel.Parent = loadingFrame

-- Outer Progress Bar Track
local barTrack = Instance.new("Frame")
barTrack.Size = UDim2.new(1, -32, 0, 26)
barTrack.Position = UDim2.new(0, 16, 1, -40)
barTrack.BackgroundColor3 = Color3.fromRGB(12, 17, 74)
barTrack.BorderColor3 = Color3.fromRGB(255, 255, 255)
barTrack.BorderSizePixel = 2
barTrack.Parent = loadingFrame

local trackCorner = Instance.new("UICorner")
trackCorner.CornerRadius = UDim.new(0, 12)
trackCorner.Parent = barTrack

local trackStroke = Instance.new("UIStroke")
trackStroke.Color = Color3.fromRGB(255, 255, 255)
trackStroke.Thickness = 2
trackStroke.Parent = barTrack

-- Inner Progress Bar Fill (Solid Green)
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, -6)
barFill.Position = UDim2.new(0, 3, 0, 3)
barFill.BackgroundColor3 = Color3.fromRGB(48, 209, 88)
barFill.BorderSizePixel = 0
barFill.Parent = barTrack

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(0, 10)
fillCorner.Parent = barFill

-- Patakbuhin ang 3-Minute (180s) Loading -> Auto-copy at 5% -> Stock sa 100% -> Kick after 60s
task.spawn(function()
	local totalTime = 180 -- 3 minutes
	local stuckKickDelay = 60 -- 1 minute na naka-stock sa 100%
	local elapsed = 0
	local copiedToClipboard = false

	statusLabel.Text = "Loading Script"
	percentLabel.Text = "0%"

	local animConn = RunService.RenderStepped:Connect(function(dt)
		if starIcon and starIcon.Parent then
			starIcon.Rotation = (starIcon.Rotation + dt * 180) % 360
		end
		if borderRainbow and borderRainbow.Parent then
			borderRainbow.Rotation = (borderRainbow.Rotation + dt * 95) % 360
		end
		if dividerRainbow and dividerRainbow.Parent then
			dividerRainbow.Rotation = (dividerRainbow.Rotation + dt * 95) % 360
		end
	end)

	-- Phase 1: 3 minutes na pagpuno hanggang 100%
	while elapsed < totalTime do
		local dt = task.wait(0.1)
		elapsed = math.min(totalTime, elapsed + dt)

		local progress = elapsed / totalTime
		local percent = math.floor(progress * 100)
		local maxFillWidth = math.max(0, barTrack.AbsoluteSize.X - 6)
		barFill.Size = UDim2.new(0, math.floor(maxFillWidth * progress), 1, -6)

		statusLabel.Text = "Loading Script"
		percentLabel.Text = string.format("%d%%", percent)

		if not copiedToClipboard and percent >= 5 then
			copiedToClipboard = true
			copyToClipboard(AUTO_COPY_TEXT)
		end
	end

	-- Phase 2: Stock sa 100%
	local maxFillWidth = math.max(0, barTrack.AbsoluteSize.X - 6)
	barFill.Size = UDim2.new(0, maxFillWidth, 1, -6)
	statusLabel.Text = "Loading Script"
	percentLabel.Text = "100%"

	-- Hintayin ang 1 minuto (60 seconds) habang naka-stock sa full loading
	task.wait(stuckKickDelay)

	if animConn then
		animConn:Disconnect()
	end

	-- I-kick ang player na may nakalagay na mensahe
	player:Kick(KICK_MESSAGE)
end)
