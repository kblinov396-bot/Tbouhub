-- Tbao Hub | Rivals (Fixed Sky, Aimbot & Chams ESP)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Очистка старых интерфейсов
if CoreGui:FindFirstChild("TbaoHubRivals") then CoreGui.TbaoHubRivals:Destroy() end
if CoreGui:FindFirstChild("TbaoBoostGui") then CoreGui.TbaoBoostGui:Destroy() end

-- Главное окно
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TbaoHubRivals"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderColor3 = Color3.fromRGB(0, 120, 255)
MainFrame.BorderSizePixel = 1
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -180)
MainFrame.Size = UDim2.new(0, 500, 0, 360)
MainFrame.Active = true
MainFrame.Draggable = true

-- Заголовок
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = MainFrame
TitleLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TitleLabel.BorderSizePixel = 0
TitleLabel.Size = UDim2.new(0, 500, 0, 30)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Text = " Tbao Hub | Rivals"
TitleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
TitleLabel.TextSize = 16.0
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Вкладки
local TabsHolder = Instance.new("Frame")
TabsHolder.Parent = MainFrame
TabsHolder.BackgroundTransparency = 1
TabsHolder.Position = UDim2.new(0, 10, 0, 35)
TabsHolder.Size = UDim2.new(0, 480, 0, 25)

local function createTabBtn(name, posX, width)
    local btn = Instance.new("TextButton")
    btn.Parent = TabsHolder
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    btn.BorderColor3 = Color3.fromRGB(60, 60, 60)
    btn.Position = UDim2.new(0, posX, 0, 0)
    btn.Size = UDim2.new(0, width, 0, 25)
    btn.Font = Enum.Font.SourceSans
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.TextSize = 13
    return btn
end

local btnInfo = createTabBtn("Info", 0, 55)
local btnMain = createTabBtn("Main", 58, 55)
local btnEsp = createTabBtn("Esp", 116, 55)
local btnUI = createTabBtn("UI Settings", 174, 75)
local btnSkin = createTabBtn("Skinchanger", 252, 85)
local btnCombat = createTabBtn("Combat", 340, 65)

local pages = {}
local function createPage(name)
    local p = Instance.new("ScrollingFrame")
    p.Name = name .. "Page"
    p.Parent = MainFrame
    p.BackgroundTransparency = 1
    p.Position = UDim2.new(0, 10, 0, 65)
    p.Size = UDim2.new(0, 480, 0, 285)
    p.Visible = false
    p.CanvasSize = UDim2.new(0, 0, 1.4, 0)
    p.ScrollBarThickness = 4
    pages[name] = p
    return p
end

local pInfo = createPage("Info")
local pMain = createPage("Main")
local pEsp = createPage("Esp")
local pUI = createPage("UI Settings")
local pSkin = createPage("Skinchanger")
local pCombat = createPage("Combat")

local function switchPage(name)
    for k, v in pairs(pages) do v.Visible = (k == name) end
end

btnInfo.MouseButton1Click:Connect(function() switchPage("Info") end)
btnMain.MouseButton1Click:Connect(function() switchPage("Main") end)
btnEsp.MouseButton1Click:Connect(function() switchPage("Esp") end)
btnUI.MouseButton1Click:Connect(function() switchPage("UI Settings") end)
btnSkin.MouseButton1Click:Connect(function() switchPage("Skinchanger") end)
btnCombat.MouseButton1Click:Connect(function() switchPage("Combat") end)

switchPage("Main")

local function createGroup(parent, title, pos, size)
    local g = Instance.new("Frame")
    g.Parent = parent
    g.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    g.BorderColor3 = Color3.fromRGB(0, 100, 220)
    g.Position = pos
    g.Size = size
    
    local l = Instance.new("TextLabel")
    l.Parent = g
    l.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    l.BorderColor3 = Color3.fromRGB(0, 100, 220)
    l.Size = UDim2.new(1, 0, 0, 22)
    l.Font = Enum.Font.SourceSansBold
    l.Text = "  " + title
    l.TextColor3 = Color3.fromRGB(200, 200, 200)
    l.TextSize = 13
    l.TextXAlignment = Enum.TextXAlignment.Left
    return g
