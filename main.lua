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
    Skeleton = false, -- 스켈레톤 토글 유지
    Aimbot = false,
    Aiming = false,
    Noclip = false,
    Fly = false,
    InfJump = false,
    FlySpeed = 100,
    WalkSpeed = 16,
    Smoothness = 1.0, -- 0.05 ~ 1.0 (1.0 = 최대 즉시 반응, 데드존 적용)
    AimPart = "Head"
}

-- YUBIN 테마 (파란색/민트색 계열)
local THEME = {
    BG = Color3.fromRGB(15, 20, 30),
    TitleBG = Color3.fromRGB(20, 35, 55),
    TextDark = Color3.fromRGB(240, 250, 255),
    TextSub = Color3.fromRGB(170, 210, 240),
    CardBG = Color3.fromRGB(22, 35, 50),
    Active = Color3.fromRGB(80, 200, 255),
    Track = Color3.fromRGB(30, 50, 70),
    Fill = Color3.fromRGB(100, 220, 255),
    Stroke = Color3.fromRGB(130, 210, 255),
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

-- 메뉴 열기 버튼
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 130, 0, 38)
toggleBtn.Position = UDim2.new(0.5, -65, 0.35, -19)
toggleBtn.BackgroundColor3 = THEME.TitleBG
toggleBtn.BackgroundTransparency = THEME.TransBG
toggleBtn.TextColor3 = THEME.TextDark
toggleBtn.Text = " 🐱👤MENU🐱💻 "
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

-- 메인 메뉴 창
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
titleLabel.Text = " ♦YUBIN♦ "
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
closeBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
closeBtn.BackgroundTransparency = 0.15
closeBtn.TextColor3 = Color3.fromRGB(220, 240, 255)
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
scroll.CanvasSize = UDim2.new(0, 0, 0, 720)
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
        btn.TextColor3 = state and Color3.fromRGB(15, 25, 40) or THEME.TextDark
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
        btn.TextColor3 = state and Color3.fromRGB(15, 25, 40) or THEME.TextDark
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

local function getPlayerTeamId(p)
    if not p then return nil end
    if p.Team then return "Team:" .. p.Team.Name end

    local attrTeam = p:GetAttribute("Team") or p:GetAttribute("TeamID") or p:GetAttribute("team")
    if attrTeam ~= nil then return "PAttr:" .. tostring(attrTeam) end

    if p.Character then
        local cAttr = p.Character:GetAttribute("Team") or p.Character:GetAttribute("TeamID") or p.Character:GetAttribute("team")
        if cAttr ~= nil then return "CAttr:" .. tostring(cAttr) end
    end

    if p.TeamColor and not p.Neutral then
        return "Color:" .. p.TeamColor.Name
    end
    return nil
end

local function isTeammate(p)
    if not p or p == localPlayer then return true end

    local myTeam = getPlayerTeamId(localPlayer)
    local targetTeam = getPlayerTeamId(p)
    if myTeam and targetTeam then
        return myTeam == targetTeam
    end

    if p.Character then
        local head = p.Character:FindFirstChild("Head")
        if head then
            local teammateGui = head:FindFirstChild("Teammate") or head:FindFirstChild("TeamIndicator")
            if teammateGui then return true end
        end
    end

    return false
end

-- ==================== ESP 시스템 (적군 전용: 스켈레톤 + 실체력 HP 바 + 하이라이트) ====================
local BONE_PAIRS_R15 = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"},
}

local BONE_PAIRS_R6 = {
    {"Head", "Torso"},
    {"Torso", "Left Arm"},
    {"Torso", "Right Arm"},
    {"Torso", "Left Leg"},
    {"Torso", "Right Leg"},
}

local function clearESP(char)
    if not char then return end
    local existing = char:FindFirstChild("DevESP")
    if existing then existing:Destroy() end
    for _, desc in ipairs(char:GetDescendants()) do
        if desc:IsA("Attachment") and desc.Name:match("^DevESP_Att_") then
            desc:Destroy()
        end
    end
end

