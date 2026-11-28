do
	local TweenService = game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

	if playerGui:FindFirstChild("MeowIntroUI") then
		playerGui.MeowIntroUI:Destroy()
	end

	local introGui = Instance.new("ScreenGui")
	introGui.Name = "MeowIntroUI"
	introGui.ResetOnSpawn = false
	introGui.IgnoreGuiInset = true
	introGui.DisplayOrder = 999
	introGui.Parent = playerGui

	-- Мягкий глубокий фиолетово-розовый градиент (не режет глаза)
	local overlay = Instance.new("Frame")
	overlay.Size = UDim2.new(1, 0, 1, 0)
	overlay.BackgroundColor3 = Color3.fromRGB(28, 16, 46)
	overlay.BackgroundTransparency = 1
	overlay.BorderSizePixel = 0
	overlay.Parent = introGui

	local bgGrad = Instance.new("UIGradient")
	bgGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.0, Color3.fromRGB(22, 13, 38)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(68, 26, 78)),
		ColorSequenceKeypoint.new(1.0, Color3.fromRGB(32, 16, 54))
	})
	bgGrad.Rotation = 135
	bgGrad.Parent = overlay

	-- Центральный контейнер с запасом места (ничего не обрезается)
	local centerHolder = Instance.new("Frame")
	centerHolder.Size = UDim2.new(0, 260, 0, 240)
	centerHolder.Position = UDim2.new(0.5, -130, 0.5, -120)
	centerHolder.BackgroundTransparency = 1
	centerHolder.Parent = overlay

	-- Контейнер кольца (136x136 с запасом отступов внутри 160x160)
	local ringWrapper = Instance.new("Frame")
	ringWrapper.Size = UDim2.new(0, 160, 0, 160)
	ringWrapper.Position = UDim2.new(0.5, -80, 0, 0)
	ringWrapper.BackgroundTransparency = 1
	ringWrapper.Parent = centerHolder

	local ringTrack = Instance.new("Frame")
	ringTrack.Size = UDim2.new(0, 132, 0, 132)
	ringTrack.Position = UDim2.new(0.5, -66, 0.5, -66)
	ringTrack.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ringTrack.BackgroundTransparency = 0.96
	ringTrack.ZIndex = 2
	ringTrack.Parent = ringWrapper
	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(1, 0)
	trackCorner.Parent = ringTrack

	local trackStroke = Instance.new("UIStroke")
	trackStroke.Thickness = 4
	trackStroke.Color = Color3.fromRGB(185, 115, 255)
	trackStroke.Transparency = 1
	trackStroke.Parent = ringTrack

	-- Белая иконка лапки (Asset ID + векторная подстраховка)
	local pawImage = Instance.new("ImageLabel")
	pawImage.Size = UDim2.new(0, 62, 0, 62)
	pawImage.Position = UDim2.new(0.5, -31, 0.5, -31)
	pawImage.BackgroundTransparency = 1
	pawImage.Image = "rbxassetid://11422142913"
	pawImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
	pawImage.ImageTransparency = 1
	pawImage.ScaleType = Enum.ScaleType.Fit
	pawImage.ZIndex = 5
	pawImage.Parent = ringWrapper

	-- Векторная белая лапка (на случай если ID в плейсе недоступен)
	local vectorPaw = Instance.new("Frame")
	vectorPaw.Size = UDim2.new(0, 56, 0, 56)
	vectorPaw.Position = UDim2.new(0.5, -28, 0.5, -28)
	vectorPaw.BackgroundTransparency = 1
	vectorPaw.ZIndex = 4
	vectorPaw.Parent = ringWrapper

	local pawParts = {}
	local function addPad(w, h, x, y, rot)
		local p = Instance.new("Frame")
		p.Size = UDim2.new(0, w, 0, h)
		p.Position = UDim2.new(0.5, x, 0.5, y)
		p.AnchorPoint = Vector2.new(0.5, 0.5)
		p.Rotation = rot or 0
		p.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		p.BackgroundTransparency = 1
		p.BorderSizePixel = 0
		p.ZIndex = 4
		p.Parent = vectorPaw
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(1, 0)
		c.Parent = p
		table.insert(pawParts, p)
	end
	addPad(26, 20, 0, 10, 0)
	addPad(10, 14, -18, -4, -22)
	addPad(11, 15, -7, -14, -8)
	addPad(11, 15, 7, -14, 8)
	addPad(10, 14, 18, -4, 22)

	-- Плавный прогресс-круг без обрезания границ
	local function makeHalfArc(isRight)
		local clip = Instance.new("Frame")
		clip.Size = UDim2.new(0, 80, 0, 160)
		clip.Position = isRight and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0.5, -80, 0, 0)
		clip.BackgroundTransparency = 1
		clip.ClipsDescendants = true
		clip.ZIndex = 6
		clip.Parent = ringWrapper

		local circle = Instance.new("Frame")
		circle.Size = UDim2.new(0, 132, 0, 132)
		circle.Position = isRight and UDim2.new(0, -66, 0.5, -66) or UDim2.new(0, 14, 0.5, -66)
		circle.BackgroundTransparency = 1
		circle.Parent = clip
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(1, 0)
		c.Parent = circle

		local st = Instance.new("UIStroke")
		st.Thickness = 4.5
		st.Color = Color3.fromRGB(255, 255, 255)
		st.Transparency = 0
		st.Parent = circle

		local g = Instance.new("UIGradient")
		g.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 140, 220)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1.0, Color3.fromRGB(185, 115, 255))
		})
		g.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.499, 0),
			NumberSequenceKeypoint.new(0.5, 1),
			NumberSequenceKeypoint.new(1, 1)
		})
		g.Rotation = isRight and 180 or 0
		g.Parent = st
		return g, st
	end

	local rGrad, rStroke = makeHalfArc(true)
	local lGrad, lStroke = makeHalfArc(false)

	-- Стильная надпись Meow Hub
	local titleLbl = Instance.new("TextLabel")
	titleLbl.Size = UDim2.new(1, 0, 0, 34)
	titleLbl.Position = UDim2.new(0, 0, 0, 168)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "Meow Hub"
	titleLbl.Font = Enum.Font.GothamBlack
	titleLbl.TextSize = 28
	titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLbl.TextTransparency = 1
	titleLbl.ZIndex = 6
	titleLbl.Parent = centerHolder

	local titleGrad = Instance.new("UIGradient")
	titleGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 150, 225)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 125, 255))
	})
	titleGrad.Parent = titleLbl

	local subLbl = Instance.new("TextLabel")
	subLbl.Size = UDim2.new(1, 0, 0, 18)
	subLbl.Position = UDim2.new(0, 0, 0, 204)
	subLbl.BackgroundTransparency = 1
	subLbl.Text = "by @el_catira"
	subLbl.Font = Enum.Font.GothamMedium
	subLbl.TextSize = 13
	subLbl.TextColor3 = Color3.fromRGB(205, 165, 235)
	subLbl.TextTransparency = 1
	subLbl.ZIndex = 6
	subLbl.Parent = centerHolder

	-- Запуск анимации появления
	TweenService:Create(overlay, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0.12}):Play()
	TweenService:Create(trackStroke, TweenInfo.new(0.4), {Transparency = 0.72}):Play()
	TweenService:Create(titleLbl, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
	TweenService:Create(subLbl, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0.15}):Play()

	if pawImage.IsLoaded then
		TweenService:Create(pawImage, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {ImageTransparency = 0}):Play()
	else
		for _, p in ipairs(pawParts) do
			TweenService:Create(p, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
		end
	end

	local startTime = os.clock()
	local conn
	conn = RunService.RenderStepped:Connect(function(dt)
		bgGrad.Rotation = (bgGrad.Rotation + 18 * dt) % 360
		local alpha = math.clamp((os.clock() - startTime) / 2.5, 0, 1)
		local eased = 1 - math.pow(1 - alpha, 3)
		local angle = eased * 360

		if angle <= 180 then
			rGrad.Rotation = 180 + angle
			lGrad.Rotation = 0
		else
			rGrad.Rotation = 360
			lGrad.Rotation = angle - 180
		end

		if alpha >= 1 then
			conn:Disconnect()
			local outInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			TweenService:Create(overlay, outInfo, {BackgroundTransparency = 1}):Play()
			TweenService:Create(trackStroke, outInfo, {Transparency = 1}):Play()
			TweenService:Create(rStroke, outInfo, {Transparency = 1}):Play()
			TweenService:Create(lStroke, outInfo, {Transparency = 1}):Play()
			TweenService:Create(pawImage, outInfo, {ImageTransparency = 1}):Play()
			TweenService:Create(titleLbl, outInfo, {TextTransparency = 1}):Play()
			TweenService:Create(subLbl, outInfo, {TextTransparency = 1}):Play()
			for _, p in ipairs(pawParts) do
				TweenService:Create(p, outInfo, {BackgroundTransparency = 1}):Play()
			end
			task.delay(0.42, function()
				if introGui then introGui:Destroy() end
			end)
		end
	end)
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("MeowHubUI") then
	playerGui.MeowHubUI:Destroy()
end
if playerGui:FindFirstChild("FruitTrackerUI") then
	playerGui.FruitTrackerUI:Destroy()
end
if playerGui:FindFirstChild("NeonColorGui") then
	playerGui.NeonColorGui:Destroy()
end
if playerGui:FindFirstChild("CombatTrackerHUD") then
	playerGui.CombatTrackerHUD:Destroy()
end
if playerGui:FindFirstChild("MeowESPStorage") then
	playerGui.MeowESPStorage:Destroy()
end
local coreGuiCheck = game:GetService("CoreGui")
if coreGuiCheck:FindFirstChild("CombatTrackerHUD") then
	coreGuiCheck.CombatTrackerHUD:Destroy()
end

local NEON = {
	Pink = Color3.fromRGB(255, 110, 200),
	Purple = Color3.fromRGB(165, 95, 255),
	SoftBlue = Color3.fromRGB(95, 180, 255)
}

local THEMES = {
	{Name = "Black", Bg = Color3.fromRGB(15, 14, 24), Panel = Color3.fromRGB(23, 21, 36), Text = Color3.fromRGB(246, 244, 255), Sub = Color3.fromRGB(155, 150, 185)},
	{Name = "White", Bg = Color3.fromRGB(240, 242, 248), Panel = Color3.fromRGB(224, 227, 238), Text = Color3.fromRGB(22, 22, 34), Sub = Color3.fromRGB(95, 100, 120)},
	{Name = "Purple", Bg = Color3.fromRGB(32, 18, 54), Panel = Color3.fromRGB(45, 26, 74), Text = Color3.fromRGB(248, 242, 255), Sub = Color3.fromRGB(185, 165, 215)},
	{Name = "Pink", Bg = Color3.fromRGB(48, 18, 40), Panel = Color3.fromRGB(66, 26, 56), Text = Color3.fromRGB(255, 242, 250), Sub = Color3.fromRGB(215, 165, 195)},
	{Name = "Red", Bg = Color3.fromRGB(46, 16, 22), Panel = Color3.fromRGB(64, 23, 32), Text = Color3.fromRGB(255, 242, 244), Sub = Color3.fromRGB(215, 165, 172)}
}

local currentOpacity = 0.96
local currentScale = 1.0
local currentTheme = THEMES[1]

local TWEEN_SMOOTH = TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TWEEN_TAB = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
local TWEEN_FAST = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MeowHubUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local function addCorner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 14)
	c.Parent = parent
	return c