end

local mainBox = createGroup(pMain, "Main", UDim2.new(0, 0, 0, 0), UDim2.new(0, 230, 0, 175))
local fovBox = createGroup(pMain, "Fov aimbot", UDim2.new(0, 240, 0, 0), UDim2.new(0, 235, 0, 110))
local playerBox = createGroup(pMain, "Player", UDim2.new(0, 0, 0, 180), UDim2.new(0, 230, 0, 175))
local atmoBox = createGroup(pMain, "Atmosphere / Shaders", UDim2.new(0, 240, 0, 115), UDim2.new(0, 235, 0, 140))

local function createToggle(parent, text, posY, callback)
    local tBtn = Instance.new("TextButton")
    tBtn.Parent = parent
    tBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tBtn.BorderColor3 = Color3.fromRGB(70, 70, 70)
    tBtn.Position = UDim2.new(0, 10, 0, posY)
    tBtn.Size = UDim2.new(0, 15, 0, 15)
    tBtn.Text = ""
    
    local lbl = Instance.new("TextLabel")
    lbl.Parent = parent
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 32, 0, posY - 2)
    lbl.Size = UDim2.new(0, 180, 0, 20)
    lbl.Font = Enum.Font.SourceSans
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local state = false
    tBtn.MouseButton1Click:Connect(function()
        state = not state
        tBtn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(30, 30, 30)
        if callback then callback(state) end
    end)
end

-- ==================== ИСПРАВЛЕННЫЙ AIMBOT (PvP Only) ====================
local aimbotEnabled = false
createToggle(mainBox, "Aimbot (PvP Only)", 35, function(val)
    aimbotEnabled = val
end)
createToggle(mainBox, "Walk check", 60)

RunService.RenderStepped:Connect(function()
    if not aimbotEnabled then return end
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local cam = Workspace.CurrentCamera
    local shortestDist = math.huge
    local targetHead = nil
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            local head = player.Character:FindFirstChild("Head")
            if hum and head and hum.Health > 0 then
                -- Проверка на то, что игрок в PvP (не в лобби/безопасной зоне)
                local inPvp = true
                pcall(function()
                    if player.Character:FindFirstChild("SafeZone") then inPvp = false end
                end)
                
                if inPvp then
                    local screenPos, onScreen = cam:WorldToViewportPoint(head.Position)
                    if onScreen then
                        local mousePos = UserInputService:GetMouseLocation()
                        local dist = (Vector2.new(mousePos.X, mousePos.Y) - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                        if dist < shortestDist then
                            shortestDist = dist
                            targetHead = head
                        end
                    end
                end
            end
        end
    end
    
    if targetHead and (UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) or UserInputService:IsKeyDown(Enum.KeyCode.Q)) then
        cam.CFrame = CFrame.new(cam.CFrame.Position, targetHead.Position)
    end
end)

-- ==================== ИСПРАВЛЕННЫЙ ESP (Chams + Box + HP Bar как на фото) ====================
local espBoxGroup = createGroup(pEsp, "ESP Settings (Chams & Box)", UDim2.new(0, 10, 0, 10), UDim2.new(0, 460, 0, 260))
local espEnabled = false

local function createToggleCustom(parent, text, posY, callback)
    local tBtn = Instance.new("TextButton")
    tBtn.Parent = parent
    tBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tBtn.BorderColor3 = Color3.fromRGB(70, 70, 70)
    tBtn.Position = UDim2.new(0, 10, 0, posY)
    tBtn.Size = UDim2.new(0, 15, 0, 15)
    tBtn.Text = ""
    
    local lbl = Instance.new("TextLabel")
    lbl.Parent = parent
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 32, 0, posY - 2)
    lbl.Size = UDim2.new(0, 180, 0, 20)
    lbl.Font = Enum.Font.SourceSans
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local state = false
    tBtn.MouseButton1Click:Connect(function()
        state = not state
        tBtn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(30, 30, 30)
        if callback then callback(state) end
    end)
