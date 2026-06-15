-- Sena FPS Booster Premium Hub (Stable & English Version)
-- Optimized for Delta Executor & Mobile Environment

local Player = game:GetService("Players").LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- 1. Create Screen GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SenaPremiumHub"
ScreenGui.Parent = PlayerGui
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false

-- 2. Floating Open Button (S)
local OpenButton = Instance.new("TextButton")
local OpenCorner = Instance.new("UICorner")

OpenButton.Name = "SenaOpenButton"
OpenButton.Parent = ScreenGui
OpenButton.BackgroundColor3 = Color3.fromRGB(35, 150, 250)
OpenButton.Position = UDim2.new(0.05, 0, 0.2, 0)
OpenButton.Size = UDim2.new(0, 45, 0, 45)
OpenButton.Font = Enum.Font.GothamBold
OpenButton.Text = "S"
OpenButton.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenButton.TextSize = 20.000
OpenButton.Visible = false
OpenButton.Active = true
OpenButton.Draggable = true

OpenCorner.CornerRadius = UDim.new(1, 0)
OpenCorner.Parent = OpenButton

-- 3. Main Frame Setup
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 32, 36)
MainFrame.Position = UDim2.new(0.35, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 360, 0, 180)
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Top Bar Title & Close Button
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundTransparency = 1.000
TopBar.Size = UDim2.new(1, 0, 0, 45)

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1.000
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Size = UDim2.new(0, 250, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "Sena - Hub [PREMIUM VERSION]"
Title.TextColor3 = Color3.fromRGB(220, 225, 230)
Title.TextSize = 15.000
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = TopBar
CloseBtn.BackgroundTransparency = 1.000
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(150, 155, 165)
CloseBtn.TextSize = 16.000

-- Content Area
local ContentFrame = Instance.new("Frame")
local ContentCorner = Instance.new("UICorner")

ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Color3.fromRGB(24, 25, 28)
ContentFrame.Position = UDim2.new(0, 15, 0, 55)
ContentFrame.Size = UDim2.new(1, -30, 1, -75)

ContentCorner.CornerRadius = UDim.new(0, 8)
ContentCorner.Parent = ContentFrame

-- Feature Row
local RowFrame = Instance.new("Frame")
RowFrame.Name = "RowFrame"
RowFrame.Parent = ContentFrame
RowFrame.BackgroundTransparency = 1.000
RowFrame.Position = UDim2.new(0, 15, 0, 20)
RowFrame.Size = UDim2.new(1, -30, 0, 40)

local FeatureLabel = Instance.new("TextLabel")
FeatureLabel.Name = "FeatureLabel"
FeatureLabel.Parent = RowFrame
FeatureLabel.BackgroundTransparency = 1.000
FeatureLabel.Size = UDim2.new(0, 200, 1, 0)
FeatureLabel.Font = Enum.Font.GothamMedium
FeatureLabel.Text = "Auto Ultimate FPS Booster"
FeatureLabel.TextColor3 = Color3.fromRGB(200, 205, 210)
FeatureLabel.TextSize = 15.000
FeatureLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Premium Toggle Switch Setup
local ToggleContainer = Instance.new("TextButton")
local ContainerCorner = Instance.new("UICorner")
local ToggleCircle = Instance.new("Frame")
local CircleCorner = Instance.new("UICorner")

ToggleContainer.Name = "ToggleContainer"
ToggleContainer.Parent = RowFrame
ToggleContainer.BackgroundColor3 = Color3.fromRGB(60, 64, 72)
ToggleContainer.Position = UDim2.new(1, -55, 0, 7)
ToggleContainer.Size = UDim2.new(0, 50, 0, 26)
ToggleContainer.Text = ""

ContainerCorner.CornerRadius = UDim.new(1, 0)
ContainerCorner.Parent = ToggleContainer

ToggleCircle.Name = "ToggleCircle"
ToggleCircle.Parent = ToggleContainer
ToggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleCircle.Position = UDim2.new(0, 3, 0, 3)
ToggleCircle.Size = UDim2.new(0, 20, 0, 20)

CircleCorner.CornerRadius = UDim.new(1, 0)
CircleCorner.Parent = ToggleCircle

----------------------------------------------------
-- ⚙️ CORE LOGIC & ANTI-LAG OPTIMIZATION
----------------------------------------------------
local IsEnabled = false
local OriginalSettings = {}

-- Safely Backup Original Graphics Data
local function SaveGameGraphics()
    OriginalSettings.QualityLevel = settings().Rendering.QualityLevel
    OriginalSettings.GlobalShadows = game:GetService("Lighting").GlobalShadows
    OriginalSettings.Objects = {}
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            OriginalSettings.Objects[obj] = {
                Material = obj.Material,
                CastShadow = obj.CastShadow
            }
        elseif obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            OriginalSettings.Objects[obj] = {
                Enabled = (obj:IsA("ParticleEmitter") or obj:IsA("Trail")) and obj.Enabled or nil,
                Transparency = (obj:IsA("Decal") or obj:IsA("Texture")) and obj.Transparency or nil
            }
        end
    end
end

-- Ultimate FPS Booster Logic (ON)
local function TurnOnFPS()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    game:GetService("Lighting").GlobalShadows = false
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.Material = Enum.Material.SmoothPlastic
            obj.CastShadow = false
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            obj.Transparency = 1
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            obj.Enabled = false
        end
    end
    if setfpscap then setfpscap(240) end
end

-- Reset and Restore Everything Back (OFF)
local function TurnOffFPS()
    settings().Rendering.QualityLevel = OriginalSettings.QualityLevel or Enum.QualityLevel.Automatic
    game:GetService("Lighting").GlobalShadows = OriginalSettings.GlobalShadows ~= false
    
    if OriginalSettings.Objects then
        for obj, props in pairs(OriginalSettings.Objects) do
            if obj and obj.Parent then
                if obj:IsA("BasePart") then
                    obj.Material = props.Material
                    obj.CastShadow = props.CastShadow
                elseif obj:IsA("Decal") or obj:IsA("Texture") then
                    obj.Transparency = props.Transparency
                elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
                    obj.Enabled = props.Enabled
                end
            end
        end
    end
    if setfpscap then setfpscap(60) end
end

-- Switch Animations & Control Listener
ToggleContainer.MouseButton1Click:Connect(function()
    IsEnabled = not IsEnabled
    if IsEnabled then
        SaveGameGraphics()
        TurnOnFPS()
        ToggleContainer:TweenBackgroundColor3(Color3.fromRGB(35, 150, 250), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
        ToggleCircle:TweenPosition(UDim2.new(0, 27, 0, 3), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
    else
        TurnOffFPS()
        ToggleContainer:TweenBackgroundColor3(Color3.fromRGB(60, 64, 72), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
        ToggleCircle:TweenPosition(UDim2.new(0, 3, 0, 3), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
    end
end)

-- Window Interactive Triggers
CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenButton.Visible = true
end)

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenButton.Visible = false
end)
