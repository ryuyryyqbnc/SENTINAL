local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")

local localPlayer = Players.LocalPlayer
local camera = Workspace.CurrentCamera

local oldGui = localPlayer:WaitForChild("PlayerGui"):FindFirstChild("AdminMenuGui")
if oldGui then oldGui:Destroy() end

local CONFIG = {
Highlight = false,
Aimbot = false,
Aiming = false,
Noclip = false,
Fly = false,
InfJump = false,
FlySpeed = 100,
WalkSpeed = 16,
Smoothness = 1,
AimPart = "Head"
}

-- 관리자 다크 패널 + 살짝 투명 + 벚꽃 포인트 테마
local THEME = {
BG = Color3.fromRGB(18, 17, 23),
TitleBG = Color3.fromRGB(28, 24, 34),
TextDark = Color3.fromRGB(252, 244, 248),
TextSub = Color3.fromRGB(235, 185, 205),
CardBG = Color3.fromRGB(30, 27, 37),
Active = Color3.fromRGB(244, 155, 188),
Track = Color3.fromRGB(45, 40, 54),
Fill = Color3.fromRGB(250, 165, 196),
Stroke = Color3.fromRGB(245, 175, 202),
TransBG = 0.16,
TransCard = 0.22
}

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminMenuGui"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 100000
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = localPlayer:WaitForChild("PlayerGui")

-- 메뉴 열기 버튼: 화면 가로 중앙에서 살짝 위쪽
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 130, 0, 38)
toggleBtn.Position = UDim2.new(0.5, -65, 0.35, -19)
toggleBtn.BackgroundColor3 = THEME.TitleBG
toggleBtn.BackgroundTransparency = THEME.TransBG
toggleBtn.TextColor3 = THEME.TextDark
toggleBtn.Text = " 🎄MAIN🎄 "
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 14
toggleBtn.Active = true
toggleBtn.AutoButtonColor = true
toggleBtn.ZIndex = 1000
toggleBtn.Parent = screenGui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 10)

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = THEME.Stroke
toggleStroke.Thickness = 1.4
toggleStroke.Transparency = 0.25
toggleStroke.Parent = toggleBtn

-- 메인 메뉴 창: 화면 오른쪽에 배치 (살짝 투명)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 380, 0, 480)
mainFrame.Position = UDim2.new(1, -410, 0.5, -240)
mainFrame.BackgroundColor3 = THEME.BG
mainFrame.BackgroundTransparency = THEME.TransBG
mainFrame.Visible = false
mainFrame.ClipsDescendants = true
mainFrame.Active = true
mainFrame.ZIndex = 1005
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 14)

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = THEME.Stroke
frameStroke.Thickness = 1.6
frameStroke.Transparency = 0.25
frameStroke.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 50)
titleLabel.BackgroundColor3 = THEME.TitleBG
titleLabel.BackgroundTransparency = THEME.TransBG
titleLabel.TextColor3 = THEME.TextDark
titleLabel.Text = " 💎BY_YUBIN💎 "
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 15
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Active = true
titleLabel.ZIndex = 1006
titleLabel.Parent = mainFrame

local titleCorner = Instance.new("UICorner", titleLabel)
titleCorner.CornerRadius = UDim.new(0, 14)

local headerLine = Instance.new("Frame")
headerLine.Size = UDim2.new(1, -24, 0, 1)
headerLine.Position = UDim2.new(0, 12, 0, 50)
headerLine.BackgroundColor3 = THEME.Stroke
headerLine.BackgroundTransparency = 0.55
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 1007
headerLine.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(215, 85, 125)
closeBtn.BackgroundTransparency = 0.15
closeBtn.TextColor3 = Color3.fromRGB(253, 225, 235)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.ZIndex = 1008
closeBtn.Parent = mainFrame

local btnCorner = Instance.new("UICorner", closeBtn)
btnCorner.CornerRadius = UDim.new(0, 6)

local closeStroke = Instance.new("UIStroke")
closeStroke.Color = THEME.Stroke
closeStroke.Thickness = 1
closeStroke.Transparency = 0.4
closeStroke.Parent = closeBtn