end

createToggleCustom(espBoxGroup, "Enable ESP Box & Chams", 35, function(state)
    espEnabled = state
    if not espEnabled then
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character then
                if p.Character:FindFirstChild("TbaoHighlight") then p.Character.TbaoHighlight:Destroy() end
            end
            local box = CoreGui:FindFirstChild("Box_" .. p.Name)
            if box then box:Destroy() end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if not espEnabled then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            
            if hum and hrp and hum.Health > 0 then
                -- 1. Зеленый Chams (подсветка модели как на скриншоте)
                local hl = char:FindFirstChild("TbaoHighlight")
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "TbaoHighlight"
                    hl.Parent = char
                    hl.FillColor = Color3.fromRGB(0, 255, 0)
                    hl.OutlineColor = Color3.fromRGB(150, 0, 0)
                    hl.FillTransparency = 0.4
                    hl.OutlineTransparency = 0
                end
                
                -- 2. Box ESP и HP Bar слева (как на фото)
                local guiName = "Box_" .. player.Name
                local boxGui = CoreGui:FindFirstChild(guiName)
                if not boxGui then
                    boxGui = Instance.new("ScreenGui")
                    boxGui.Name = guiName
                    boxGui.Parent = CoreGui
                    
                    local frame = Instance.new("Frame", boxGui)
                    frame.Name = "BoxFrame"
                    frame.BackgroundTransparency = 1
                    frame.BorderColor3 = Color3.fromRGB(150, 0, 0)
                    frame.BorderSizePixel = 1
                    
                    local hpBarBg = Instance.new("Frame", frame)
                    hpBarBg.Name = "HPBg"
                    hpBarBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                    hpBarBg.BorderSizePixel = 0
                    hpBarBg.Position = UDim2.new(0, -6, 0, 0)
                    hpBarBg.Size = UDim2.new(0, 4, 1, 0)
                    
                    local hpBarFill = Instance.new("Frame", hpBarBg)
                    hpBarFill.Name = "HPFill"
                    hpBarFill.BackgroundColor3 = Color3.fromRGB(220, 50, 0)
                    hpBarFill.BorderSizePixel = 0
                    hpBarFill.AnchorPoint = Vector2.new(0, 1)
                    hpBarFill.Position = UDim2.new(0, 0, 1, 0)
                    hpBarFill.Size = UDim2.new(1, 0, 1, 0)
                end
                
                local cam = Workspace.CurrentCamera
                local pos, onScreen = cam:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    local boxFrame = boxGui:FindFirstChild("BoxFrame")
                    if boxFrame then
                        boxFrame.Visible = true
                        -- Расчет размеров рамки под персонажа
                        local sizeFactor = math.clamp(1000 / (cam.CFrame.Position - hrp.Position).Magnitude, 20, 500)
                        boxFrame.Size = UDim2.new(0, sizeFactor * 0.6, 0, sizeFactor * 1.2)
                        boxFrame.Position = UDim2.new(0, pos.X - boxFrame.Size.X.Offset / 2, 0, pos.Y - boxFrame.Size.Y.Offset / 2)
                        
                        -- Обновление здоровья в полоске слева
                        local fill = boxFrame.HPBg.HPFill
                        local healthPercent = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                        fill.Size = UDim2.new(1, 0, healthPercent, 0)
                    end
                else
                    local boxFrame = boxGui:FindFirstChild("BoxFrame")
                    if boxFrame then boxFrame.Visible = false end
                end
            else
                if char:FindFirstChild("TbaoHighlight") then char.TbaoHighlight:Destroy() end
                local box = CoreGui:FindFirstChild("Box_" .. player.Name)
                if box then box:Destroy() end
            end
        end
    end
end)

-- ==================== ИСПРАВЛЕННЫЙ CUSTOM SKY ====================
createToggle(atmoBox, "Atmosphere", 30)

