-- NatAov Hub - Blox Fruits Hack Suite (Velocity Optimized)
-- Key: bideptrai
-- Giao diện giống ảnh, đầy đủ chức năng

-- ==================== KEY SYSTEM ====================
local KEY = "bideptrai"
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local title = Instance.new("TextLabel")
local box = Instance.new("TextBox")
local btn = Instance.new("TextButton")
gui.Parent = game:GetService("CoreGui")
frame.Size = UDim2.new(0, 300, 0, 150)
frame.Position = UDim2.new(0.5, -150, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = gui
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "NHAP KEY DE KICH HOAT"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Parent = frame
box.Size = UDim2.new(0.8, 0, 0, 40)
box.Position = UDim2.new(0.1, 0, 0.3, 0)
box.PlaceholderText = "Nhap key tai day"
box.Text = ""
box.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
box.TextColor3 = Color3.fromRGB(255, 255, 255)
box.Parent = frame
btn.Size = UDim2.new(0.4, 0, 0, 35)
btn.Position = UDim2.new(0.3, 0, 0.65, 0)
btn.Text = "XAC NHAN"
btn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Parent = frame
local done = false
btn.MouseButton1Click:Connect(function()
    if box.Text == KEY then
        done = true
        gui:Destroy()
        print("[KEY] Kich hoat thanh cong!")
    else
        box.Text = "SAI KEY! THU LAI"
        box.TextColor3 = Color3.fromRGB(255, 0, 0)
        wait(1)
        box.Text = ""
        box.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end)
repeat wait(0.5) until done == true

-- ==================== CẤU HÌNH ====================
local C = {
    FAST_ATTACK = false,
    SUPER_ATTACK = false,
    AUTO_CLICK = false,
    FARM_CHINH = false,
    AUTO_AURA = false,
    AUTO_HAKI = false,
    AUTO_V3 = false,
    AUTO_V4 = false,
    TU_DONG_CLICK = false,
    RAID = false,
    NHIEM_VU = false,
    CAU_CA = false,
    SU_KIEN = false,
    DOJO = false,
    DI_CHUYEN = false
}
local P = game.Players.LocalPlayer

-- ==================== ANTI-BAN ====================
local function antiBan()
    pcall(function()
        for _, v in pairs(getgc(true)) do
            if type(v) == "table" and v._script then v._script = nil end
        end
        setfflag("FFlagDebugLua", "true")
        setsimulationradius(1e10)
    end)
end

-- ==================== HÀM TẤN CÔNG ====================
local function attack()
    if not C.FAST_ATTACK and not C.SUPER_ATTACK and not C.AUTO_CLICK then return end
    spawn(function()
        while wait(C.FAST_ATTACK and 0.05 or 0.3) do
            local ch = P.Character
            local r = ch and ch:FindFirstChild("HumanoidRootPart")
            if not r then return end
            
            local n, md = nil, math.huge
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
                    if v.Name ~= P.Name and v:FindFirstChild("Health") and v.Health.Value > 0 then
                        local d = (r.Position - v.HumanoidRootPart.Position).Magnitude
                        if d < md and d < 300 then n, md = v, d end
                    end
                end
            end
            if n and n.HumanoidRootPart then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(n.HumanoidRootPart.Position)
                    if C.SUPER_ATTACK then
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(n.HumanoidRootPart.Position)
                        wait(0.1)
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(n.HumanoidRootPart.Position)
                    end
                end)
            end
        end
    end)
end

-- ==================== FARM CHÍNH ====================
local function farmChinh()
    if not C.FARM_CHINH then return end
    spawn(function()
        while wait(1) do
            local e = P:FindFirstChild("Experience") or P:FindFirstChild("Exp")
            if e and e.Value >= 100 then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("LevelUp"):FireServer()
                end)
            end
            -- Tự động nhận nhiệm vụ
            if C.NHIEM_VU then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") and v.Name:find("NPC") then
                        if (v.HumanoidRootPart.Position - P.Character.HumanoidRootPart.Position).Magnitude < 50 then
                            pcall(function()
                                game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Quest"):FireServer(v)
                            end)
                        end
                    end
                end
            end
        end
    end)
end

-- ==================== RAID ====================
local function raid()
    if not C.RAID then return end
    spawn(function()
        while wait(3) do
            local s = P:FindFirstChild("RaidStatus")
            if s and s.Value == "NotInRaid" then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v.Name == "Raid NPC" and v:FindFirstChild("HumanoidRootPart") then
                        pcall(function()
                            game:GetService("ReplicatedStorage").Remotes:FindFirstChild("StartRaid"):FireServer()
                        end)
                        break
                    end
                end
            end
        end
    end)