end

local bgElements, panelElements, textElements, subTextElements = {}, {}, {}, {}

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 600, 0, 400)
mainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
mainFrame.BackgroundColor3 = currentTheme.Bg
mainFrame.BackgroundTransparency = 1 - currentOpacity
mainFrame.ClipsDescendants = false
mainFrame.Parent = screenGui
addCorner(mainFrame, 18)
table.insert(bgElements, mainFrame)

local uiScale = Instance.new("UIScale")
uiScale.Scale = currentScale
uiScale.Parent = mainFrame

local neonStroke = Instance.new("UIStroke")
neonStroke.Thickness = 2
neonStroke.Color = Color3.fromRGB(255, 255, 255)
neonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
neonStroke.Parent = mainFrame

local strokeGradient = Instance.new("UIGradient")
strokeGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, NEON.Pink),
	ColorSequenceKeypoint.new(0.35, NEON.Purple),
	ColorSequenceKeypoint.new(0.70, NEON.SoftBlue),
	ColorSequenceKeypoint.new(1.00, NEON.Pink)
})
strokeGradient.Parent = neonStroke

RunService.RenderStepped:Connect(function(dt)
	if mainFrame.Visible then
		strokeGradient.Rotation = (strokeGradient.Rotation + 90 * dt) % 360
	end
end)

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 56)
topBar.BackgroundColor3 = currentTheme.Panel
topBar.BackgroundTransparency = 1 - (currentOpacity * 0.7)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame 
addCorner(topBar, 18)
table.insert(panelElements, topBar)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 200, 0, 26)
titleLabel.Position = UDim2.new(0, 20, 0, 7)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "MeowHub"
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 21
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local titleGrad = Instance.new("UIGradient")
titleGrad.Color = strokeGradient.Color
titleGrad.Parent = titleLabel

local authorContainer = Instance.new("Frame")
authorContainer.Size = UDim2.new(0, 200, 0, 16)
authorContainer.Position = UDim2.new(0, 21, 0, 33)
authorContainer.BackgroundTransparency = 1
authorContainer.Parent = topBar

local authorLayout = Instance.new("UIListLayout")
authorLayout.FillDirection = Enum.FillDirection.Horizontal
authorLayout.SortOrder = Enum.SortOrder.LayoutOrder
authorLayout.Parent = authorContainer

local authorString = "By @el_catira"
local letterLabels = {}
for i = 1, #authorString do
	local char = string.sub(authorString, i, i)
	local lbl = Instance.new("TextLabel")
	lbl.LayoutOrder = i
	lbl.BackgroundTransparency = 1
	lbl.Text = char
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 12
	lbl.TextColor3 = currentTheme.Sub
	lbl.Size = UDim2.new(0, char == " " and 4 or 7, 1, 0)
	lbl.Parent = authorContainer
	table.insert(letterLabels, lbl)
	table.insert(subTextElements, lbl)
end

task.spawn(function()
	local info = TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	while screenGui.Parent do
		task.wait(2.2)
		for _, lbl in ipairs(letterLabels) do
			TweenService:Create(lbl, info, {TextTransparency = 1}):Play()
			task.wait(0.08)
		end
		task.wait(0.9)
		for _, lbl in ipairs(letterLabels) do
			TweenService:Create(lbl, info, {TextTransparency = 0}):Play()
			task.wait(0.08)
		end
	end
end)

local keyHint = Instance.new("TextLabel")
keyHint.Size = UDim2.new(0, 180, 1, 0)
keyHint.Position = UDim2.new(1, -198, 0, 0)
keyHint.BackgroundTransparency = 1
keyHint.Text = "[INSERT] Toggle HUD"
keyHint.Font = Enum.Font.GothamMedium
keyHint.TextSize = 12
keyHint.TextColor3 = currentTheme.Sub
keyHint.TextXAlignment = Enum.TextXAlignment.Right
keyHint.Parent = topBar
table.insert(subTextElements, keyHint)

local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, 0, 0, 1)
topLine.Position = UDim2.new(0, 0, 1, 0)
topLine.BackgroundColor3 = NEON.Purple
topLine.BackgroundTransparency = 0.65
topLine.BorderSizePixel = 0
topLine.Parent = topBar

local dragging, dragStart, startPos
topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
	end
end)
topBar.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 155, 1, -72)
sidebar.Position = UDim2.new(0, 12, 0, 64)
sidebar.BackgroundColor3 = currentTheme.Panel
sidebar.BackgroundTransparency = 1 - (currentOpacity * 0.7)
sidebar.Parent = mainFrame
addCorner(sidebar, 14)
table.insert(panelElements, sidebar)

local activePill = Instance.new("Frame")
activePill.Size = UDim2.new(1, -16, 0, 40)
activePill.Position = UDim2.new(0, 8, 0, 10)
activePill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
activePill.BackgroundTransparency = 0.85
activePill.ZIndex = 1
activePill.Parent = sidebar
addCorner(activePill, 10)

local pillGrad = Instance.new("UIGradient")
pillGrad.Color = strokeGradient.Color
pillGrad.Parent = activePill

local pillStroke = Instance.new("UIStroke")
pillStroke.Thickness = 1.2
pillStroke.Color = Color3.fromRGB(255, 255, 255)
pillStroke.Transparency = 0.25
pillStroke.Parent = activePill

local pillStrokeGrad = Instance.new("UIGradient")
pillStrokeGrad.Color = strokeGradient.Color
pillStrokeGrad.Parent = pillStroke

local glowDot = Instance.new("Frame")
glowDot.Size = UDim2.new(0, 4, 0, 20)
glowDot.Position = UDim2.new(0, 5, 0.5, -10)
glowDot.BackgroundColor3 = NEON.Pink
glowDot.BorderSizePixel = 0
glowDot.Parent = activePill
addCorner(glowDot, 4)

local tabsHolder = Instance.new("Frame")
tabsHolder.Size = UDim2.new(1, 0, 1, 0)
tabsHolder.BackgroundTransparency = 1
tabsHolder.ZIndex = 2
tabsHolder.Parent = sidebar

local pagesContainer = Instance.new("Frame")
pagesContainer.Size = UDim2.new(1, -186, 1, -72)
pagesContainer.Position = UDim2.new(0, 175, 0, 64)
pagesContainer.BackgroundColor3 = currentTheme.Panel
pagesContainer.BackgroundTransparency = 1 - (currentOpacity * 0.7)
pagesContainer.ClipsDescendants = true
pagesContainer.Parent = mainFrame
addCorner(pagesContainer, 14)
table.insert(panelElements, pagesContainer)

local tabNames = {"Main", "Player", "Visuals", "Random", "Misc", "Settings"}
local tabButtons, pages = {}, {}
local currentTab = 1

local function switchTab(index)
	currentTab = index
	TweenService:Create(activePill, TWEEN_TAB, {Position = UDim2.new(0, 8, 0, tabButtons[index].Position.Y.Offset)}):Play()
	for i = 1, #tabNames do
		local btn, page = tabButtons[i], pages[i]
		if i == index then
			TweenService:Create(btn, TWEEN_FAST, {TextColor3 = currentTheme.Text}):Play()
			page.Visible = true
			page.Position = UDim2.new(0, 18, 0, 0)
			TweenService:Create(page, TWEEN_SMOOTH, {Position = UDim2.new(0, 0, 0, 0)}):Play()
		else