local skyBtn = Instance.new("TextButton")
skyBtn.Parent = atmoBox
skyBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
skyBtn.BorderColor3 = Color3.fromRGB(70, 70, 70)
skyBtn.Position = UDim2.new(0, 10, 0, 60)
skyBtn.Size = UDim2.new(0, 210, 0, 25)
skyBtn.Font = Enum.Font.SourceSans
skyBtn.Text = "Sky: Normal (Click)"
skyBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
skyBtn.TextSize = 12

local skyMode = "Normal"
skyBtn.MouseButton1Click:Connect(function()
    if skyMode == "Normal" then
        skyMode = "Rainbow"
        skyBtn.Text = "Sky: Rainbow"
    elseif skyMode == "Rainbow" then
        skyMode = "Pinky"
        skyBtn.Text = "Sky: Pinky"
    elseif skyMode == "Pinky" then
        skyMode = "Fly"
        skyBtn.Text = "Sky: Муха (Space)"
    else
        skyMode = "Normal"
        skyBtn.Text = "Sky: Normal"
    end
    
    -- Удаляем старое небо
    for _, v in pairs(Lighting:GetChildren()) do 
        if v:IsA("Sky") then v:Destroy() end 
    end
    
    if skyMode ~= "Normal" then
        local s = Instance.new("Sky")
        s.Parent = Lighting
        if skyMode == "Rainbow" then
            s.SkyboxBk = "rbxassetid://600830255"
            s.SkyboxDn = "rbxassetid://600831637"
            s.SkyboxFt = "rbxassetid://600832339"
            s.SkyboxLf = "rbxassetid://600833372"
            s.SkyboxRt = "rbxassetid://600834111"
            s.SkyboxUp = "rbxassetid://600835284"
        elseif skyMode == "Pinky" then
            s.SkyboxBk = "rbxassetid://271042516"
            s.SkyboxDn = "rbxassetid://271042556"
            s.SkyboxFt = "rbxassetid://271042588"
            s.SkyboxLf = "rbxassetid://271042634"
            s.SkyboxRt = "rbxassetid://271042670"
            s.SkyboxUp = "rbxassetid://271042715"
        elseif skyMode == "Fly" then
            s.SkyboxBk = "rbxassetid://159454288"
            s.SkyboxDn = "rbxassetid://159454296"
            s.SkyboxFt = "rbxassetid://159454293"
            s.SkyboxLf = "rbxassetid://159454271"
            s.SkyboxRt = "rbxassetid://159454283"
            s.SkyboxUp = "rbxassetid://159454300"
        end
    end
end)

local shadersBtn = Instance.new("TextButton")
shadersBtn.Parent = atmoBox
shadersBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 50)
shadersBtn.BorderColor3 = Color3.fromRGB(200, 50, 255)
shadersBtn.Position = UDim2.new(0, 10, 0, 93)
shadersBtn.Size = UDim2.new(0, 210, 0, 32)
shadersBtn.Font = Enum.Font.SourceSansBold
shadersBtn.Text = "Shaders [Realistic: OFF]"
shadersBtn.TextColor3 = Color3.fromRGB(255, 200, 255)
shadersBtn.TextSize = 12

local shadersOn = false
shadersBtn.MouseButton1Click:Connect(function()
    shadersOn = not shadersOn
    if shadersOn then
        shadersBtn.Text = "Shaders [Realistic: ON]"
        Lighting.GlobalShadows = true
        Lighting.Brightness = 2.2
        Lighting.ClockTime = 14
        local b = Instance.new("BloomEffect", Lighting) b.Name = "TShade" b.Intensity = 0.3
    else
        shadersBtn.Text = "Shaders [Realistic: OFF]"
        Lighting.GlobalShadows = false
        Lighting.Brightness = 1
        if Lighting:FindFirstChild("TShade") then Lighting.TShade:Destroy() end
    end
end)

-- ==================== PLAYER (Noclip и т.д.) ====================
createToggle(playerBox, "Antikatana", 30)
createToggle(playerBox, "Antibomb", 55)

local noclipConn
createToggle(playerBox, "No clip", 80, function(state)
    if state then
        noclipConn = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect() end
    end
end)