local function createSkeletonESP(char, p)
    if isTeammate(p) or not char then
        clearESP(char)
        return
    end
    clearESP(char)

    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    local head = char:FindFirstChild("Head")
    if not hum or not root or not head then return end

    local espFolder = Instance.new("Folder")
    espFolder.Name = "DevESP"
    espFolder.Parent = char

    local hl = Instance.new("Highlight")
    hl.Name = "ESP_Highlight"
    hl.Adornee = char
    hl.FillColor = Color3.fromRGB(255, 85, 85)
    hl.OutlineColor = Color3.fromRGB(255, 220, 220)
    hl.FillTransparency = 0.75
    hl.OutlineTransparency = 0.1
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = espFolder

    local skeletonColor = Color3.fromRGB(80, 200, 255)
    local pairsList = (hum.RigType == Enum.HumanoidRigType.R15) and BONE_PAIRS_R15 or BONE_PAIRS_R6

    local function getOrCreateAtt(part, key)
        local name = "DevESP_Att_" .. key
        local att = part:FindFirstChild(name)
        if not att then
            att = Instance.new("Attachment")
            att.Name = name
            att.Parent = part
        end
        return att
    end

    for i, pair in ipairs(pairsList) do
        local p0 = char:FindFirstChild(pair[1])
        local p1 = char:FindFirstChild(pair[2])
        if p0 and p1 and p0:IsA("BasePart") and p1:IsA("BasePart") then
            local a0 = getOrCreateAtt(p0, "0_" .. i)
            local a1 = getOrCreateAtt(p1, "1_" .. i)

            local beam = Instance.new("Beam")
            beam.Name = "Bone_" .. i
            beam.Attachment0 = a0
            beam.Attachment1 = a1
            beam.Color = ColorSequence.new(skeletonColor)
            beam.Width0 = 0.08
            beam.Width1 = 0.08
            beam.FaceCamera = true
            beam.LightEmission = 1
            beam.LightInfluence = 0
            beam.Transparency = NumberSequence.new(0.15)
            beam.Parent = espFolder
        end
    end

    local hpGui = Instance.new("BillboardGui")
    hpGui.Name = "HPBar"
    hpGui.Size = UDim2.new(0, 140, 0, 46)
    hpGui.StudsOffset = Vector3.new(0, 3.2, 0)
    hpGui.AlwaysOnTop = true
    hpGui.Adornee = head
    hpGui.MaxDistance = 800
    hpGui.Parent = espFolder

    local nameText = Instance.new("TextLabel")
    nameText.Size = UDim2.new(1, 0, 0, 16)
    nameText.Position = UDim2.new(0, 0, 0, 0)
    nameText.BackgroundTransparency = 1
    nameText.TextColor3 = Color3.fromRGB(255, 235, 235)
    nameText.TextStrokeTransparency = 0.35
    nameText.Font = Enum.Font.GothamBold
    nameText.TextSize = 12
    nameText.Text = p.DisplayName or p.Name
    nameText.Parent = hpGui

    local hpBg = Instance.new("Frame")
    hpBg.Size = UDim2.new(1, 0, 0, 8)
    hpBg.Position = UDim2.new(0, 0, 0, 18)
    hpBg.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
    hpBg.BackgroundTransparency = 0.25
    hpBg.BorderSizePixel = 0
    hpBg.Parent = hpGui
    Instance.new("UICorner", hpBg).CornerRadius = UDim.new(0, 4)

    local hpFill = Instance.new("Frame")
    hpFill.Size = UDim2.new(1, 0, 1, 0)
    hpFill.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
    hpFill.BorderSizePixel = 0
    hpFill.Parent = hpBg
    Instance.new("UICorner", hpFill).CornerRadius = UDim.new(0, 4)

    local infoText = Instance.new("TextLabel")
    infoText.Size = UDim2.new(1, 0, 0, 16)
    infoText.Position = UDim2.new(0, 0, 0, 28)
    infoText.BackgroundTransparency = 1
    infoText.TextColor3 = Color3.fromRGB(220, 240, 255)
    infoText.TextStrokeTransparency = 0.35
    infoText.Font = Enum.Font.GothamMedium
    infoText.TextSize = 11
    infoText.Parent = hpGui

    local function refreshHP()
        if isTeammate(p) then
            clearESP(char)
            return
        end
        local maxHP = math.max(hum.MaxHealth, 1)
        local hp = math.clamp(hum.Health, 0, maxHP)
        local ratio = hp / maxHP
        hpFill.Size = UDim2.new(ratio, 0, 1, 0)
        if ratio > 0.6 then
            hpFill.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
        elseif ratio > 0.3 then
            hpFill.BackgroundColor3 = Color3.fromRGB(255, 205, 40)
        else
            hpFill.BackgroundColor3 = Color3.fromRGB(255, 65, 65)
        end

        local dist = 0
        local myRoot = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if myRoot then
            dist = math.floor((myRoot.Position - root.Position).Magnitude)
        end
        infoText.Text = string.format("%.0f/%.0f  •  %dm", hp, maxHP, dist)
    end

    refreshHP()
    local hpConn = hum.HealthChanged:Connect(refreshHP)
    local maxConn = hum:GetPropertyChangedSignal("MaxHealth"):Connect(refreshHP)
    local teamConn = p:GetPropertyChangedSignal("Team"):Connect(function()
        if isTeammate(p) then
            clearESP(char)
        elseif CONFIG.Highlight then
            createSkeletonESP(char, p)
        end
    end)

    task.spawn(function()
        while espFolder.Parent do
            refreshHP()
            task.wait(0.25)
        end
        if hpConn then hpConn:Disconnect() end
        if maxConn then maxConn:Disconnect() end
        if teamConn then teamConn:Disconnect() end
    end)