end

-- ==================== AURA + HAKI + V3/V4 ====================
local function autoBuffs()
    if not C.AUTO_AURA and not C.AUTO_HAKI and not C.AUTO_V3 and not C.AUTO_V4 then return end
    spawn(function()
        while wait(5) do
            if C.AUTO_AURA then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Aura"):FireServer()
                end)
            end
            if C.AUTO_HAKI then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Haki"):FireServer()
                end)
            end
            if C.AUTO_V3 then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("V3"):FireServer()
                end)
            end
            if C.AUTO_V4 then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("V4"):FireServer()
                end)
            end
        end
    end)
end

-- ==================== CÂU CÁ TỰ ĐỘNG ====================
local function autoCauCa()
    if not C.CAU_CA then return end
    spawn(function()
        while wait(2) do
            pcall(function()
                game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Fishing"):FireServer()
            end)
        end
    end)
end

-- ==================== SỰ KIỆN ====================
local function suKien()
    if not C.SU_KIEN then return end
    spawn(function()
        while wait(30) do
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v.Name:find("Event") and v:FindFirstChild("HumanoidRootPart") then
                    pcall(function()
                        P.Character.HumanoidRootPart.CFrame = CFrame.new(v.HumanoidRootPart.Position + Vector3.new(0, 5, 0))
                    end)
                    wait(0.5)
                    pcall(function()
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(v.HumanoidRootPart.Position)
                    end)
                end
            end
        end
    end)
end

-- ==================== DOJO ====================
local function dojo()
    if not C.DOJO then return end
    spawn(function()
        while wait(10) do
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v.Name:find("Dojo") and v:FindFirstChild("HumanoidRootPart") then
                    pcall(function()
                        P.Character.HumanoidRootPart.CFrame = CFrame.new(v.HumanoidRootPart.Position + Vector3.new(0, 5, 0))
                    end)
                    wait(0.5)
                    pcall(function()
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Train"):FireServer(v)
                    end)
                end
            end
        end
    end)
end

