-- [[ DUCK KEY SYSTEM: TRUE 1:1 DESIGN ]] --

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local HitboxEnabled = false
local HitboxSize = 10
local correctKey = "duckladno"

----------------------------------------------------------------
-- [ ИНТЕРФЕЙС ]
----------------------------------------------------------------

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "DuckKeySystem"
KeyGui.ResetOnSpawn = false
KeyGui.Parent = game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")

-- Белая основа
local baza = Instance.new("Frame")
baza.Name = "baza"
baza.Parent = KeyGui
baza.BackgroundColor3 = Color3.new(1, 1, 1)
baza.BorderSizePixel = 0
baza.Position = UDim2.new(0.5, -250, 0.5, -120)
baza.Size = UDim2.new(0, 500, 0, 240)
Instance.new("UICorner", baza).CornerRadius = UDim.new(0, 12)

-- Уточка (Emoji)
local duckLabel = Instance.new("TextLabel")
duckLabel.Parent = baza
duckLabel.BackgroundTransparency = 1
duckLabel.Position = UDim2.new(0.02, 0, 0.02, 0)
duckLabel.Size = UDim2.new(0, 40, 0, 40)
duckLabel.Text = "🦆"
duckLabel.TextSize = 30
duckLabel.Font = Enum.Font.FredokaOne

-- Кнопки управления (справа сверху)
local closer = Instance.new("TextButton")
closer.Parent = baza
closer.BackgroundColor3 = Color3.fromRGB(160, 163, 167)
closer.Position = UDim2.new(0.91, 0, 0.05, 0)
closer.Size = UDim2.new(0, 32, 0, 32)
closer.Text = "×"
closer.TextColor3 = Color3.new(0, 0, 0)
closer.Font = Enum.Font.FredokaOne
closer.TextSize = 22
Instance.new("UICorner", closer).CornerRadius = UDim.new(0, 8)

local tire = Instance.new("TextButton")
tire.Parent = baza
tire.BackgroundColor3 = Color3.fromRGB(160, 163, 167)
tire.Position = UDim2.new(0.82, 0, 0.05, 0)
tire.Size = UDim2.new(0, 32, 0, 32)
tire.Text = "—"
tire.TextColor3 = Color3.new(0, 0, 0)
tire.Font = Enum.Font.FredokaOne
tire.TextSize = 16
Instance.new("UICorner", tire).CornerRadius = UDim.new(0, 8)

-- Внутренняя серая область
local inner = Instance.new("Frame")
inner.Parent = baza
inner.BackgroundColor3 = Color3.fromRGB(160, 163, 167)
inner.Position = UDim2.new(0.02, 0, 0.22, 0)
inner.Size = UDim2.new(0, 480, 0, 175)
Instance.new("UICorner", inner).CornerRadius = UDim.new(0, 10)

-- Поле ввода
local TextBox = Instance.new("TextBox")
TextBox.Parent = inner
TextBox.BackgroundColor3 = Color3.new(1, 1, 1)
TextBox.Position = UDim2.new(0.5, -125, 0.2, 0)
TextBox.Size = UDim2.new(0, 250, 0, 45)
TextBox.Font = Enum.Font.FredokaOne
TextBox.PlaceholderText = "Enter key..."
TextBox.Text = ""
TextBox.TextSize = 22
Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 10)

-- Кнопка Copy link
local copyBtn = Instance.new("TextButton")
copyBtn.Parent = inner
copyBtn.BackgroundColor3 = Color3.new(1, 1, 1)
copyBtn.Position = UDim2.new(0.05, 0, 0.65, 0)
copyBtn.Size = UDim2.new(0, 200, 0, 45)
copyBtn.Text = "🔗  Copy link"
copyBtn.Font = Enum.Font.FredokaOne
copyBtn.TextSize = 18
Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 10)

-- Кнопка Check key
local checkBtn = Instance.new("TextButton")
checkBtn.Parent = inner
checkBtn.BackgroundColor3 = Color3.new(1, 1, 1)
checkBtn.Position = UDim2.new(0.53, 0, 0.65, 0)
checkBtn.Size = UDim2.new(0, 200, 0, 45)
checkBtn.Text = "🔒  Check key"
checkBtn.Font = Enum.Font.FredokaOne
checkBtn.TextSize = 18
Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0, 10)

----------------------------------------------------------------
-- [ ЛОГИКА ]
----------------------------------------------------------------

local function StartHitboxScript()
    local HitboxGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
    local mf = Instance.new("Frame", HitboxGui)
    mf.Size = UDim2.new(0, 160, 0, 110)
    mf.Position = UDim2.new(0.5, -80, 0.5, -55)
    mf.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    Instance.new("UICorner", mf)
    mf.Active = true; mf.Draggable = true

    local eb = Instance.new("TextButton", mf)
    eb.Size = UDim2.new(0, 140, 0, 30); eb.Position = UDim2.new(0, 10, 0, 65)
    eb.Text = "Enable Hitbox"; eb.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    eb.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", eb)

    eb.MouseButton1Click:Connect(function()
        HitboxEnabled = not HitboxEnabled
        eb.Text = HitboxEnabled and "Disable" or "Enable"
        eb.BackgroundColor3 = HitboxEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(80, 80, 80)
    end)

    RunService.RenderStepped:Connect(function()
        if not HitboxEnabled then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = p.Character.HumanoidRootPart
                hrp.Size = Vector3.new(HitboxSize, HitboxSize, HitboxSize)
                hrp.Transparency = 0.7; hrp.BrickColor = BrickColor.new("Really red")
                hrp.CanCollide = false
            end
        end
    end)
end

checkBtn.MouseButton1Click:Connect(function()
    if TextBox.Text == correctKey then
        checkBtn.Text = "✅  Valid"
        checkBtn.TextColor3 = Color3.new(0, 0.6, 0)
        task.wait(0.7)
        KeyGui:Destroy()
        StartHitboxScript()
    else
        checkBtn.Text = "❌  Error"
        checkBtn.TextColor3 = Color3.new(0.8, 0, 0)
        task.wait(1)
        checkBtn.Text = "🔒  Check key"
        checkBtn.TextColor3 = Color3.new(0, 0, 0)
    end
end)

copyBtn.MouseButton1Click:Connect(function()
    setclipboard("https://link-target.net/3411362/FhnWSK01gmxw")
    copyBtn.Text = "📋  Copied!"
    task.wait(1)
    copyBtn.Text = "🔗  Copy link"
end)

closer.MouseButton1Click:Connect(function() KeyGui:Destroy() end)
tire.MouseButton1Click:Connect(function() baza.Visible = not baza.Visible end)

-- Dragging
local UIS = game:GetService("UserInputService")
local dragToggle, dragStart, startPos
baza.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragToggle = true; dragStart = input.Position; startPos = baza.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragToggle and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        baza.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UIS.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then dragToggle = false end end)