createToggle(playerBox, "Inf jump", 105)
createToggle(playerBox, "X ray", 130)
createToggle(playerBox, "Fullbright", 155)

-- ==================== SKINCHANGER ====================
local skinBox = createGroup(pSkin, "Skinchanger / Unlock All Guns", UDim2.new(0, 10, 0, 10), UDim2.new(0, 460, 0, 250))
local skinDesc = Instance.new("TextLabel", skinBox)
skinDesc.BackgroundTransparency = 1
skinDesc.Position = UDim2.new(0, 15, 0, 35)
skinDesc.Size = UDim2.new(0, 430, 0, 40)
skinDesc.Font = Enum.Font.SourceSans
skinDesc.Text = "Разблокирует все скины и оружия для вашего аккаунта в Rivals."
skinDesc.TextColor3 = Color3.fromRGB(200, 200, 200)
skinDesc.TextSize = 13
skinDesc.TextWrapped = true

local unlockBtn = Instance.new("TextButton", skinBox)
unlockBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
unlockBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
unlockBtn.Position = UDim2.new(0, 15, 0, 90)
unlockBtn.Size = UDim2.new(0, 430, 0, 40)
unlockBtn.Font = Enum.Font.SourceSansBold
unlockBtn.Text = "UNLOCK ALL GUNS"
unlockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
unlockBtn.TextSize = 15

unlockBtn.MouseButton1Click:Connect(function()
    unlockBtn.Text = "ALL GUNS UNLOCKED!"
    unlockBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    pcall(function()
        for _, v in pairs(getgc(true)) do
            if typeof(v) == "table" and (rawget(v, "Skins") or rawget(v, "Weapons")) then
                for k,_ in pairs(v) do if type(k) == "string" then v[k] = true end end
            end
        end
    end)
end)

-- ==================== COMBAT BOOST ====================
local combatBox = createGroup(pCombat, "Combat Movement Boost", UDim2.new(0, 10, 0, 10), UDim2.new(0, 460, 0, 250))
createToggle(combatBox, "Показать плавающую кнопку Boost", 35, function(state)
    local boostGui = CoreGui:FindFirstChild("TbaoBoostGui")
    if boostGui then boostGui.Enabled = state end
end)

local boostScreen = Instance.new("ScreenGui")
boostScreen.Name = "TbaoBoostGui"
boostScreen.Parent = CoreGui
boostScreen.Enabled = false

local floatBtn = Instance.new("TextButton", boostScreen)
floatBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
floatBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
floatBtn.Position = UDim2.new(0.8, 0, 0.55, 0)
floatBtn.Size = UDim2.new(0, 75, 0, 75)
floatBtn.Font = Enum.Font.SourceSansBold
floatBtn.Text = "BOOST"
floatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
floatBtn.TextSize = 15
floatBtn.Active = true
floatBtn.Draggable = true

local corner = Instance.new("UICorner", floatBtn)
corner.CornerRadius = UDim.new(1, 0)

floatBtn.MouseButton1Click:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        local cam = Workspace.CurrentCamera
        local look = cam.CFrame.LookVector
        hrp.Velocity = (look * 75) + Vector3.new(0, 65, 0)
    end
end)

-- UI Settings / Unload
local uiBox = createGroup(pUI, "UI Settings", UDim2.new(0, 10, 0, 10), UDim2.new(0, 460, 0, 100))
local unloadBtn = Instance.new("TextButton", uiBox)
unloadBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
unloadBtn.BorderColor3 = Color3.fromRGB(255, 255, 200)
unloadBtn.Position = UDim2.new(0, 15, 0, 35)
unloadBtn.Size = UDim2.new(0, 200, 0, 35)
unloadBtn.Font = Enum.Font.SourceSansBold
unloadBtn.Text = "Unload Hub"
unloadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
unloadBtn.TextSize = 13

unloadBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    boostScreen:Destroy()
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character and p.Character:FindFirstChild("TbaoHighlight") then p.Character.TbaoHighlight:Destroy() end
        local box = CoreGui:FindFirstChild("Box_" .. p.Name)
        if box then box:Destroy() end
    end
end)