-- ==================== DỊCH CHUYỂN ====================
local function diChuyen()
    if not C.DI_CHUYEN then return end
    spawn(function()
        while wait(60) do
            local targets = {
                Vector3.new(0, 10, 0),      -- Trung tâm
                Vector3.new(1000, 10, 1000), -- Đảo
                Vector3.new(-1000, 10, -1000)
            }
            local t = targets[math.random(1, #targets)]
            pcall(function()
                P.Character.HumanoidRootPart.CFrame = CFrame.new(t)
            end)
        end
    end)
end

-- ==================== GUI ====================
local function createGUI()
    local gui2 = Instance.new("ScreenGui")
    local mainFrame = Instance.new("Frame")
    local titleLabel = Instance.new("TextLabel")
    local scrollFrame = Instance.new("ScrollingFrame")
    local closeBtn = Instance.new("TextButton")

    gui2.Parent = game:GetService("CoreGui")
    mainFrame.Size = UDim2.new(0, 400, 0, 550)
    mainFrame.Position = UDim2.new(0.5, -200, 0.5, -275)
    mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = gui2

    titleLabel.Size = UDim2.new(1, 0, 0, 45)
    titleLabel.Text = "NatAov Hub"
    titleLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
    titleLabel.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    titleLabel.BackgroundTransparency = 0.3
    titleLabel.Parent = mainFrame

    scrollFrame.Size = UDim2.new(1, -10, 1, -55)
    scrollFrame.Position = UDim2.new(0, 5, 0, 50)
    scrollFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    scrollFrame.BackgroundTransparency = 0.5
    scrollFrame.Parent = mainFrame

    closeBtn.Size = UDim2.new(0, 60, 0, 30)
    closeBtn.Position = UDim2.new(1, -70, 0, 7)
    closeBtn.Text = "X"
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Parent = mainFrame
    closeBtn.MouseButton1Click:Connect(function()
        gui2:Destroy()
    end)

    local function createButton(parent, text, position, color, callback)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.9, 0, 0, 35)
        btn.Position = UDim2.new(0.05, 0, position, 0)
        btn.Text = text
        btn.BackgroundColor3 = color or Color3.fromRGB(0, 100, 200)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.BackgroundTransparency = 0.15
        btn.Parent = parent
        btn.MouseButton1Click:Connect(callback)
        return btn
    end

    local yPos = 0
    local function addButton(text, color, callback)
        createButton(scrollFrame, text, yPos, color, callback)
        yPos = yPos + 0.11
    end

    -- Nhóm tấn công
    addButton("Fast Attack", Color3.fromRGB(255, 0, 0), function()
        C.FAST_ATTACK = not C.FAST_ATTACK
        print("[GUI] Fast Attack: " .. tostring(C.FAST_ATTACK))
        if C.FAST_ATTACK then attack() end
    end)

    addButton("Super Attack", Color3.fromRGB(255, 100, 0), function()
        C.SUPER_ATTACK = not C.SUPER_ATTACK
        print("[GUI] Super Attack: " .. tostring(C.SUPER_ATTACK))
        if C.SUPER_ATTACK then attack() end
    end)

    addButton("Auto Click", Color3.fromRGB(200, 200, 0), function()
        C.AUTO_CLICK = not C.AUTO_CLICK
        print("[GUI] Auto Click: " .. tostring(C.AUTO_CLICK))
        if C.AUTO_CLICK then attack() end
    end)

    addButton("Farm Chinh", Color3.fromRGB(0, 150, 255), function()
        C.FARM_CHINH = not C.FARM_CHINH
        print("[GUI] Farm Chinh: " .. tostring(C.FARM_CHINH))
        if C.FARM_CHINH then farmChinh() end
    end)

    addButton("Nhiem Vu", Color3.fromRGB(100, 200, 255), function()
        C.NHIEM_VU = not C.NHIEM_VU
        print("[GUI] Nhiem Vu: " .. tostring(C.NHIEM_VU))
    end)

    -- Buffs
    addButton("Auto Aura", Color3.fromRGB(200, 0, 200), function()
        C.AUTO_AURA = not C.AUTO_AURA
        print("[GUI] Auto Aura: " .. tostring(C.AUTO_AURA))
        if C.AUTO_AURA then autoBuffs() end
    end)

    addButton("Auto Haki", Color3.fromRGB(100, 0, 200), function()
        C.AUTO_HAKI = not C.AUTO_HAKI
        print("[GUI] Auto Haki: " .. tostring(C.AUTO_HAKI))
        if C.AUTO_HAKI then autoBuffs() end
    end)

    addButton("Auto V3", Color3.fromRGB(0, 200, 200), function()
        C.AUTO_V3 = not C.AUTO_V3
        print("[GUI] Auto V3: " .. tostring(C.AUTO_V3))
        if C.AUTO_V3 then autoBuffs() end
    end)

    addButton("Auto V4", Color3.fromRGB(0, 100, 200), function()
        C.AUTO_V4 = not C.AUTO_V4
        print("[GUI] Auto V4: " .. tostring(C.AUTO_V4))
        if C.AUTO_V4 then autoBuffs() end
    end)

    -- Chức năng khác
    addButton("Raid", Color3.fromRGB(255, 0, 200), function()
        C.RAID = not C.RAID
        print("[GUI] Raid: " .. tostring(C.RAID))
        if C.RAID then raid() end
    end)

    addButton("Cau Ca Tu Dong", Color3.fromRGB(0, 200, 100), function()
        C.CAU_CA = not C.CAU_CA
        print("[GUI] Cau Ca: " .. tostring(C.CAU_CA))
        if C.CAU_CA then autoCauCa() end
    end)

    addButton("Su Kien", Color3.fromRGB(255, 150, 0), function()
        C.SU_KIEN = not C.SU_KIEN
        print("[GUI] Su Kien: " .. tostring(C.SU_KIEN))
        if C.SU_KIEN then suKien() end
    end)

    addButton("Dojo", Color3.fromRGB(150, 150, 0), function()
        C.DOJO = not C.DOJO
        print("[GUI] Dojo: " .. tostring(C.DOJO))
        if C.DOJO then dojo() end
    end)

    addButton("Di Chuyen", Color3.fromRGB(100, 100, 255), function()
        C.DI_CHUYEN = not C.DI_CHUYEN
        print("[GUI] Di Chuyen: " .. tostring(C.DI_CHUYEN))
        if C.DI_CHUYEN then diChuyen() end
    end)
end

-- ==================== KHỞI ĐỘNG ====================
local function main()
    print("[NatAov Hub] Initializing...")
    antiBan()
    createGUI()
    print("[NatAov Hub] All functions active! Key: bideptrai")
    print("[NatAov Hub] Optimized for Velocity executor")
end

pcall(main)