end

local function applyESP(p, char)
    if isTeammate(p) or not char then
        clearESP(char)
        return
    end
    if CONFIG.Highlight then
        task.spawn(function()
            char:WaitForChild("HumanoidRootPart", 5)
            char:WaitForChild("Head", 5)
            if CONFIG.Highlight and char.Parent and not isTeammate(p) then
                createSkeletonESP(char, p)
            end
        end)
    else
        clearESP(char)
    end
end

-- ==================== 나머지 기능들 ====================

createToggle("ESP (적군 스켈레톤 + HP)", function(state)
    CONFIG.Highlight = state
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= localPlayer and p.Character then
            applyESP(p, p.Character)
        end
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

-- ==================== 초고속 + 강력 락 에임봇 시스템 (극한 속도) ====================
local AIM_LOCK_STICKY = true
local AIM_DEADZONE_PX = 0.4 -- 미세 떨림만 커트
local AIM_MAX_MOVE_PX = 1400 -- 큰 스냅 허용 상한 (환경에 따라 900~1800 조절)
local AIM_MAX_FOV_PX = 1200 -- 화면 중앙 기준 최대 포착 반경
local AIM_SNAP_PASSES = 2 -- 프레임당 보정 횟수 (1~2, 2는 잔여 오차 추가 압축)

local lockedTarget = nil

local function isValidAimTarget(p)
    if not p or p == localPlayer or isTeammate(p) then
        return false
    end
    local char = p.Character
    if not char then
        return false
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then
        return false
    end
    local part = char:FindFirstChild(CONFIG.AimPart) or char:FindFirstChild("Head")
    if not part or not part:IsA("BasePart") then
        return false
    end

    local cam = Workspace.CurrentCamera
    if not cam then
        return false
    end
    local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
    if not onScreen or screenPos.Z <= 0 then
        return false
    end

    local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
    local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
    return dist <= AIM_MAX_FOV_PX, part, screenPos
end

local function getClosestPlayer()
    local cam = Workspace.CurrentCamera
    if not cam then
        return nil, nil
    end
    local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)

    -- 1) 기존 락 대상 유지 (강한 Lock)
    if AIM_LOCK_STICKY and lockedTarget then
        local ok, part = isValidAimTarget(lockedTarget)
        if ok and part then
            return lockedTarget, part
        end
        lockedTarget = nil
    end

    -- 2) 새 적군 탐색
    local closest, closestPart = nil, nil
    local shortest = AIM_MAX_FOV_PX

    for _, p in ipairs(Players:GetPlayers()) do
        local ok, part, screenPos = isValidAimTarget(p)
        if ok and part and screenPos then
            local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
            if dist < shortest then
                shortest = dist
                closest = p
                closestPart = part
            end
        end
    end

    lockedTarget = closest
    return closest, closestPart
end

local function safeMouseMoveRel(dx, dy)
    if type(mousemoverel) ~= "function" then
        return
    end
    if dx ~= dx or dy ~= dy or math.abs(dx) == math.huge or math.abs(dy) == math.huge then
        return
    end
    local cx = math.clamp(dx, -AIM_MAX_MOVE_PX, AIM_MAX_MOVE_PX)
    local cy = math.clamp(dy, -AIM_MAX_MOVE_PX, AIM_MAX_MOVE_PX)
    if math.abs(cx) < 0.01 and math.abs(cy) < 0.01 then
        return
    end
    pcall(mousemoverel, cx, cy)
end

RunService.RenderStepped:Connect(function()
    if not (CONFIG.Aimbot and CONFIG.Aiming) then
        lockedTarget = nil
        return
    end

    camera = Workspace.CurrentCamera
    if not camera then
        return
    end

    local target, targetPart = getClosestPlayer()
    if not target or not targetPart then
        return
    end

    local smoothness = math.clamp(tonumber(CONFIG.Smoothness) or 1.0, 0.05, 1.0)
    local passes = math.clamp(AIM_SNAP_PASSES, 1, 3)

    for i = 1, passes do
        local pos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
        if not onScreen or pos.Z <= 0 then
            lockedTarget = nil
            return
        end

        local screenCenter = Vector2.new(camera.ViewportSize.X * 0.5, camera.ViewportSize.Y * 0.5)
        local diff = Vector2.new(pos.X, pos.Y) - screenCenter

        if diff.Magnitude <= AIM_DEADZONE_PX then
            break
        end

        local gain = (i == 1) and smoothness or (smoothness * 0.5)
        safeMouseMoveRel(diff.X * gain, diff.Y * gain)
    end
end)

local function setupPlayer(p)
    if p == localPlayer then return end
    if p.Character then applyESP(p, p.Character) end
    p.CharacterAdded:Connect(function(char)
        char:WaitForChild("HumanoidRootPart", 5)
        applyESP(p, char)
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