local lastToggleClock = 0
local function setMenuOpen(open, hideToggleBtn)
screenGui.Enabled = true
mainFrame.Visible = open
if hideToggleBtn then
toggleBtn.Visible = false
else
toggleBtn.Visible = true
toggleBtn.Text = open and "🔓 메뉴 닫기" or "🔐 메뉴 열기"
end
end

local function toggleMenu(hideToggleBtn)
local now = os.clock()
if now - lastToggleClock < 0.12 then return end
lastToggleClock = now
setMenuOpen(not mainFrame.Visible, hideToggleBtn or false)
end

toggleBtn.MouseButton1Click:Connect(function()
toggleMenu(false)
end)

toggleBtn.Activated:Connect(function()
toggleMenu(false)
end)

toggleBtn.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
toggleMenu(false)
end
end)

closeBtn.MouseButton1Click:Connect(function()
setMenuOpen(false, false)
end)

local dragging, dragInput, dragStart, startPos
titleLabel.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = mainFrame.Position

input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)

titleLabel.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)

UIS.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
mainFrame.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end
end)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -24, 1, -64)
scroll.Position = UDim2.new(0, 12, 0, 58)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 0, 620)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = THEME.Fill
scroll.ZIndex = 1006
scroll.Parent = mainFrame

local layout = Instance.new("UIListLayout")
layout.Parent = scroll
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 10)

local function createToggle(text, callback)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -8, 0, 44)
btn.BackgroundColor3 = THEME.CardBG
btn.BackgroundTransparency = THEME.TransCard
btn.TextColor3 = THEME.TextDark
btn.Text = text .. " : OFF"
btn.Font = Enum.Font.GothamMedium
btn.TextSize = 14
btn.ZIndex = 1007
btn.Parent = scroll
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

local stroke = Instance.new("UIStroke")
stroke.Color = THEME.Stroke
stroke.Thickness = 1
stroke.Transparency = 0.45
stroke.Parent = btn

local state = false
btn.MouseButton1Click:Connect(function()
state = not state
btn.Text = text .. (state and " : ON" or " : OFF")
btn.BackgroundColor3 = state and THEME.Active or THEME.CardBG
btn.BackgroundTransparency = state and 0.12 or THEME.TransCard
btn.TextColor3 = state and Color3.fromRGB(25, 18, 24) or THEME.TextDark
callback(state)
end)
return btn
end

local function createCustomToggle(textOn, textOff, initialText, callback)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -8, 0, 44)
btn.BackgroundColor3 = THEME.CardBG
btn.BackgroundTransparency = THEME.TransCard
btn.TextColor3 = THEME.TextDark
btn.Text = initialText
btn.Font = Enum.Font.GothamMedium
btn.TextSize = 14
btn.ZIndex = 1007
btn.Parent = scroll
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

local stroke = Instance.new("UIStroke")
stroke.Color = THEME.Stroke
stroke.Thickness = 1
stroke.Transparency = 0.45
stroke.Parent = btn

local state = true
btn.MouseButton1Click:Connect(function()
state = not state
btn.Text = state and textOn or textOff
btn.BackgroundColor3 = state and THEME.Active or THEME.CardBG
btn.BackgroundTransparency = state and 0.12 or THEME.TransCard
btn.TextColor3 = state and Color3.fromRGB(25, 18, 24) or THEME.TextDark
callback(state)
end)
return btn
end

local function createSlider(text, minVal, maxVal, defaultVal, callback)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, -8, 0, 54)
frame.BackgroundColor3 = THEME.CardBG
frame.BackgroundTransparency = THEME.TransCard
frame.ZIndex = 1007
frame.Parent = scroll
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

local stroke = Instance.new("UIStroke")
stroke.Color = THEME.Stroke
stroke.Thickness = 1
stroke.Transparency = 0.45
stroke.Parent = frame

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, -20, 0, 22)
label.Position = UDim2.new(0, 10, 0, 4)
label.BackgroundTransparency = 1
label.Text = text .. " : " .. defaultVal
label.TextColor3 = THEME.TextDark
label.Font = Enum.Font.GothamMedium
label.TextSize = 13
label.TextXAlignment = Enum.TextXAlignment.Left
label.ZIndex = 1008
label.Parent = frame