TweenService:Create(btn, TWEEN_FAST, {TextColor3 = currentTheme.Sub}):Play()
page.Visible = false
end
end
end
for i, name in ipairs(tabNames) do
local yOffset = 10 + (i - 1) * 46
local tabBtn = Instance.new("TextButton")
tabBtn.Size = UDim2.new(1, -16, 0, 40)
tabBtn.Position = UDim2.new(0, 8, 0, yOffset)
tabBtn.BackgroundTransparency = 1
tabBtn.Text = "    " .. name
tabBtn.Font = Enum.Font.GothamSemibold
tabBtn.TextSize = 13.5
tabBtn.TextColor3 = currentTheme.Sub
tabBtn.TextXAlignment = Enum.TextXAlignment.Left
tabBtn.ZIndex = 3
tabBtn.Parent = tabsHolder
tabBtn.MouseEnter:Connect(function()
if currentTab ~= i then
TweenService:Create(tabBtn, TWEEN_FAST, {TextColor3 = currentTheme.Text, Position = UDim2.new(0, 12, 0, yOffset)}):Play()
end
end)
tabBtn.MouseLeave:Connect(function()
TweenService:Create(tabBtn, TWEEN_FAST, {TextColor3 = (currentTab == i) and currentTheme.Text or currentTheme.Sub, Position = UDim2.new(0, 8, 0, yOffset)}):Play()
end)
tabBtn.MouseButton1Click:Connect(function()
TweenService:Create(tabBtn, TWEEN_FAST, {Position = UDim2.new(0, 8, 0, yOffset)}):Play()
switchTab(i)
end)
local page = Instance.new("ScrollingFrame")
page.Name = "Page_" .. name
page.Size = UDim2.new(1, 0, 1, 0)
page.BackgroundTransparency = 1
page.BorderSizePixel = 0
page.ScrollBarThickness = 3
page.ScrollBarImageColor3 = NEON.Purple
page.Visible = false
page.Parent = pagesContainer
local pad = Instance.new("UIPadding")
pad.PaddingTop, pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 14), UDim.new(0, 14), UDim.new(0, 14)
pad.Parent = page
local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 10)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = page
if i == 4 then
local emptyLbl = Instance.new("TextLabel")
emptyLbl.Size = UDim2.new(1, 0, 0, 26)
emptyLbl.BackgroundTransparency = 1
emptyLbl.Text = name .. " Page (Empty)"
emptyLbl.Font = Enum.Font.Gotham
emptyLbl.TextSize = 13
emptyLbl.TextColor3 = currentTheme.Sub
emptyLbl.TextXAlignment = Enum.TextXAlignment.Left
emptyLbl.Parent = page
table.insert(subTextElements, emptyLbl)
end
tabButtons[i] = tabBtn
pages[i] = page
end
local mainPage = pages[1]
local playerPage = pages[2]
local visualsPage = pages[3]
local miscPage = pages[5]
local settingsPage = pages[6]
local function applyVisualSettings()
TweenService:Create(mainFrame, TWEEN_FAST, {
BackgroundColor3 = currentTheme.Bg,
BackgroundTransparency = 1 - currentOpacity
}):Play()
for _, p in ipairs(panelElements) do
TweenService:Create(p, TWEEN_FAST, {
BackgroundColor3 = currentTheme.Panel,
BackgroundTransparency = 1 - (currentOpacity * 0.72)
}):Play()
end
for _, t in ipairs(textElements) do
TweenService:Create(t, TWEEN_FAST, {TextColor3 = currentTheme.Text}):Play()
end
for _, s in ipairs(subTextElements) do
TweenService:Create(s, TWEEN_FAST, {TextColor3 = currentTheme.Sub}):Play()
end
for i, btn in ipairs(tabButtons) do
btn.TextColor3 = (i == currentTab) and currentTheme.Text or currentTheme.Sub
end
end
local function createToggle(parentPage, title, defaultState, callback)
local state = defaultState or false
local card = Instance.new("Frame")
card.Size = UDim2.new(1, 0, 0, 46)
card.BackgroundColor3 = currentTheme.Panel
card.BackgroundTransparency = 0.35
card.Parent = parentPage
addCorner(card, 12)
table.insert(panelElements, card)
local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(0.7, 0, 1, 0)
titleLbl.Position = UDim2.new(0, 14, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = title
titleLbl.Font = Enum.Font.GothamSemibold
titleLbl.TextSize = 13
titleLbl.TextColor3 = currentTheme.Text
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Parent = card
table.insert(textElements, titleLbl)
local switchBg = Instance.new("TextButton")
switchBg.Size = UDim2.new(0, 44, 0, 24)
switchBg.Position = UDim2.new(1, -58, 0.5, -12)
switchBg.BackgroundColor3 = state and NEON.Purple or Color3.fromRGB(10, 10, 18)
switchBg.BackgroundTransparency = state and 0.1 or 0.35
switchBg.Text = ""
switchBg.AutoButtonColor = false
switchBg.Parent = card
addCorner(switchBg, 12)
local knob = Instance.new("Frame")
knob.Size = UDim2.new(0, 18, 0, 18)
knob.Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
knob.Parent = switchBg
addCorner(knob, 9)
local function setVisual(newState)
state = newState
TweenService:Create(switchBg, TWEEN_FAST, {
BackgroundColor3 = state and NEON.Purple or Color3.fromRGB(10, 10, 18),
BackgroundTransparency = state and 0.1 or 0.35
}):Play()
TweenService:Create(knob, TWEEN_FAST, {
Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
}):Play()
end
switchBg.MouseButton1Click:Connect(function()
setVisual(not state)
callback(state)
end)
return setVisual
end
local function createSlider(parentPage, title, minVal, maxVal, defaultVal, suffix, callback)
local card = Instance.new("Frame")
card.Size = UDim2.new(1, 0, 0, 62)
card.BackgroundColor3 = currentTheme.Panel
card.BackgroundTransparency = 0.35
card.Parent = parentPage
addCorner(card, 12)
table.insert(panelElements, card)
local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(0.65, 0, 0, 24)
titleLbl.Position = UDim2.new(0, 14, 0, 8)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = title
titleLbl.Font = Enum.Font.GothamSemibold
titleLbl.TextSize = 13
titleLbl.TextColor3 = currentTheme.Text
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Parent = card
table.insert(textElements, titleLbl)
local valLbl = Instance.new("TextLabel")
valLbl.Size = UDim2.new(0.3, 0, 0, 24)
valLbl.Position = UDim2.new(0.68, -14, 0, 8)
valLbl.BackgroundTransparency = 1
valLbl.Text = tostring(defaultVal) .. suffix
valLbl.Font = Enum.Font.GothamBold
valLbl.TextSize = 13
valLbl.TextColor3 = NEON.Pink
valLbl.TextXAlignment = Enum.TextXAlignment.Right
valLbl.Parent = card
local track = Instance.new("TextButton")
track.Size = UDim2.new(1, -28, 0, 8)
track.Position = UDim2.new(0, 14, 0, 40)
track.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
track.BackgroundTransparency = 0.35
track.Text = ""
track.AutoButtonColor = false
track.Parent = card
addCorner(track, 6)
local initPercent = (defaultVal - minVal) / (maxVal - minVal)
local fill = Instance.new("Frame")
fill.Size = UDim2.new(initPercent, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fill.BorderSizePixel = 0
fill.Parent = track
addCorner(fill, 6)
local fillGrad = Instance.new("UIGradient")
fillGrad.Color = strokeGradient.Color
fillGrad.Parent = fill
local knob = Instance.new("Frame")
knob.Size = UDim2.new(0, 16, 0, 16)
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.Position = UDim2.new(initPercent, 0, 0.5, 0)
knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
knob.Parent = track
addCorner(knob, 10)
local sliding = false
local function updateSlider(inputX)
local relX = math.clamp((inputX - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
local value = math.floor(minVal + (maxVal - minVal) * relX + 0.5)
local snappedRel = (value - minVal) / (maxVal - minVal)
fill.Size = UDim2.new(snappedRel, 0, 1, 0)
knob.Position = UDim2.new(snappedRel, 0, 0.5, 0)
valLbl.Text = tostring(value) .. suffix
callback(value)
end
track.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
sliding = true
updateSlider(input.Position.X)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
sliding = false
end
end)
UserInputService.InputChanged:Connect(function(input)
if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then
updateSlider(input.Position.X)
end
end)
end
-- MAIN PAGE: AIMLOCK
local aimEnabled = false
local AIM_KEY = Enum.UserInputType.MouseButton2
local MAX_DISTANCE = 600
local FOV = 40
local isAiming = false
local lockedPart = nil
local renderName = "AimLock"
local function getLowerTorso(char)
if not char then return nil end
return char:FindFirstChild("LowerTorso")
or char:FindFirstChild("Torso")
or char:FindFirstChild("HumanoidRootPart")
end
local function isAlive(char)
local hum = char and char:FindFirstChildOfClass("Humanoid")
return hum and hum.Health > 0
end
local function isEnemy(model)
if not model:IsA("Model") then return false end
if Players:GetPlayerFromCharacter(model) then return false end
if not model:FindFirstChildOfClass("Humanoid") then return false end
local name = model.Name:lower()
if name:find("enemy") or name:find("bot") or name:find("npc") then
return true
end
if model.Parent and (model.Parent.Name == "Enemies" or model.Parent.Name == "Bots" or model.Parent.Name == "Enemy") then
return true
end
return false
end
local function findClosestTarget()
local closest = nil
local closestAngle = FOV
local camCF = Camera.CFrame
local camPos = camCF.Position
local look = camCF.LookVector
local function check(char)
if not isAlive(char) then return end
local part = getLowerTorso(char)
if not part then return end
local offset = part.Position - camPos
local dist = offset.Magnitude
if dist > MAX_DISTANCE or dist < 1 then return end
local angle = math.deg(math.acos(math.clamp(look:Dot(offset.Unit), -1, 1)))
if angle < closestAngle then
closestAngle = angle
closest = part
end
end
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= player and plr.Character then
check(plr.Character)
end
end
for _, obj in ipairs(Workspace:GetDescendants()) do
if obj:IsA("Model") and isEnemy(obj) then
check(obj)
end
end
return closest
end
local function stopAim()
if not isAiming then return end
isAiming = false
lockedPart = nil
pcall(function()
RunService:UnbindFromRenderStep(renderName)
end)
end
local function startAim()
if not aimEnabled or isAiming then return end
lockedPart = findClosestTarget()
if not lockedPart then return end
isAiming = true
RunService:BindToRenderStep(renderName, Enum.RenderPriority.Camera.Value + 5, function()
if not aimEnabled or not isAiming or not lockedPart or not lockedPart.Parent then
stopAim()
return
end
local targetPos = lockedPart.Position - Vector3.new(0, 0.4, 0)
Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetPos)
end)
end
UserInputService.InputBegan:Connect(function(input, gp)
if gp then return end
if input.UserInputType == AIM_KEY and aimEnabled then
startAim()
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == AIM_KEY then
stopAim()
end
end)
player.CharacterAdded:Connect(stopAim)
createToggle(mainPage, "AimLock (RMB)", false, function(state)
aimEnabled = state
if not state then
stopAim()
end
end)
createSlider(mainPage, "Aim FOV", 10, 180, 40, "°", function(val)
FOV = val
end)
createSlider(mainPage, "Aim Max Distance", 50, 2000, 600, "m", function(val)
MAX_DISTANCE = val
end)
-- MAIN PAGE: FRUIT TRACKER
local fruitTrackerEnabled = false
local STUDS_PER_METER = 3.57
local ARROW_RADIUS = 115
local NOTIF_DURATION = 25
local DESPAWN_NOTIF_DURATION = 6
local SOUND_VOLUME = 0.6
local PICKUP_ESP_DURATION = 6
local GLOW_START_METERS = 250
local GLOW_MAX_METERS = 8
local MAX_BRIGHTNESS_PERCENT = 0.75
local RARITY_CONFIG = {
Common = {
label = "ОБЫЧНЫЙ",
main = Color3.fromRGB(210, 215, 225),
glow = Color3.fromRGB(150, 160, 175)
},
Uncommon = {
label = "НЕОБЫЧНЫЙ",
main = Color3.fromRGB(85, 185, 255),
glow = Color3.fromRGB(30, 130, 230)
},
Rare = {
label = "РЕДКИЙ",
main = Color3.fromRGB(185, 110, 255),
glow = Color3.fromRGB(130, 50, 220)
},
Legendary = {
label = "ЛЕГЕНДАРНЫЙ",
main = Color3.fromRGB(255, 85, 195),
glow = Color3.fromRGB(220, 30, 145)
},
Mythical = {
label = "МИФИЧЕСКИЙ",
main = Color3.fromRGB(255, 65, 65),
glow = Color3.fromRGB(220, 15, 15)
}
}
local HIGH_RARITIES = {
Rare = true,
Legendary = true,
Mythical = true
}
local SAVE_ALERT_RARITIES = {
Legendary = true,
Mythical = true
}
local TARGET_FRUITS = {
["Rocket Fruit"] = "Common", ["Spin Fruit"] = "Common", ["Blade Fruit"] = "Common",
["Spring Fruit"] = "Common", ["Bomb Fruit"] = "Common", ["Smoke Fruit"] = "Common",
["Spike Fruit"] = "Common",
["Flame Fruit"] = "Uncommon", ["Ice Fruit"] = "Uncommon", ["Sand Fruit"] = "Uncommon",
["Dark Fruit"] = "Uncommon", ["Eagle Fruit"] = "Uncommon", ["Diamond Fruit"] = "Uncommon",
["Light Fruit"] = "Rare", ["Rubber Fruit"] = "Rare", ["Ghost Fruit"] = "Rare",
["Magma Fruit"] = "Rare",
["Quake Fruit"] = "Legendary", ["Buddha Fruit"] = "Legendary", ["Love Fruit"] = "Legendary",
["Creation Fruit"] = "Legendary", ["Spider Fruit"] = "Legendary", ["Sound Fruit"] = "Legendary",
["Phoenix Fruit"] = "Legendary", ["Portal Fruit"] = "Legendary", ["Lightning Fruit"] = "Legendary",
["Pain Fruit"] = "Legendary", ["Blizzard Fruit"] = "Legendary",
["Gravity Fruit"] = "Mythical", ["Mammoth Fruit"] = "Mythical", ["T-Rex Fruit"] = "Mythical",
["Dough Fruit"] = "Mythical", ["Shadow Fruit"] = "Mythical", ["Venom Fruit"] = "Mythical",
["Gas Fruit"] = "Mythical", ["Spirit Fruit"] = "Mythical", ["Tiger Fruit"] = "Mythical",
["Yeti Fruit"] = "Mythical", ["Magnet Fruit"] = "Mythical", ["Kitsune Fruit"] = "Mythical",
["Control Fruit"] = "Mythical", ["Dragon Fruit"] = "Mythical"
}
local trackedObjects = {}
local lastSaveAlertTime = 0
local historyCount = 0
local function getNeonGradientColor(t)
local blue = Color3.fromRGB(65, 145, 255)
local purple = Color3.fromRGB(175, 75, 255)
local pink = Color3.fromRGB(255, 75, 195)
local phase = (t * 0.65) % 3
if phase < 1 then
return blue:Lerp(purple, phase)
elseif phase < 2 then
return purple:Lerp(pink, phase - 1)
else
return pink:Lerp(blue, phase - 2)
end
end
local startupSound = Instance.new("Sound")
startupSound.Name = "TrackerStartupSound"
startupSound.SoundId = "rbxassetid://6895079853"
startupSound.Volume = SOUND_VOLUME
startupSound.Parent = SoundService
local chimeSound = Instance.new("Sound")
chimeSound.Name = "FruitSpawnChime"
chimeSound.SoundId = "rbxassetid://4590662766"
chimeSound.Volume = SOUND_VOLUME
chimeSound.Parent = SoundService
local urgentAlertSound = Instance.new("Sound")
urgentAlertSound.Name = "UrgentSaveAlertSound"
urgentAlertSound.SoundId = "rbxassetid://9125402735"
urgentAlertSound.PlaybackSpeed = 1.15
urgentAlertSound.Volume = SOUND_VOLUME
urgentAlertSound.Parent = SoundService
local function playSpawnSound(rarityKey)
if not fruitTrackerEnabled then return end
if rarityKey == "Mythical" then
chimeSound.PlaybackSpeed = 1.12
elseif rarityKey == "Legendary" then
chimeSound.PlaybackSpeed = 1.05
else
chimeSound.PlaybackSpeed = 0.98
end
SoundService:PlayLocalSound(chimeSound)
end
local trackerGui = Instance.new("ScreenGui")
trackerGui.Name = "FruitTrackerUI"
trackerGui.ResetOnSpawn = false
trackerGui.IgnoreGuiInset = true
trackerGui.Enabled = false
trackerGui.Parent = playerGui
local notifContainer = Instance.new("Frame")
notifContainer.Name = "NotifContainer"
notifContainer.Size = UDim2.new(0, 340, 1, -40)
notifContainer.Position = UDim2.new(1, -360, 0, 20)
notifContainer.BackgroundTransparency = 1
notifContainer.Parent = trackerGui
local notifLayout = Instance.new("UIListLayout")
notifLayout.Padding = UDim.new(0, 8)
notifLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
notifLayout.SortOrder = Enum.SortOrder.LayoutOrder
notifLayout.Parent = notifContainer
local function showNotification(fruitName, rarityKey, headerText, duration, customAccent, showAuthorTag)
if not fruitTrackerEnabled then return end
local rarityData = RARITY_CONFIG[rarityKey] or RARITY_CONFIG.Common
local accentColor = customAccent or rarityData.main
local slot = Instance.new("Frame")
slot.Size = UDim2.new(1, 0, 0, 68)
slot.BackgroundTransparency = 1
slot.Parent = notifContainer
local card = Instance.new("Frame")
card.Size = UDim2.new(1, 0, 1, 0)
card.Position = UDim2.new(1, 60, 0, 0)
card.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
card.BackgroundTransparency = 0.08
card.BorderSizePixel = 0
card.Parent = slot
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = card
local stroke = Instance.new("UIStroke")
stroke.Color = accentColor
stroke.Thickness = 1.6
stroke.Transparency = 0.2
stroke.Parent = card
local accent = Instance.new("Frame")
accent.Size = UDim2.new(0, 5, 0.72, 0)
accent.Position = UDim2.new(0, 10, 0.14, 0)
accent.BackgroundColor3 = accentColor
accent.BorderSizePixel = 0
accent.Parent = card
local accentCorner = Instance.new("UICorner")
accentCorner.CornerRadius = UDim.new(1, 0)
accentCorner.Parent = accent
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -30, 0, 20)
title.Position = UDim2.new(0, 24, 0, 10)
title.BackgroundTransparency = 1
title.Text = string.format("%s • %s", headerText or "НА КАРТЕ ПОЯВИЛСЯ", rarityData.label)
title.TextColor3 = accentColor
title.Font = Enum.Font.GothamBold
title.TextSize = 11
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = card
local body = Instance.new("TextLabel")
body.Size = UDim2.new(1, -110, 0, 28)
body.Position = UDim2.new(0, 24, 0, 32)
body.BackgroundTransparency = 1
body.Text = fruitName
body.TextColor3 = Color3.fromRGB(255, 255, 255)
body.Font = Enum.Font.GothamBold
body.TextSize = 18
body.TextXAlignment = Enum.TextXAlignment.Left
body.Parent = card
if showAuthorTag then
local authorBadge = Instance.new("TextLabel")
authorBadge.Size = UDim2.new(0, 95, 0, 18)
authorBadge.Position = UDim2.new(1, -12, 1, -8)
authorBadge.AnchorPoint = Vector2.new(1, 1)
authorBadge.BackgroundTransparency = 1
authorBadge.Text = "by el_catira"
authorBadge.TextColor3 = Color3.fromRGB(175, 135, 225)
authorBadge.Font = Enum.Font.GothamMedium
authorBadge.TextSize = 11
authorBadge.TextXAlignment = Enum.TextXAlignment.Right
authorBadge.Parent = card
end
TweenService:Create(card, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) }):Play()
task.delay(duration, function()
if not card or not card.Parent then return end
local tweenOut = TweenService:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(1, 60, 0, 0) })
tweenOut:Play()
tweenOut.Completed:Wait()
if slot then slot:Destroy() end
end)
end
local function createNeonArrow(rarityData)
local anchor = Instance.new("Frame")
anchor.Size = UDim2.new(0, 40, 0, 40)
anchor.AnchorPoint = Vector2.new(0.5, 0.5)
anchor.BackgroundTransparency = 1
anchor.Parent = trackerGui
local rotator = Instance.new("Frame")
rotator.Size = UDim2.new(1, 0, 1, 0)
rotator.BackgroundTransparency = 1
rotator.Parent = anchor
local pointer = Instance.new("TextLabel")
pointer.Size = UDim2.new(1, 0, 0, 20)
pointer.Position = UDim2.new(0, 0, 0, -4)
pointer.BackgroundTransparency = 1
pointer.Text = "▲"
pointer.TextColor3 = rarityData.main
pointer.TextStrokeTransparency = 0.2
pointer.Font = Enum.Font.GothamBlack
pointer.TextSize = 16
pointer.Parent = rotator
local distLabel = Instance.new("TextLabel")
distLabel.Size = UDim2.new(0, 60, 0, 16)
distLabel.Position = UDim2.new(0.5, 0, 1, 2)
distLabel.AnchorPoint = Vector2.new(0.5, 0)
distLabel.BackgroundTransparency = 1
distLabel.Text = "0м"
distLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
distLabel.TextStrokeTransparency = 0.2
distLabel.Font = Enum.Font.GothamBold
distLabel.TextSize = 11
distLabel.Parent = anchor
return anchor, rotator, distLabel
end
local historyCard = Instance.new("Frame")
historyCard.Size = UDim2.new(1, 0, 0, 150)
historyCard.BackgroundColor3 = currentTheme.Panel
historyCard.BackgroundTransparency = 0.35
historyCard.Parent = mainPage
addCorner(historyCard, 12)
table.insert(panelElements, historyCard)
local historyTitle = Instance.new("TextLabel")
historyTitle.Size = UDim2.new(1, -28, 0, 24)
historyTitle.Position = UDim2.new(0, 14, 0, 8)
historyTitle.BackgroundTransparency = 1
historyTitle.Text = "Fruit Spawn History"
historyTitle.Font = Enum.Font.GothamSemibold
historyTitle.TextSize = 13
historyTitle.TextColor3 = currentTheme.Text
historyTitle.TextXAlignment = Enum.TextXAlignment.Left
historyTitle.Parent = historyCard
table.insert(textElements, historyTitle)
local historyScroll = Instance.new("ScrollingFrame")
historyScroll.Size = UDim2.new(1, -28, 1, -42)
historyScroll.Position = UDim2.new(0, 14, 0, 34)
historyScroll.BackgroundTransparency = 1
historyScroll.BorderSizePixel = 0
historyScroll.ScrollBarThickness = 3
historyScroll.ScrollBarImageColor3 = NEON.Purple
historyScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
historyScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
historyScroll.Parent = historyCard
local historyLayout = Instance.new("UIListLayout")
historyLayout.Padding = UDim.new(0, 4)
historyLayout.SortOrder = Enum.SortOrder.LayoutOrder
historyLayout.Parent = historyScroll
local emptyHistoryLabel = Instance.new("TextLabel")
emptyHistoryLabel.Size = UDim2.new(1, 0, 0, 24)
emptyHistoryLabel.BackgroundTransparency = 1
emptyHistoryLabel.Text = "Пока ничего не заспавнилось..."
emptyHistoryLabel.TextColor3 = currentTheme.Sub
emptyHistoryLabel.Font = Enum.Font.GothamMedium
emptyHistoryLabel.TextSize = 11
emptyHistoryLabel.TextXAlignment = Enum.TextXAlignment.Left
emptyHistoryLabel.Parent = historyScroll
table.insert(subTextElements, emptyHistoryLabel)
local function addFruitToHistory(fruitName, rarityKey)
if emptyHistoryLabel and emptyHistoryLabel.Parent then
emptyHistoryLabel:Destroy()
end
historyCount += 1
local rarityData = RARITY_CONFIG[rarityKey] or RARITY_CONFIG.Common
local timeStr = os.date("%H:%M")
local row = Instance.new("Frame")
row.Size = UDim2.new(1, -6, 0, 22)
row.BackgroundColor3 = Color3.fromRGB(34, 24, 52)
row.BackgroundTransparency = 0.45
row.BorderSizePixel = 0
row.LayoutOrder = -historyCount
row.Parent = historyScroll
addCorner(row, 6)
local dot = Instance.new("Frame")
dot.Size = UDim2.new(0, 6, 0, 6)
dot.Position = UDim2.new(0, 8, 0.5, 0)
dot.AnchorPoint = Vector2.new(0, 0.5)
dot.BackgroundColor3 = rarityData.main
dot.BorderSizePixel = 0
dot.Parent = row
addCorner(dot, 3)
local nameText = Instance.new("TextLabel")
nameText.Size = UDim2.new(1, -62, 1, 0)
nameText.Position = UDim2.new(0, 20, 0, 0)
nameText.BackgroundTransparency = 1
nameText.Text = fruitName
nameText.TextColor3 = rarityData.main
nameText.Font = Enum.Font.GothamBold
nameText.TextSize = 11
nameText.TextXAlignment = Enum.TextXAlignment.Left
nameText.TextTruncate = Enum.TextTruncate.AtEnd
nameText.Parent = row
local timeText = Instance.new("TextLabel")
timeText.Size = UDim2.new(0, 38, 1, 0)
timeText.Position = UDim2.new(1, -6, 0, 0)
timeText.AnchorPoint = Vector2.new(1, 0)
timeText.BackgroundTransparency = 1
timeText.Text = timeStr
timeText.TextColor3 = Color3.fromRGB(165, 145, 195)
timeText.Font = Enum.Font.GothamMedium
timeText.TextSize = 10
timeText.TextXAlignment = Enum.TextXAlignment.Right
timeText.Parent = row
end
local function triggerPlayerSaveAlert(fruitName, rarityKey)
if not fruitTrackerEnabled or not SAVE_ALERT_RARITIES[rarityKey] then return end
if os.clock() - lastSaveAlertTime < 1.5 then return end
lastSaveAlertTime = os.clock()
SoundService:PlayLocalSound(urgentAlertSound)
showNotification(fruitName, rarityKey, "ЦЕННЫЙ ДРОП • СРОЧНО В СЕЙФ!", 8, Color3.fromRGB(255, 45, 55), false)
local character = player.Character
if not character then return end
local oldEsp = character:FindFirstChild("RarePickupRedESP")
if oldEsp then oldEsp:Destroy() end
local esp = Instance.new("Highlight")
esp.Name = "RarePickupRedESP"
esp.Adornee = character
esp.FillColor = Color3.fromRGB(255, 35, 50)
esp.OutlineColor = Color3.fromRGB(255, 130, 140)
esp.FillTransparency = 0.45
esp.OutlineTransparency = 0
esp.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
esp.Parent = character
task.spawn(function()
local pulseInfo = TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local pulseTween = TweenService:Create(esp, pulseInfo, {
FillTransparency = 0.68,
OutlineColor = Color3.fromRGB(255, 40, 55)
})
pulseTween:Play()
task.wait(PICKUP_ESP_DURATION - 1)
pulseTween:Cancel()
if esp and esp.Parent then
local fadeOut = TweenService:Create(esp, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
FillTransparency = 1,
OutlineTransparency = 1
})
fadeOut:Play()
fadeOut.Completed:Wait()
if esp then esp:Destroy() end
end
end)
end
local function bindInventoryListeners()
local backpack = player:FindFirstChildOfClass("Backpack")
if backpack then
backpack.ChildAdded:Connect(function(item)
local rarityKey = TARGET_FRUITS[item.Name]
if rarityKey and SAVE_ALERT_RARITIES[rarityKey] then
triggerPlayerSaveAlert(item.Name, rarityKey)
end
end)
end
local function onCharacterAdded(char)
char.ChildAdded:Connect(function(item)
local rarityKey = TARGET_FRUITS[item.Name]
if rarityKey and SAVE_ALERT_RARITIES[rarityKey] then
triggerPlayerSaveAlert(item.Name, rarityKey)
end
end)
end
if player.Character then
onCharacterAdded(player.Character)
end
player.CharacterAdded:Connect(onCharacterAdded)
end
bindInventoryListeners()
local function getTargetPart(target)
if target:IsA("BasePart") then
return target
elseif target:IsA("Model") then
return target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart", true)
end
return nil
end
local function cleanupTarget(target, notifyDespawn)
local data = trackedObjects[target]
if data then
if data.arrowAnchor then data.arrowAnchor:Destroy() end
if data.highlight then data.highlight:Destroy() end
if data.billboard then data.billboard:Destroy() end
if notifyDespawn and fruitTrackerEnabled and data.name and data.rarityKey then
local pickedByMe = false
local char = player.Character
local backpack = player:FindFirstChildOfClass("Backpack")
if (char and char:FindFirstChild(data.name)) or (backpack and backpack:FindFirstChild(data.name)) then
pickedByMe = true
elseif char and char:FindFirstChild("HumanoidRootPart") and data.lastPos then
local dist = (char.HumanoidRootPart.Position - data.lastPos).Magnitude / STUDS_PER_METER
if dist <= 8 then
pickedByMe = true
end
end
if pickedByMe and SAVE_ALERT_RARITIES[data.rarityKey] then
triggerPlayerSaveAlert(data.name, data.rarityKey)
else
showNotification(data.name, data.rarityKey, "ОБЪЕКТ ИСЧЕЗ С КАРТЫ", DESPAWN_NOTIF_DURATION, Color3.fromRGB(150, 155, 165), false)
end
end
trackedObjects[target] = nil
end
end
local function setupESP(target, isNewSpawn, shouldPlaySound)
if not fruitTrackerEnabled or trackedObjects[target] then return end
local rarityKey = TARGET_FRUITS[target.Name]
if target.Parent ~= Workspace or not rarityKey then return end
local rarityData = RARITY_CONFIG[rarityKey] or RARITY_CONFIG.Common
trackedObjects[target] = {
loading = true,
name = target.Name,
rarityKey = rarityKey
}
addFruitToHistory(target.Name, rarityKey)
if isNewSpawn then
if shouldPlaySound then
playSpawnSound(rarityKey)
end
showNotification(target.Name, rarityKey, "НА КАРТЕ ПОЯВИЛСЯ", NOTIF_DURATION, nil, true)
elseif HIGH_RARITIES[rarityKey] then
if shouldPlaySound then
playSpawnSound(rarityKey)
end
showNotification(target.Name, rarityKey, "УЖЕ ЕСТЬ НА КАРТЕ", NOTIF_DURATION, nil, true)
end
local adornee = getTargetPart(target)
local waitTime = 0
while not adornee and target.Parent == Workspace and waitTime < 10 do
task.wait(0.2)
waitTime += 0.2
adornee = getTargetPart(target)
end
if not fruitTrackerEnabled or not adornee or target.Parent ~= Workspace then
cleanupTarget(target, false)
return
end
local highlight = Instance.new("Highlight")
highlight.Name = "FruitHighlight"
highlight.Adornee = target
highlight.FillColor = rarityData.main
highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
highlight.FillTransparency = 0.75
highlight.OutlineTransparency = 0.35
highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
highlight.Parent = target
local billboard = Instance.new("BillboardGui")
billboard.Name = "FruitDistanceGui"
billboard.Adornee = adornee
billboard.Size = UDim2.new(0, 220, 0, 50)
billboard.StudsOffset = Vector3.new(0, 3, 0)
billboard.AlwaysOnTop = true
billboard.MaxDistance = math.huge
billboard.Parent = target
local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, 0, 1, 0)
textLabel.BackgroundTransparency = 1
textLabel.TextColor3 = rarityData.main
textLabel.TextStrokeTransparency = 0
textLabel.Font = Enum.Font.GothamBold
textLabel.TextSize = 14
textLabel.Text = target.Name
textLabel.Parent = billboard
local arrowAnchor, arrowRotator, arrowDistLabel = createNeonArrow(rarityData)
trackedObjects[target] = {
name = target.Name,
rarityKey = rarityKey,
baseColor = rarityData.main,
highlight = highlight,
billboard = billboard,
part = adornee,
lastPos = adornee.Position,
label = textLabel,
arrowAnchor = arrowAnchor,
arrowRotator = arrowRotator,
arrowDistLabel = arrowDistLabel
}
end
local function scanExistingFruits()
local playedInitialRareSound = false
for _, obj in ipairs(Workspace:GetChildren()) do
local rarityKey = TARGET_FRUITS[obj.Name]
if rarityKey then
local isHighRarity = HIGH_RARITIES[rarityKey] == true
local playNow = isHighRarity and not playedInitialRareSound
if playNow then
playedInitialRareSound = true
end
task.spawn(setupESP, obj, false, playNow)
end
end
end
Workspace.ChildAdded:Connect(function(obj)
if fruitTrackerEnabled and TARGET_FRUITS[obj.Name] then
task.spawn(setupESP, obj, true, true)
end
end)
Workspace.ChildRemoved:Connect(function(obj)
cleanupTarget(obj, true)
end)
RunService.RenderStepped:Connect(function()
if not fruitTrackerEnabled then return end
local character = player.Character
local rootPart = character and character:FindFirstChild("HumanoidRootPart")
local cam = Workspace.CurrentCamera
if not rootPart or not cam then return end
local camCFrame = cam.CFrame
local now = os.clock()
local neonColor = getNeonGradientColor(now)
for target, data in pairs(trackedObjects) do
if not data.loading then
if target.Parent == Workspace and data.part and data.part.Parent then
local targetPos = data.part.Position
data.lastPos = targetPos
local distanceStuds = (rootPart.Position - targetPos).Magnitude
local distanceMeters = math.floor(distanceStuds / STUDS_PER_METER)
data.label.Text = string.format("%s\n[%d м]", data.name, distanceMeters)
data.arrowDistLabel.Text = string.format("%dм", distanceMeters)
if data.highlight and data.highlight.Parent then
local proximity = math.clamp(
(GLOW_START_METERS - distanceMeters) / (GLOW_START_METERS - GLOW_MAX_METERS),
0,
1
)
local brightness = 0.25 + (MAX_BRIGHTNESS_PERCENT - 0.25) * proximity
data.highlight.FillTransparency = 1 - brightness
data.highlight.OutlineTransparency = 0.4 * (1 - proximity)
local activeColor = data.baseColor:Lerp(neonColor, proximity)
data.highlight.FillColor = activeColor
data.highlight.OutlineColor = Color3.fromRGB(255, 255, 255):Lerp(neonColor, proximity * 0.65)
end
local relativePos = camCFrame:PointToObjectSpace(targetPos)
local dirX = relativePos.X
local dirY = -relativePos.Z
if math.abs(dirX) < 0.001 and math.abs(dirY) < 0.001 then
dirY = relativePos.Y
end
local angle = math.atan2(dirX, dirY)
local offsetX = math.sin(angle) * ARROW_RADIUS
local offsetY = -math.cos(angle) * ARROW_RADIUS
data.arrowAnchor.Position = UDim2.new(0.5, offsetX, 0.5, offsetY)
data.arrowRotator.Rotation = math.deg(angle)
else
cleanupTarget(target, true)
end
end
end
end)
createToggle(mainPage, "Fruit Tracker & ESP", false, function(state)
fruitTrackerEnabled = state
trackerGui.Enabled = state
if state then
SoundService:PlayLocalSound(startupSound)
scanExistingFruits()
else
for target, _ in pairs(trackedObjects) do
cleanupTarget(target, false)
end
end
end)
-- PLAYER PAGE: LOCAL NEON HIGHLIGHT
local neonColors = {
{Name = "Красный", Color = Color3.fromRGB(255, 0, 0)},
{Name = "Синий", Color = Color3.fromRGB(0, 110, 255)},
{Name = "Белый", Color = Color3.fromRGB(255, 255, 255)},
{Name = "Фиолетовый", Color = Color3.fromRGB(170, 0, 255)},
{Name = "Желтый", Color = Color3.fromRGB(255, 230, 0)},
{Name = "Зеленый", Color = Color3.fromRGB(0, 255, 80)},
{Name = "Розовый", Color = Color3.fromRGB(255, 85, 200)}
}
local playerNeonEnabled = false
local currentPlayerNeonColor = neonColors[1].Color
local playerNeonHighlight = nil
local function applyPlayerNeon(char)
if not char then return end
local old = char:FindFirstChild("LocalNeonHighlight")
if old then old:Destroy() end
playerNeonHighlight = nil
if not playerNeonEnabled then return end
local hl = Instance.new("Highlight")
hl.Name = "LocalNeonHighlight"
hl.Adornee = char
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.FillTransparency = 0.4
hl.OutlineTransparency = 0
hl.FillColor = currentPlayerNeonColor
hl.OutlineColor = currentPlayerNeonColor
hl.Parent = char
playerNeonHighlight = hl
end
player.CharacterAdded:Connect(function(char)
task.wait(0.2)
applyPlayerNeon(char)
end)
createToggle(playerPage, "Local Neon Highlight", false, function(state)
playerNeonEnabled = state
if state then
applyPlayerNeon(player.Character)
elseif playerNeonHighlight then
playerNeonHighlight:Destroy()
playerNeonHighlight = nil
end
end)
local neonColorCard = Instance.new("Frame")
neonColorCard.Size = UDim2.new(1, 0, 0, 110)
neonColorCard.BackgroundColor3 = currentTheme.Panel
neonColorCard.BackgroundTransparency = 0.35
neonColorCard.Parent = playerPage
addCorner(neonColorCard, 12)
table.insert(panelElements, neonColorCard)
local neonColorTitle = Instance.new("TextLabel")
neonColorTitle.Size = UDim2.new(1, -28, 0, 22)
neonColorTitle.Position = UDim2.new(0, 14, 0, 8)
neonColorTitle.BackgroundTransparency = 1
neonColorTitle.Text = "Neon Color"
neonColorTitle.Font = Enum.Font.GothamSemibold
neonColorTitle.TextSize = 13
neonColorTitle.TextColor3 = currentTheme.Text
neonColorTitle.TextXAlignment = Enum.TextXAlignment.Left
neonColorTitle.Parent = neonColorCard
table.insert(textElements, neonColorTitle)
local neonGridHolder = Instance.new("Frame")
neonGridHolder.Size = UDim2.new(1, -28, 0, 68)
neonGridHolder.Position = UDim2.new(0, 14, 0, 34)
neonGridHolder.BackgroundTransparency = 1
neonGridHolder.Parent = neonColorCard
local neonGrid = Instance.new("UIGridLayout")
neonGrid.CellSize = UDim2.new(0, 84, 0, 28)
neonGrid.CellPadding = UDim2.new(0, 6, 0, 6)
neonGrid.Parent = neonGridHolder
for _, colorData in ipairs(neonColors) do
local cBtn = Instance.new("TextButton")
cBtn.BackgroundColor3 = colorData.Color
cBtn.Text = colorData.Name
cBtn.Font = Enum.Font.GothamBold
cBtn.TextSize = 11
if colorData.Name == "Белый" or colorData.Name == "Желтый" or colorData.Name == "Зеленый" then
cBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
else
cBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
end
cBtn.Parent = neonGridHolder
addCorner(cBtn, 7)
cBtn.MouseButton1Click:Connect(function()
currentPlayerNeonColor = colorData.Color
if playerNeonHighlight then
playerNeonHighlight.FillColor = currentPlayerNeonColor
playerNeonHighlight.OutlineColor = currentPlayerNeonColor
end
end)
end
-- PLAYER PAGE: WALK SPEED, NOCLIP, FLY, CLICK TELEPORT
local customSpeedEnabled = false
local targetWalkSpeed = 16
local playerNoclipEnabled = false
local flyEnabled = false
local flySpeed = 60
local flyBodyVelocity = nil
local flyBodyGyro = nil
local clickTpEnabled = false
local tpKeyMode = "Ctrl+LMB"
createToggle(playerPage, "Custom WalkSpeed", false, function(state)
customSpeedEnabled = state
local char = player.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum and not state then
hum.WalkSpeed = 16
end
end)
createSlider(playerPage,
"WalkSpeed", 0, 1500, 16, "", function(val)
targetWalkSpeed = val
end)
local function applyPlayerNoclip(state)
playerNoclipEnabled = state
local char = player.Character
if char and not state then
for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = true
end
end
end
end
createToggle(playerPage, "Noclip / Reclip", false, function(state)
applyPlayerNoclip(state)
end)
local function stopFly()
if flyBodyVelocity then
flyBodyVelocity:Destroy()
flyBodyVelocity = nil
end
if flyBodyGyro then
flyBodyGyro:Destroy()
flyBodyGyro = nil
end
local char = player.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then
hum.PlatformStand = false
end
end
local function startFly()
stopFly()
local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not root or not hum then return end
hum.PlatformStand = true
flyBodyGyro = Instance.new("BodyGyro")
flyBodyGyro.P = 9e4
flyBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
flyBodyGyro.CFrame = root.CFrame
flyBodyGyro.Parent = root
flyBodyVelocity = Instance.new("BodyVelocity")
flyBodyVelocity.Velocity = Vector3.zero
flyBodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
flyBodyVelocity.Parent = root
end
createToggle(playerPage, "Fly / Unfly", false, function(state)
flyEnabled = state
if state then
startFly()
else
stopFly()
end
end)
createSlider(playerPage, "Fly Speed", 1, 900, 60, "", function(val)
flySpeed = val
end)
createToggle(playerPage, "Key Teleport", false, function(state)
clickTpEnabled = state
end)
local tpModeCard = Instance.new("Frame")
tpModeCard.Size = UDim2.new(1, 0, 0, 74)
tpModeCard.BackgroundColor3 = currentTheme.Panel
tpModeCard.BackgroundTransparency = 0.35
tpModeCard.Parent = playerPage
addCorner(tpModeCard, 12)
table.insert(panelElements, tpModeCard)
local tpModeTitle = Instance.new("TextLabel")
tpModeTitle.Size = UDim2.new(1, -28, 0, 22)
tpModeTitle.Position = UDim2.new(0, 14, 0, 8)
tpModeTitle.BackgroundTransparency = 1
tpModeTitle.Text = "Teleport Keybind"
tpModeTitle.Font = Enum.Font.GothamSemibold
tpModeTitle.TextSize = 13
tpModeTitle.TextColor3 = currentTheme.Text
tpModeTitle.TextXAlignment = Enum.TextXAlignment.Left
tpModeTitle.Parent = tpModeCard
table.insert(textElements, tpModeTitle)
local tpBtnHolder = Instance.new("Frame")
tpBtnHolder.Size = UDim2.new(1, -28, 0, 30)
tpBtnHolder.Position = UDim2.new(0, 14, 0, 36)
tpBtnHolder.BackgroundTransparency = 1
tpBtnHolder.Parent = tpModeCard
local tpBtnLayout = Instance.new("UIListLayout")
tpBtnLayout.FillDirection = Enum.FillDirection.Horizontal
tpBtnLayout.Padding = UDim.new(0, 6)
tpBtnLayout.Parent = tpBtnHolder
local tpModes = {"Ctrl+LMB", "X", "C", "V"}
local tpModeButtons = {}
local function updateTpModeButtons()
for modeName, btn in pairs(tpModeButtons) do
if modeName == tpKeyMode then
btn.BackgroundColor3 = NEON.Purple
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
else
btn.BackgroundColor3 = Color3.fromRGB(26, 20, 42)
btn.TextColor3 = currentTheme.Sub
end
end
end
for _, modeName in ipairs(tpModes) do
local mBtn = Instance.new("TextButton")
mBtn.Size = UDim2.new(0, 86, 1, 0)
mBtn.Text = modeName
mBtn.Font = Enum.Font.GothamBold
mBtn.TextSize = 12
mBtn.Parent = tpBtnHolder
addCorner(mBtn, 8)
tpModeButtons[modeName] = mBtn
mBtn.MouseButton1Click:Connect(function()
tpKeyMode = modeName
updateTpModeButtons()
end)
end
updateTpModeButtons()
local function teleportToCursor()
if not clickTpEnabled then return end
local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
if not root then return end
local mouseLocation = UserInputService:GetMouseLocation()
local unitRay = Camera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.FilterDescendantsInstances = {char}
local result = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 5000, rayParams)
local targetPos = result and (result.Position + Vector3.new(0, 3.2, 0)) or (unitRay.Origin + unitRay.Direction * 300)
char:PivotTo(CFrame.new(targetPos, targetPos + root.CFrame.LookVector))
end
UserInputService.InputBegan:Connect(function(input, gp)
if gp or not clickTpEnabled then return end
if tpKeyMode == "Ctrl+LMB" then
if input.UserInputType == Enum.UserInputType.MouseButton1 then
local ctrlDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
if ctrlDown then
teleportToCursor()
end
end
elseif tpKeyMode == "X" and input.KeyCode == Enum.KeyCode.X then
teleportToCursor()
elseif tpKeyMode == "C" and input.KeyCode == Enum.KeyCode.C then
teleportToCursor()
elseif tpKeyMode == "V" and input.KeyCode == Enum.KeyCode.V then
teleportToCursor()
end
end)
RunService.Stepped:Connect(function()
local char = player.Character
if not char then return end
if playerNoclipEnabled then
for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide = false
end
end
end
end)
RunService.RenderStepped:Connect(function()
local char = player.Character
if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid")
local root = char:FindFirstChild("HumanoidRootPart")
if customSpeedEnabled and hum and hum.Health > 0 then
hum.WalkSpeed = targetWalkSpeed
end
if flyEnabled and root and hum and hum.Health > 0 then
if not flyBodyVelocity or not flyBodyGyro or not flyBodyVelocity.Parent then
startFly()
end
local camCF = Camera.CFrame
local moveDir = Vector3.zero
if UserInputService:IsKeyDown(Enum.KeyCode.W) then
moveDir += camCF.LookVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.S) then
moveDir -= camCF.LookVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.A) then
moveDir -= camCF.RightVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.D) then
moveDir += camCF.RightVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
moveDir += Vector3.new(0, 1, 0)
end
if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
moveDir -= Vector3.new(0, 1, 0)
end
if moveDir.Magnitude > 0 then
moveDir = moveDir.Unit
end
flyBodyGyro.CFrame = camCF
flyBodyVelocity.Velocity = moveDir * flySpeed
end
end)
player.CharacterAdded:Connect(function()
if flyEnabled then
task.wait(0.2)
startFly()
end
end)
-- VISUALS PAGE: ENTITY ESP (PLAYERS, ENEMIES/BOTS, NPCS)
local espStorage = Instance.new("Folder")
espStorage.Name = "MeowESPStorage"
espStorage.Parent = playerGui
local espConfig = {
Enabled = false,
Players = true,
Enemies = true,
NPCs = true,
PlayerColor = NEON.Pink,
EnemyColor = NEON.Purple,
NPCColor = Color3.fromRGB(120, 90, 210),
MaxDistance = 1000,
ThroughWalls = true,
ShowHP = true,
ShowName = true,
ShowDistance = true
}
local espPalette = {
{Name = "Pink", Color = Color3.fromRGB(255, 110, 200)},
{Name = "Purple", Color = Color3.fromRGB(165, 95, 255)},
{Name = "Violet", Color = Color3.fromRGB(115, 55, 220)},
{Name = "Magenta", Color = Color3.fromRGB(235, 50, 155)},
{Name = "Black", Color = Color3.fromRGB(24, 20, 36)},
{Name = "White", Color = Color3.fromRGB(245, 240, 255)}
}
local espEntries = {}
local function classifyEntity(model)
if not model or not model:IsA("Model") or model == player.Character then return nil end
local hum = model:FindFirstChildOfClass("Humanoid")
local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
if not hum or not root or hum.Health <= 0 then return nil end
if Players:GetPlayerFromCharacter(model) then
return "Players"
end
local lowerName = model.Name:lower()
local parentName = model.Parent and model.Parent.Name:lower() or ""
if lowerName:find("enemy") or lowerName:find("bot") or lowerName:find("bandit") or lowerName:find("boss") or lowerName:find("pirate") or lowerName:find("marine")
or parentName == "enemies" or parentName == "bots" or parentName == "enemy" then
return "Enemies"
end
return "NPCs"
end
local function removeEspEntry(model)
local entry = espEntries[model]
if entry then
if entry.highlight then entry.highlight:Destroy() end
if entry.billboard then entry.billboard:Destroy() end
espEntries[model] = nil
end
end
local function createEspEntry(model)
if espEntries[model] then return end
local category = classifyEntity(model)
if not category then return end
local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
if not root then return end
local hl = Instance.new("Highlight")
hl.Name = "MeowEntityHL"
hl.Adornee = model
hl.FillTransparency = 0.55
hl.OutlineTransparency = 0
hl.Parent = espStorage
local bb = Instance.new("BillboardGui")
bb.Name = "MeowEntityBB"
bb.Adornee = root
bb.Size = UDim2.new(0, 200, 0, 48)
bb.StudsOffset = Vector3.new(0, 3.2, 0)
bb.AlwaysOnTop = true
bb.MaxDistance = math.huge
bb.Parent = espStorage
local infoLbl = Instance.new("TextLabel")
infoLbl.Size = UDim2.new(1, 0, 1, 0)
infoLbl.BackgroundTransparency = 1
infoLbl.Font = Enum.Font.GothamBold
infoLbl.TextSize = 12
infoLbl.TextStrokeTransparency = 0.25
infoLbl.TextStrokeColor3 = Color3.fromRGB(15, 12, 24)
infoLbl.Parent = bb
espEntries[model] = {
category = category,
highlight = hl,
billboard = bb,
label = infoLbl,
root = root
}
end
local function scanAllEntities()
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= player and plr.Character then
createEspEntry(plr.Character)
end
end
for _, obj in ipairs(Workspace:GetDescendants()) do
if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
createEspEntry(obj)
end
end
end
Workspace.DescendantAdded:Connect(function(obj)
if not espConfig.Enabled then return end
if obj:IsA("Humanoid") and obj.Parent and obj.Parent:IsA("Model") then
task.wait(0.1)
createEspEntry(obj.Parent)
end
end)
Players.PlayerAdded:Connect(function(plr)
plr.CharacterAdded:Connect(function(char)
if espConfig.Enabled then
task.wait(0.2)
createEspEntry(char)
end
end)
end)
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= player then
plr.CharacterAdded:Connect(function(char)
if espConfig.Enabled then
task.wait(0.2)
createEspEntry(char)
end
end)
end
end
createToggle(visualsPage, "Enable Entity ESP", false, function(state)
espConfig.Enabled = state
if state then
scanAllEntities()
else
for model, _ in pairs(espEntries) do
removeEspEntry(model)
end
end
end)
createToggle(visualsPage, "ESP: Players", true, function(state)
espConfig.Players = state
end)
createToggle(visualsPage, "ESP: Enemies / Bots", true, function(state)
espConfig.Enemies = state
end)
createToggle(visualsPage, "ESP: NPCs", true, function(state)
espConfig.NPCs = state
end)
createToggle(visualsPage, "See Through Walls", true, function(state)
espConfig.ThroughWalls = state
end)
createToggle(visualsPage, "Show Name", true, function(state)
espConfig.ShowName = state
end)
createToggle(visualsPage, "Show HP", true, function(state)
espConfig.ShowHP = state
end)
createToggle(visualsPage, "Show Distance", true, function(state)
espConfig.ShowDistance = state
end)
createSlider(visualsPage, "ESP Max Distance", 50, 5000, 1000, "m", function(val)
espConfig.MaxDistance = val
end)
local function createEspColorPicker(titleText, getColorFn, setColorFn)
local card = Instance.new("Frame")
card.Size = UDim2.new(1, 0, 0, 74)
card.BackgroundColor3 = currentTheme.Panel
card.BackgroundTransparency = 0.35
card.Parent = visualsPage
addCorner(card, 12)
table.insert(panelElements, card)
local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(0.65, 0, 0, 22)
titleLbl.Position = UDim2.new(0, 14, 0, 8)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = titleText
titleLbl.Font = Enum.Font.GothamSemibold
titleLbl.TextSize = 13
titleLbl.TextColor3 = currentTheme.Text
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Parent = card
table.insert(textElements, titleLbl)
local previewDot = Instance.new("Frame")
previewDot.Size = UDim2.new(0, 18, 0, 18)
previewDot.Position = UDim2.new(1, -32, 0, 10)
previewDot.BackgroundColor3 = getColorFn()
previewDot.Parent = card
addCorner(previewDot, 9)
local holder = Instance.new("Frame")
holder.Size = UDim2.new(1, -28, 0, 30)
holder.Position = UDim2.new(0, 14, 0, 36)
holder.BackgroundTransparency = 1
holder.Parent = card
local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Horizontal
layout.Padding = UDim.new(0, 6)
layout.Parent = holder
for _, item in ipairs(espPalette) do
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 56, 1, 0)
btn.BackgroundColor3 = item.Color
btn.Text = item.Name
btn.Font = Enum.Font.GothamBold
btn.TextSize = 10.5
btn.TextColor3 = (item.Name == "White" or item.Name == "Pink") and Color3.fromRGB(18, 14, 28) or Color3.fromRGB(255, 255, 255)
btn.Parent = holder
addCorner(btn, 7)
local stroke = Instance.new("UIStroke")
stroke.Thickness = 1
stroke.Color = NEON.Purple
stroke.Transparency = 0.4
stroke.Parent = btn
btn.MouseButton1Click:Connect(function()
setColorFn(item.Color)
previewDot.BackgroundColor3 = item.Color
end)
end
end
createEspColorPicker("Players ESP Color", function() return espConfig.PlayerColor end, function(c) espConfig.PlayerColor = c end)
createEspColorPicker("Enemies / Bots ESP Color", function() return espConfig.EnemyColor end, function(c) espConfig.EnemyColor = c end)
createEspColorPicker("NPCs ESP Color", function() return espConfig.NPCColor end, function(c) espConfig.NPCColor = c end)
local lastEntityScan = 0
RunService.RenderStepped:Connect(function()
if not espConfig.Enabled then return end
local now = os.clock()
if now - lastEntityScan > 1.5 then
lastEntityScan = now
scanAllEntities()
end
local myChar = player.Character
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
local camPos = Camera.CFrame.Position
for model, entry in pairs(espEntries) do
local hum = model and model.Parent and model:FindFirstChildOfClass("Humanoid")
local root = entry.root
if not model or not model.Parent or not hum or hum.Health <= 0 or not root or not root.Parent then
removeEspEntry(model)
else
local cat = classifyEntity(model) or entry.category
entry.category = cat
local catEnabled = (cat == "Players" and espConfig.Players)
or (cat == "Enemies" and espConfig.Enemies)
or (cat == "NPCs" and espConfig.NPCs)
local origin = myRoot and myRoot.Position or camPos
local distMeters = math.floor((origin - root.Position).Magnitude / 3.57)
local inRange = distMeters <= espConfig.MaxDistance
local active = catEnabled and inRange
entry.highlight.Enabled = active
entry.billboard.Enabled = active
if active then
local col = (cat == "Players" and espConfig.PlayerColor)
or (cat == "Enemies" and espConfig.EnemyColor)
or espConfig.NPCColor
entry.highlight.FillColor = col
entry.highlight.OutlineColor = col
entry.highlight.DepthMode = espConfig.ThroughWalls and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
local parts = {}
if espConfig.ShowName then
table.insert(parts, model.Name)
end
if espConfig.ShowHP then
table.insert(parts, string.format("[%d/%d HP]", math.ceil(hum.Health), math.ceil(hum.MaxHealth)))
end
if espConfig.ShowDistance then
table.insert(parts, string.format("[%dм]", distMeters))
end
entry.label.TextColor3 = col
entry.label.Text = table.concat(parts, " ")
entry.billboard.Enabled = (#parts > 0)
end
end
end
end)

createSlider(settingsPage, "HUD Opacity", 30, 100, 96, "%", function(val)
currentOpacity = val / 100
applyVisualSettings()
end)
createSlider(settingsPage, "HUD Scale", 75, 125, 100, "%", function(val)
currentScale = val / 100
TweenService:Create(uiScale, TWEEN_FAST, {Scale = currentScale}):Play()
end)
local themeCard = Instance.new("Frame")
themeCard.Size = UDim2.new(1, 0, 0, 74)
themeCard.BackgroundColor3 = currentTheme.Panel
themeCard.BackgroundTransparency = 0.35
themeCard.Parent = settingsPage
addCorner(themeCard, 12)
table.insert(panelElements, themeCard)
local themeTitle = Instance.new("TextLabel")
themeTitle.Size = UDim2.new(1, -28, 0, 22)
themeTitle.Position = UDim2.new(0, 14, 0, 8)
themeTitle.BackgroundTransparency = 1
themeTitle.Text = "Theme"
themeTitle.Font = Enum.Font.GothamSemibold
themeTitle.TextSize = 13
themeTitle.TextColor3 = currentTheme.Text
themeTitle.TextXAlignment = Enum.TextXAlignment.Left
themeTitle.Parent = themeCard
table.insert(textElements, themeTitle)
local themeBtnHolder = Instance.new("Frame")
themeBtnHolder.Size = UDim2.new(1, -28, 0, 30)
themeBtnHolder.Position = UDim2.new(0, 14, 0, 36)
themeBtnHolder.BackgroundTransparency = 1
themeBtnHolder.Parent = themeCard
local themeLayout = Instance.new("UIListLayout")
themeLayout.FillDirection = Enum.FillDirection.Horizontal
themeLayout.Padding = UDim.new(0, 6)
themeLayout.Parent = themeBtnHolder
for _, theme in ipairs(THEMES) do
local tBtn = Instance.new("TextButton")
tBtn.Size = UDim2.new(0, 68, 1, 0)
tBtn.BackgroundColor3 = theme.Panel
tBtn.Text = theme.Name
tBtn.Font = Enum.Font.GothamSemibold
tBtn.TextSize = 12
tBtn.TextColor3 = theme.Text
tBtn.Parent = themeBtnHolder
addCorner(tBtn, 8)
tBtn.MouseButton1Click:Connect(function()
currentTheme = theme
applyVisualSettings()
end)
end
for _, page in ipairs(pages) do
local layout = page:FindFirstChildOfClass("UIListLayout")
if layout then
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 28)
end)
page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 28)
end
end
UserInputService.InputBegan:Connect(function(input, gp)
if not gp and input.KeyCode == Enum.KeyCode.Insert then
mainFrame.Visible = not mainFrame.Visible
end
end)
switchTab(1) 
