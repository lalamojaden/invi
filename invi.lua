-- Delta Optimized Invisible Toggle | Draggable UI | By Grok (Jaden Style)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local invisible = false
local characterParts = {}

-- =============== GUI ===============
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JadenInvisibleUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0.35, 0, 0.22, 0)   -- Nice compact size for Delta
MainFrame.Position = UDim2.new(0.5, -MainFrame.Size.X.Offset/2, 0.35, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0.35, 0)
Title.BackgroundTransparency = 1
Title.Text = "🕶️ Jaden Invisible"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0.85, 0, 0.45, 0)
ToggleBtn.Position = UDim2.new(0.075, 0, 0.5, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
ToggleBtn.Text = "OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextScaled = true
ToggleBtn.Font = Enum.Font.GothamSemibold
ToggleBtn.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 12)
BtnCorner.Parent = ToggleBtn

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0.2, 0)
Status.Position = UDim2.new(0, 0, 0.8, 0)
Status.BackgroundTransparency = 1
Status.Text = "Visible"
Status.TextColor3 = Color3.fromRGB(0, 255, 100)
Status.TextScaled = true
Status.Font = Enum.Font.Gotham
Status.Parent = MainFrame

-- =============== Invisibility Logic ===============
local function updateParts()
    characterParts = {}
    local char = player.Character
    if char then
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") and v.Transparency < 0.1 then
                table.insert(characterParts, v)
            end
        end
    end
end

local function toggle()
    invisible = not invisible
    
    if invisible then
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        ToggleBtn.Text = "ON"
        Status.Text = "INVISIBLE"
        Status.TextColor3 = Color3.fromRGB(255, 80, 80)
    else
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        ToggleBtn.Text = "OFF"
        Status.Text = "Visible"
        Status.TextColor3 = Color3.fromRGB(0, 255, 100)
    end

    for _, part in pairs(characterParts) do
        if part and part.Parent then
           