local track = Instance.new("Frame")
track.Size = UDim2.new(1, -20, 0, 6)
track.Position = UDim2.new(0, 10, 0, 34)
track.BackgroundColor3 = THEME.Track
track.BackgroundTransparency = 0.25
track.ZIndex = 1008
track.Parent = frame
Instance.new("UICorner", track).CornerRadius = UDim.new(0, 3)

local fill = Instance.new("Frame")
local ratio = (defaultVal - minVal) / (maxVal - minVal)
fill.Size = UDim2.new(ratio, 0, 1, 0)
fill.BackgroundColor3 = THEME.Fill
fill.BackgroundTransparency = 0.1
fill.ZIndex = 1009
fill.Parent = track
Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 3)

local isDragging = false
local function update(input)
local delta = input.Position.X - track.AbsolutePosition.X
local r = math.clamp(delta / track.AbsoluteSize.X, 0, 1)
local val = math.floor(minVal + (maxVal - minVal) * r)
fill.Size = UDim2.new(r, 0, 1, 0)
label.Text = text .. " : " .. val
callback(val)
end

track.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
isDragging = true
update(input)
end
end)
UIS.InputChanged:Connect(function(input)
if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
update(input)
end
end)
UIS.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
isDragging = false
end
end)
end

local function applyHighlight(p, char)
if p == localPlayer or not char then return end
local hl = char:FindFirstChild("DevHighlight")
if CONFIG.Highlight then
if not hl then
hl = Instance.new("Highlight")
hl.Name = "DevHighlight"
hl.FillColor = Color3.fromRGB(235, 65, 195)
hl.OutlineColor = Color3.fromRGB(255, 225, 255)
hl.FillTransparency = 0.4
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.Parent = char
end
elseif hl then
hl:Destroy()
end
end

createToggle("ESP", function(state)
CONFIG.Highlight = state
for _, p in ipairs(Players:GetPlayers()) do
if p.Character then applyHighlight(p, p.Character) end
end
end)

createToggle("AIMBOT", function(state)
CONFIG.Aimbot = state
end)

createCustomToggle("target : Head", "target : Body", "target : Head", function(state)
if state then
CONFIG.AimPart = "Head"
else
CONFIG.AimPart = "HumanoidRootPart"
end
end)

createToggle("Noclip", function(state)
CONFIG.Noclip = state
end)

local flyConn
local function stopFly()
if flyConn then
flyConn:Disconnect()
flyConn = nil
end
local char = localPlayer.Character
if char then
local root = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if root then
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end
if hum then
hum.PlatformStand = false
hum.AutoRotate = true
end
end
end

local function startFly()
stopFly()
local char = localPlayer.Character
if not char then return end
local root = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if not root or not hum then return end

hum.AutoRotate = false
hum.PlatformStand = true

flyConn = RunService.RenderStepped:Connect(function(dt)
if not CONFIG.Fly then
stopFly()
return
end
local curChar = localPlayer.Character
local curRoot = curChar and curChar:FindFirstChild("HumanoidRootPart")
if not curRoot then return end

curRoot.AssemblyLinearVelocity = Vector3.zero
curRoot.AssemblyAngularVelocity = Vector3.zero

local dir = Vector3.zero
if UIS:IsKeyDown(Enum.KeyCode.W) then dir += camera.CFrame.LookVector end
if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= camera.CFrame.LookVector end
if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= camera.CFrame.RightVector end
if UIS:IsKeyDown(Enum.KeyCode.D) then dir += camera.CFrame.RightVector end
if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end

if dir.Magnitude > 0 then
dir = dir.Unit
curRoot.CFrame = curRoot.CFrame + (dir * CONFIG.FlySpeed * dt)
end
end)
end

createToggle("Fly ", function(state)
CONFIG.Fly = state
if state then startFly() else stopFly() end
end)

createToggle("Infinite Jump (무한 점프)", function(state)
CONFIG.InfJump = state
end)

createSlider("fly speed", 16, 1000, CONFIG.FlySpeed, function(v) CONFIG.FlySpeed = v end)
createSlider("walk speed", 16, 2000, CONFIG.WalkSpeed, function(v) CONFIG.WalkSpeed = v end)
createSlider("smooth (1=즉시 강력, 5=부드러움)", 1, 5, CONFIG.Smoothness, function(v) CONFIG.Smoothness = v end)

RunService.Stepped:Connect(function()
if CONFIG.Noclip and localPlayer.Character then
for _, v in ipairs(localPlayer.Character:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = false end
end
end
end)

RunService.Heartbeat:Connect(function(dt)
local char = localPlayer.Character
if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid")
local root = char:FindFirstChild("HumanoidRootPart")
if not hum or not root or hum.Health <= 0 then return end

if hum.WalkSpeed ~= CONFIG.WalkSpeed then
hum.WalkSpeed = CONFIG.WalkSpeed
end

if not CONFIG.Fly and CONFIG.WalkSpeed > 16 and hum.MoveDirection.Magnitude > 0 then
local extraSpeed = CONFIG.WalkSpeed - 16
root.CFrame = root.CFrame + (hum.MoveDirection * extraSpeed * dt)
end
end)

UIS.JumpRequest:Connect(function()
if CONFIG.InfJump and localPlayer.Character then
local hum = localPlayer.Character:FindFirstChildOfClass("Humanoid")
if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end
end)

UIS.InputBegan:Connect(function(input, processed)
if input.KeyCode == Enum.KeyCode.LeftShift then CONFIG.Aiming = true end
if input.KeyCode == Enum.KeyCode.Insert then
toggleMenu(true)
end
if not processed and input.KeyCode == Enum.KeyCode.RightShift then
toggleMenu(false)
end
if not processed and input.KeyCode == Enum.KeyCode.K then
screenGui.Enabled = not screenGui.Enabled
if screenGui.Enabled then
setMenuOpen(true, false)
end
end
end)

UIS.InputEnded:Connect(function(input)
if input.KeyCode == Enum.KeyCode.LeftShift then CONFIG.Aiming = false end
end)

-- 절대 완전 고정 락온 시스템 (Ultra Strong Lock)
local lockedTarget = nil
local lockedPart = nil

-- 가장 가까운 타겟 찾기
local function getClosestPlayer()
local closest, shortest = nil, math.huge
local mPos = UIS:GetMouseLocation()
for _, p in ipairs(Players:GetPlayers()) do
if p ~= localPlayer and p.Character then
local targetPart = p.Character:FindFirstChild(CONFIG.AimPart) or p.Character:FindFirstChild("Head")
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if targetPart and hum and hum.Health > 0 then
local pos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
if onScreen then
local dist = (Vector2.new(pos.X, pos.Y) - mPos).Magnitude
if dist < shortest then shortest = dist; closest = p end
end
end
end
end
return closest
end

RunService.RenderStepped:Connect(function()
if CONFIG.Aimbot and CONFIG.Aiming then

local target = getClosestPlayer()

if target and target.Character then
local targetPart = target.Character:FindFirstChild(CONFIG.AimPart) or target.Character:FindFirstChild("Head")

if targetPart then
-- 타겟 위치를 화면 좌표로 변환
local pos, onScreen = camera:WorldToViewportPoint(targetPart.Position)

if onScreen then
local mPos = UIS:GetMouseLocation()
local targetPos = Vector2.new(pos.X, pos.Y)
local diff = targetPos - mPos

-- 절대 완전 고정: 마우스를 타겟의 머리에 완전히 붙임 (매 프레임)
mousemoverel(diff.X, diff.Y)

-- 추가 보정: 정확히 타겟 위치에 마우스 고정
if diff.Magnitude > 0.1 then
mousemoverel(diff.X, diff.Y)
end
end
end
end
end
end)

local function setupPlayer(p)
if p == localPlayer then return end
if p.Character then applyHighlight(p, p.Character) end
p.CharacterAdded:Connect(function(char)
char:WaitForChild("HumanoidRootPart", 5)
applyHighlight(p, char)
end)
end

for _, p in ipairs(Players:GetPlayers()) do setupPlayer(p) end
Players.PlayerAdded:Connect(setupPlayer)

localPlayer.CharacterAdded:Connect(function(char)
task.wait(0.5)
if CONFIG.Noclip then
for _, v in ipairs(char:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end
end
if CONFIG.Fly then startFly() end
end)
