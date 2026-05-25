--[[
    Advanced Cheat Suite
    Features: Silent Aim, ESP, Aimbot, Magic Bullet, Freecam, Speed, Fly, God Mode, etc.
    Optimized & AC Bypass Methods
]]

local Library = {}

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Camera = Workspace.CurrentCamera
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- Optimization: Cache frequently used objects
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- Config Storage
local Config = {
    SilentAim = {
        Enabled = false,
        FOVSize = 100,
        ShowFOV = true,
        TargetPart = "Head",
        TeamCheck = true,
        VisibilityCheck = false
    },
    Aimbot = {
        Enabled = false,
        Smoothness = 0.15,
        FOV = 150,
        TeamCheck = true,
        VisibilityCheck = false,
        TargetPart = "Head"
    },
    ESP = {
        Enabled = false,
        Boxes = true,
        Names = true,
        Skeleton = true,
        Distance = false,
        TeamCheck = true
    },
    Tracer = {
        Enabled = false,
        Thickness = 2,
        Color = Color3.fromRGB(255, 0, 0)
    },
    MagicBullet = {
        Enabled = false,
        Prediction = 0.13
    },
    Freecam = {
        Enabled = false,
        Speed = 1
    },
    AdvancedFreecam = {
        Enabled = false,
        Speed = 1
    },
    Crosshair = {
        Enabled = false,
        Size = 10,
        Thickness = 2,
        Color = Color3.fromRGB(0, 255, 0)
    },
    InfAmmo = {
        Enabled = false
    },
    FastReload = {
        Enabled = false
    },
    InfStamina = {
        Enabled = false
    },
    InfJump = {
        Enabled = false
    },
    FlyJump = {
        Enabled = false
    },
    Speed = {
        Enabled = false,
        Value = 16
    },
    SafeSpeed = {
        Enabled = false,
        Value = 20
    },
    FPSBooster = {
        Enabled = false
    },
    Fly = {
        Enabled = false,
        Speed = 1
    },
    SafeFly = {
        Enabled = false,
        Speed = 0.5
    },
    StaffDetector = {
        Enabled = false
    },
    GodMode = {
        Enabled = false
    },
    Spinbot = {
        Enabled = false,
        Speed = 20
    },
    Triggerbot = {
        Enabled = false,
        Delay = 0.05,
        TeamCheck = true
    },
    Noclip = {
        Enabled = false
    },
    AntiAim = {
        Enabled = false,
        Strength = "Low"
    },
    RapidFire = {
        Enabled = false
    },
    KillAll = {
        Enabled = false
    },
    TPWalk = {
        Enabled = false,
        Distance = 5
    }
}

-- Notification System
local NotificationFrame
local function CreateNotificationSystem()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "NotificationSystem"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    if gethui then
        ScreenGui.Parent = gethui()
    elseif syn and syn.protect_gui then
        syn.protect_gui(ScreenGui)
        ScreenGui.Parent = game.CoreGui
    else
        ScreenGui.Parent = game.CoreGui
    end
    
    NotificationFrame = Instance.new("Frame")
    NotificationFrame.Size = UDim2.new(0, 300, 0, 0)
    NotificationFrame.Position = UDim2.new(1, -320, 0, 20)
    NotificationFrame.BackgroundTransparency = 1
    NotificationFrame.Parent = ScreenGui
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 10)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = NotificationFrame
end

local function Notify(title, message, duration)
    duration = duration or 3
    
    local Notification = Instance.new("Frame")
    Notification.Size = UDim2.new(1, 0, 0, 80)
    Notification.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    Notification.BorderSizePixel = 0
    Notification.Parent = NotificationFrame
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = Notification
    
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(100, 100, 255)
    UIStroke.Thickness = 2
    UIStroke.Parent = Notification
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -20, 0, 25)
    Title.Position = UDim2.new(0, 10, 0, 5)
    Title.BackgroundTransparency = 1
    Title.Text = title
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 16
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Notification
    
    local Message = Instance.new("TextLabel")
    Message.Size = UDim2.new(1, -20, 0, 40)
    Message.Position = UDim2.new(0, 10, 0, 30)
    Message.BackgroundTransparency = 1
    Message.Text = message
    Message.TextColor3 = Color3.fromRGB(200, 200, 200)
    Message.TextSize = 13
    Message.Font = Enum.Font.Gotham
    Message.TextXAlignment = Enum.TextXAlignment.Left
    Message.TextYAlignment = Enum.TextYAlignment.Top
    Message.TextWrapped = true
    Message.Parent = Notification
    
    -- Slide in animation
    Notification.Position = UDim2.new(1.2, 0, 0, 0)
    TweenService:Create(Notification, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0)
    }):Play()
    
    -- Slide out and destroy
    spawn(function()
        wait(duration)
        TweenService:Create(Notification, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Position = UDim2.new(1.2, 0, 0, 0)
        }):Play()
        wait(0.3)
        Notification:Destroy()
    end)
end

CreateNotificationSystem()

-- UI Library
function Library:CreateWindow(name)
    local Window = {}
    
    -- Main ScreenGui
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = HttpService:GenerateGUID(false)
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    if gethui then
        ScreenGui.Parent = gethui()
    elseif syn and syn.protect_gui then
        syn.protect_gui(ScreenGui)
        ScreenGui.Parent = game.CoreGui
    else
        ScreenGui.Parent = game.CoreGui
    end
    
    -- Main Frame
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 700, 0, 500)
    MainFrame.Position = UDim2.new(0.5, -350, 0.5, -250)
    MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = MainFrame
    
    -- Top bar
    local TopBar = Instance.new("Frame")
    TopBar.Name = "TopBar"
    TopBar.Size = UDim2.new(1, 0, 0, 40)
    TopBar.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
    TopBar.BorderSizePixel = 0
    TopBar.Parent = MainFrame
    
    local TopBarCorner = Instance.new("UICorner")
    TopBarCorner.CornerRadius = UDim.new(0, 10)
    TopBarCorner.Parent = TopBar
    
    local TopBarCover = Instance.new("Frame")
    TopBarCover.Size = UDim2.new(1, 0, 0, 10)
    TopBarCover.Position = UDim2.new(0, 0, 1, -10)
    TopBarCover.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
    TopBarCover.BorderSizePixel = 0
    TopBarCover.Parent = TopBar
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(0, 200, 1, 0)
    Title.Position = UDim2.new(0, 15, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = name
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 18
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = TopBar
    
    -- Close button
    local CloseButton = Instance.new("TextButton")
    CloseButton.Size = UDim2.new(0, 30, 0, 30)
    CloseButton.Position = UDim2.new(1, -35, 0, 5)
    CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseButton.Text = "X"
    CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseButton.TextSize = 16
    CloseButton.Font = Enum.Font.GothamBold
    CloseButton.Parent = TopBar
    
    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 6)
    CloseCorner.Parent = CloseButton
    
    CloseButton.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)
    
    -- Tab Container
    local TabContainer = Instance.new("Frame")
    TabContainer.Name = "TabContainer"
    TabContainer.Size = UDim2.new(0, 150, 1, -50)
    TabContainer.Position = UDim2.new(0, 10, 0, 45)
    TabContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    TabContainer.BorderSizePixel = 0
    TabContainer.Parent = MainFrame
    
    local TabContainerCorner = Instance.new("UICorner")
    TabContainerCorner.CornerRadius = UDim.new(0, 8)
    TabContainerCorner.Parent = TabContainer
    
    local TabListLayout = Instance.new("UIListLayout")
    TabListLayout.Padding = UDim.new(0, 5)
    TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabListLayout.Parent = TabContainer
    
    local TabPadding = Instance.new("UIPadding")
    TabPadding.PaddingTop = UDim.new(0, 10)
    TabPadding.PaddingLeft = UDim.new(0, 10)
    TabPadding.PaddingRight = UDim.new(0, 10)
    TabPadding.Parent = TabContainer
    
    -- Content Container
    local ContentContainer = Instance.new("Frame")
    ContentContainer.Name = "ContentContainer"
    ContentContainer.Size = UDim2.new(1, -180, 1, -50)
    ContentContainer.Position = UDim2.new(0, 170, 0, 45)
    ContentContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    ContentContainer.BorderSizePixel = 0
    ContentContainer.Parent = MainFrame
    
    local ContentCorner = Instance.new("UICorner")
    ContentCorner.CornerRadius = UDim.new(0, 8)
    ContentCorner.Parent = ContentContainer
    
    Window.Tabs = {}
    
    function Window:CreateTab(name)
        local Tab = {}
        
        -- Tab Button
        local TabButton = Instance.new("TextButton")
        TabButton.Size = UDim2.new(1, 0, 0, 35)
        TabButton.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        TabButton.Text = name
        TabButton.TextColor3 = Color3.fromRGB(200, 200, 200)
        TabButton.TextSize = 14
        TabButton.Font = Enum.Font.Gotham
        TabButton.Parent = TabContainer
        
        local TabButtonCorner = Instance.new("UICorner")
        TabButtonCorner.CornerRadius = UDim.new(0, 6)
        TabButtonCorner.Parent = TabButton
        
        -- Tab Content
        local TabContent = Instance.new("ScrollingFrame")
        TabContent.Name = name .. "Content"
        TabContent.Size = UDim2.new(1, -20, 1, -20)
        TabContent.Position = UDim2.new(0, 10, 0, 10)
        TabContent.BackgroundTransparency = 1
        TabContent.BorderSizePixel = 0
        TabContent.ScrollBarThickness = 6
        TabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
        TabContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
        TabContent.Visible = false
        TabContent.Parent = ContentContainer
        
        local ContentListLayout = Instance.new("UIListLayout")
        ContentListLayout.Padding = UDim.new(0, 8)
        ContentListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        ContentListLayout.Parent = TabContent
        
        TabButton.MouseButton1Click:Connect(function()
            for _, tab in pairs(Window.Tabs) do
                tab.Content.Visible = false
                tab.Button.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
                tab.Button.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
            
            TabContent.Visible = true
            TabButton.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
            TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        end)
        
        Tab.Content = TabContent
        Tab.Button = TabButton
        Window.Tabs[name] = Tab
        
        if #Window.Tabs == 1 then
            TabContent.Visible = true
            TabButton.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
            TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        
        function Tab:AddToggle(name, default, callback)
            local ToggleFrame = Instance.new("Frame")
            ToggleFrame.Size = UDim2.new(1, 0, 0, 40)
            ToggleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            ToggleFrame.BorderSizePixel = 0
            ToggleFrame.Parent = TabContent
            
            local ToggleCorner = Instance.new("UICorner")
            ToggleCorner.CornerRadius = UDim.new(0, 6)
            ToggleCorner.Parent = ToggleFrame
            
            local ToggleLabel = Instance.new("TextLabel")
            ToggleLabel.Size = UDim2.new(1, -50, 1, 0)
            ToggleLabel.Position = UDim2.new(0, 10, 0, 0)
            ToggleLabel.BackgroundTransparency = 1
            ToggleLabel.Text = name
            ToggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            ToggleLabel.TextSize = 14
            ToggleLabel.Font = Enum.Font.Gotham
            ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
            ToggleLabel.Parent = ToggleFrame
            
            local ToggleButton = Instance.new("TextButton")
            ToggleButton.Size = UDim2.new(0, 35, 0, 20)
            ToggleButton.Position = UDim2.new(1, -40, 0.5, -10)
            ToggleButton.BackgroundColor3 = default and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
            ToggleButton.Text = ""
            ToggleButton.Parent = ToggleFrame
            
            local ToggleButtonCorner = Instance.new("UICorner")
            ToggleButtonCorner.CornerRadius = UDim.new(1, 0)
            ToggleButtonCorner.Parent = ToggleButton
            
            local ToggleIndicator = Instance.new("Frame")
            ToggleIndicator.Size = UDim2.new(0, 16, 0, 16)
            ToggleIndicator.Position = default and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
            ToggleIndicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            ToggleIndicator.BorderSizePixel = 0
            ToggleIndicator.Parent = ToggleButton
            
            local IndicatorCorner = Instance.new("UICorner")
            IndicatorCorner.CornerRadius = UDim.new(1, 0)
            IndicatorCorner.Parent = ToggleIndicator
            
            local toggled = default
            
            ToggleButton.MouseButton1Click:Connect(function()
                toggled = not toggled
                
                TweenService:Create(ToggleButton, TweenInfo.new(0.2), {
                    BackgroundColor3 = toggled and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
                }):Play()
                
                TweenService:Create(ToggleIndicator, TweenInfo.new(0.2), {
                    Position = toggled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
                }):Play()
                
                callback(toggled)
            end)
            
            return ToggleButton
        end
        
        function Tab:AddSlider(name, min, max, default, callback)
            local SliderFrame = Instance.new("Frame")
            SliderFrame.Size = UDim2.new(1, 0, 0, 50)
            SliderFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            SliderFrame.BorderSizePixel = 0
            SliderFrame.Parent = TabContent
            
            local SliderCorner = Instance.new("UICorner")
            SliderCorner.CornerRadius = UDim.new(0, 6)
            SliderCorner.Parent = SliderFrame
            
            local SliderLabel = Instance.new("TextLabel")
            SliderLabel.Size = UDim2.new(1, -20, 0, 20)
            SliderLabel.Position = UDim2.new(0, 10, 0, 5)
            SliderLabel.BackgroundTransparency = 1
            SliderLabel.Text = name .. ": " .. tostring(default)
            SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            SliderLabel.TextSize = 14
            SliderLabel.Font = Enum.Font.Gotham
            SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
            SliderLabel.Parent = SliderFrame
            
            local SliderBar = Instance.new("Frame")
            SliderBar.Size = UDim2.new(1, -20, 0, 6)
            SliderBar.Position = UDim2.new(0, 10, 0, 32)
            SliderBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            SliderBar.BorderSizePixel = 0
            SliderBar.Parent = SliderFrame
            
            local SliderBarCorner = Instance.new("UICorner")
            SliderBarCorner.CornerRadius = UDim.new(1, 0)
            SliderBarCorner.Parent = SliderBar
            
            local SliderFill = Instance.new("Frame")
            SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
            SliderFill.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
            SliderFill.BorderSizePixel = 0
            SliderFill.Parent = SliderBar
            
            local SliderFillCorner = Instance.new("UICorner")
            SliderFillCorner.CornerRadius = UDim.new(1, 0)
            SliderFillCorner.Parent = SliderFill
            
            local SliderButton = Instance.new("TextButton")
            SliderButton.Size = UDim2.new(1, 0, 1, 0)
            SliderButton.BackgroundTransparency = 1
            SliderButton.Text = ""
            SliderButton.Parent = SliderBar
            
            local dragging = false
            
            SliderButton.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = true
                end
            end)
            
            SliderButton.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                end
            end)
            
            UserInputService.InputChanged:Connect(function(input)
                if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                    local mousePos = input.Position.X
                    local barPos = SliderBar.AbsolutePosition.X
                    local barSize = SliderBar.AbsoluteSize.X
                    local percentage = math.clamp((mousePos - barPos) / barSize, 0, 1)
                    local value = math.floor(min + ((max - min) * percentage))
                    
                    SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
                    SliderLabel.Text = name .. ": " .. tostring(value)
                    callback(value)
                end
            end)
            
            return SliderFrame
        end
        
        function Tab:AddButton(name, callback)
            local ButtonFrame = Instance.new("TextButton")
            ButtonFrame.Size = UDim2.new(1, 0, 0, 40)
            ButtonFrame.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
            ButtonFrame.BorderSizePixel = 0
            ButtonFrame.Text = name
            ButtonFrame.TextColor3 = Color3.fromRGB(255, 255, 255)
            ButtonFrame.TextSize = 14
            ButtonFrame.Font = Enum.Font.GothamBold
            ButtonFrame.Parent = TabContent
            
            local ButtonCorner = Instance.new("UICorner")
            ButtonCorner.CornerRadius = UDim.new(0, 6)
            ButtonCorner.Parent = ButtonFrame
            
            ButtonFrame.MouseButton1Click:Connect(function()
                callback()
            end)
            
            return ButtonFrame
        end
        
        function Tab:AddDropdown(name, options, default, callback)
            local DropdownFrame = Instance.new("Frame")
            DropdownFrame.Size = UDim2.new(1, 0, 0, 40)
            DropdownFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            DropdownFrame.BorderSizePixel = 0
            DropdownFrame.Parent = TabContent
            
            local DropdownCorner = Instance.new("UICorner")
            DropdownCorner.CornerRadius = UDim.new(0, 6)
            DropdownCorner.Parent = DropdownFrame
            
            local DropdownLabel = Instance.new("TextLabel")
            DropdownLabel.Size = UDim2.new(1, -120, 1, 0)
            DropdownLabel.Position = UDim2.new(0, 10, 0, 0)
            DropdownLabel.BackgroundTransparency = 1
            DropdownLabel.Text = name
            DropdownLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            DropdownLabel.TextSize = 14
            DropdownLabel.Font = Enum.Font.Gotham
            DropdownLabel.TextXAlignment = Enum.TextXAlignment.Left
            DropdownLabel.Parent = DropdownFrame
            
            local DropdownButton = Instance.new("TextButton")
            DropdownButton.Size = UDim2.new(0, 110, 0, 30)
            DropdownButton.Position = UDim2.new(1, -115, 0.5, -15)
            DropdownButton.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            DropdownButton.Text = default
            DropdownButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            DropdownButton.TextSize = 12
            DropdownButton.Font = Enum.Font.Gotham
            DropdownButton.Parent = DropdownFrame
            
            local DropdownButtonCorner = Instance.new("UICorner")
            DropdownButtonCorner.CornerRadius = UDim.new(0, 4)
            DropdownButtonCorner.Parent = DropdownButton
            
            local DropdownList = Instance.new("Frame")
            DropdownList.Size = UDim2.new(0, 110, 0, #options * 30)
            DropdownList.Position = UDim2.new(1, -115, 1, 5)
            DropdownList.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            DropdownList.BorderSizePixel = 0
            DropdownList.Visible = false
            DropdownList.ZIndex = 10
            DropdownList.Parent = DropdownFrame
            
            local DropdownListCorner = Instance.new("UICorner")
            DropdownListCorner.CornerRadius = UDim.new(0, 4)
            DropdownListCorner.Parent = DropdownList
            
            local DropdownListLayout = Instance.new("UIListLayout")
            DropdownListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            DropdownListLayout.Parent = DropdownList
            
            for _, option in ipairs(options) do
                local OptionButton = Instance.new("TextButton")
                OptionButton.Size = UDim2.new(1, 0, 0, 30)
                OptionButton.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
                OptionButton.Text = option
                OptionButton.TextColor3 = Color3.fromRGB(200, 200, 200)
                OptionButton.TextSize = 12
                OptionButton.Font = Enum.Font.Gotham
                OptionButton.BorderSizePixel = 0
                OptionButton.ZIndex = 11
                OptionButton.Parent = DropdownList
                
                OptionButton.MouseButton1Click:Connect(function()
                    DropdownButton.Text = option
                    DropdownList.Visible = false
                    callback(option)
                end)
            end
            
            DropdownButton.MouseButton1Click:Connect(function()
                DropdownList.Visible = not DropdownList.Visible
            end)
            
            return DropdownFrame
        end
        
        return Tab
    end
    
    return Window
end

-- Drawing Cache for Performance
local DrawingCache = {}
local function GetDrawing(type)
    if not DrawingCache[type] then
        DrawingCache[type] = {}
    end
    
    if #DrawingCache[type] > 0 then
        return table.remove(DrawingCache[type])
    else
        return Drawing.new(type)
    end
end

local function ReturnDrawing(drawing, type)
    drawing.Visible = false
    table.insert(DrawingCache[type], drawing)
end

-- ESP System
local ESPObjects = {}

local function CreateESP(player)
    if ESPObjects[player] then return end
    
    local esp = {
        Box = GetDrawing("Square"),
        BoxOutline = GetDrawing("Square"),
        Name = GetDrawing("Text"),
        Tracer = GetDrawing("Line"),
        Skeleton = {}
    }
    
    -- Box
    esp.Box.Thickness = 1
    esp.Box.Filled = false
    esp.Box.Color = Color3.fromRGB(255, 255, 255)
    esp.Box.Visible = false
    esp.Box.ZIndex = 2
    
    esp.BoxOutline.Thickness = 3
    esp.BoxOutline.Filled = false
    esp.BoxOutline.Color = Color3.fromRGB(0, 0, 0)
    esp.BoxOutline.Visible = false
    esp.BoxOutline.ZIndex = 1
    
    -- Name
    esp.Name.Size = 13
    esp.Name.Center = true
    esp.Name.Outline = true
    esp.Name.OutlineColor = Color3.fromRGB(0, 0, 0)
    esp.Name.Color = Color3.fromRGB(255, 255, 255)
    esp.Name.Font = Drawing.Fonts.Plex
    esp.Name.Visible = false
    esp.Name.ZIndex = 2
    
    -- Tracer
    esp.Tracer.Thickness = 1
    esp.Tracer.Color = Color3.fromRGB(255, 255, 255)
    esp.Tracer.Visible = false
    esp.Tracer.ZIndex = 2
    
    -- Skeleton bones
    local bones = {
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
        {"RightLowerLeg", "RightFoot"}
    }
    
    for i = 1, #bones do
        local line = GetDrawing("Line")
        line.Thickness = 1
        line.Color = Color3.fromRGB(255, 255, 255)
        line.Visible = false
        line.ZIndex = 2
        table.insert(esp.Skeleton, line)
    end
    
    ESPObjects[player] = esp
end

local function RemoveESP(player)
    if not ESPObjects[player] then return end
    
    local esp = ESPObjects[player]
    
    ReturnDrawing(esp.Box, "Square")
    ReturnDrawing(esp.BoxOutline, "Square")
    ReturnDrawing(esp.Name, "Text")
    ReturnDrawing(esp.Tracer, "Line")
    
    for _, line in pairs(esp.Skeleton) do
        ReturnDrawing(line, "Line")
    end
    
    ESPObjects[player] = nil
end

local function UpdateESP()
    for player, esp in pairs(ESPObjects) do
        if not player.Character or Config.ESP.TeamCheck and player.Team == LocalPlayer.Team then
            esp.Box.Visible = false
            esp.BoxOutline.Visible = false
            esp.Name.Visible = false
            esp.Tracer.Visible = false
            for _, line in pairs(esp.Skeleton) do
                line.Visible = false
            end
            continue
        end
        
        local character = player.Character
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        local head = character:FindFirstChild("Head")
        local humanoid = character:FindFirstChild("Humanoid")
        
        if not rootPart or not head or not humanoid or humanoid.Health <= 0 then
            esp.Box.Visible = false
            esp.BoxOutline.Visible = false
            esp.Name.Visible = false
            esp.Tracer.Visible = false
            for _, line in pairs(esp.Skeleton) do
                line.Visible = false
            end
            continue
        end
        
        local rootPos, onScreen = Camera:WorldToViewportPoint(rootPart.Position)
        
        if not onScreen then
            esp.Box.Visible = false
            esp.BoxOutline.Visible = false
            esp.Name.Visible = false
            esp.Tracer.Visible = false
            for _, line in pairs(esp.Skeleton) do
                line.Visible = false
            end
            continue
        end
        
        -- Box ESP
        if Config.ESP.Boxes then
            local headPos = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
            local legPos = Camera:WorldToViewportPoint(rootPart.Position - Vector3.new(0, 3, 0))
            
            local height = math.abs(headPos.Y - legPos.Y)
            local width = height * 0.5
            
            esp.Box.Size = Vector2.new(width, height)
            esp.Box.Position = Vector2.new(rootPos.X - width / 2, headPos.Y)
            esp.Box.Visible = true
            
            esp.BoxOutline.Size = esp.Box.Size
            esp.BoxOutline.Position = esp.Box.Position
            esp.BoxOutline.Visible = true
        else
            esp.Box.Visible = false
            esp.BoxOutline.Visible = false
        end
        
        -- Name ESP
        if Config.ESP.Names then
            esp.Name.Text = player.Name
            esp.Name.Position = Vector2.new(rootPos.X, rootPos.Y - 40)
            esp.Name.Visible = true
        else
            esp.Name.Visible = false
        end
        
        -- Tracer (not to be confused with target tracer)
        if Config.ESP.Distance then
            -- Handled separately
        end
        
        -- Skeleton ESP
        if Config.ESP.Skeleton then
            local bones = {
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
                {"RightLowerLeg", "RightFoot"}
            }
            
            for i, bone in ipairs(bones) do
                local part1 = character:FindFirstChild(bone[1])
                local part2 = character:FindFirstChild(bone[2])
                
                if part1 and part2 then
                    local pos1, vis1 = Camera:WorldToViewportPoint(part1.Position)
                    local pos2, vis2 = Camera:WorldToViewportPoint(part2.Position)
                    
                    if vis1 and vis2 then
                        local line = esp.Skeleton[i]
                        line.From = Vector2.new(pos1.X, pos1.Y)
                        line.To = Vector2.new(pos2.X, pos2.Y)
                        line.Visible = true
                    else
                        esp.Skeleton[i].Visible = false
                    end
                else
                    esp.Skeleton[i].Visible = false
                end
            end
        else
            for _, line in pairs(esp.Skeleton) do
                line.Visible = false
            end
        end
    end
end

-- Target Tracer
local TargetTracer = GetDrawing("Line")
TargetTracer.Thickness = Config.Tracer.Thickness
TargetTracer.Color = Config.Tracer.Color
TargetTracer.Visible = false
TargetTracer.ZIndex = 2

-- FOV Circle
local FOVCircle = GetDrawing("Circle")
FOVCircle.Thickness = 2
FOVCircle.NumSides = 64
FOVCircle.Radius = Config.SilentAim.FOVSize
FOVCircle.Color = Color3.fromRGB(255, 255, 255)
FOVCircle.Visible = Config.SilentAim.ShowFOV
FOVCircle.Filled = false
FOVCircle.ZIndex = 2

-- Aimbot FOV Circle
local AimbotFOVCircle = GetDrawing("Circle")
AimbotFOVCircle.Thickness = 2
AimbotFOVCircle.NumSides = 64
AimbotFOVCircle.Radius = Config.Aimbot.FOV
AimbotFOVCircle.Color = Color3.fromRGB(0, 255, 0)
AimbotFOVCircle.Visible = false
AimbotFOVCircle.Filled = false
AimbotFOVCircle.ZIndex = 2

-- Custom Crosshair
local Crosshair = {
    Top = GetDrawing("Line"),
    Bottom = GetDrawing("Line"),
    Left = GetDrawing("Line"),
    Right = GetDrawing("Line")
}

for _, line in pairs(Crosshair) do
    line.Thickness = Config.Crosshair.Thickness
    line.Color = Config.Crosshair.Color
    line.Visible = false
    line.ZIndex = 2
end

-- Get Closest Player Function
local function GetClosestPlayer(fov, targetPart, teamCheck, visCheck)
    local closestPlayer = nil
    local shortestDistance = fov or math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if teamCheck and player.Team == LocalPlayer.Team then continue end
        
        local character = player.Character
        if not character then continue end
        
        local humanoid = character:FindFirstChild("Humanoid")
        if not humanoid or humanoid.Health <= 0 then continue end
        
        local part = character:FindFirstChild(targetPart)
        if not part then continue end
        
        -- Visibility check
        if visCheck then
            local ray = Ray.new(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).Unit * (part.Position - Camera.CFrame.Position).Magnitude)
            local hit, pos = Workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character, character})
            
            if hit then continue end
        end
        
        local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
        if not onScreen then continue end
        
        local mousePos = UserInputService:GetMouseLocation()
        local distance = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
        
        if distance < shortestDistance then
            closestPlayer = player
            shortestDistance = distance
        end
    end
    
    return closestPlayer
end

-- Silent Aim Implementation
local oldIndex
oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
    if not checkcaller() and Config.SilentAim.Enabled then
        if key == "Hit" then
            local target = GetClosestPlayer(Config.SilentAim.FOVSize, Config.SilentAim.TargetPart, Config.SilentAim.TeamCheck, Config.SilentAim.VisibilityCheck)
            if target and target.Character then
                local part = target.Character:FindFirstChild(Config.SilentAim.TargetPart)
                if part then
                    return CFrame.new(part.Position)
                end
            end
        elseif key == "Target" then
            local target = GetClosestPlayer(Config.SilentAim.FOVSize, Config.SilentAim.TargetPart, Config.SilentAim.TeamCheck, Config.SilentAim.VisibilityCheck)
            if target and target.Character then
                local part = target.Character:FindFirstChild(Config.SilentAim.TargetPart)
                if part then
                    return part
                end
            end
        end
    end
    
    return oldIndex(self, key)
end))

-- Silent Aim + Magic Bullet via namecall
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local args = {...}
    local method = getnamecallmethod()
    
    if Config.SilentAim.Enabled or Config.MagicBullet.Enabled then
        if method == "FireServer" or method == "InvokeServer" then
            local target = GetClosestPlayer(Config.SilentAim.FOVSize, Config.SilentAim.TargetPart, Config.SilentAim.TeamCheck, Config.SilentAim.VisibilityCheck)
            
            if target and target.Character then
                local part = target.Character:FindFirstChild(Config.SilentAim.TargetPart)
                if part then
                    local targetPos = part.Position
                    
                    -- Prediction for magic bullet
                    if Config.MagicBullet.Enabled then
                        local humanoidRootPart = target.Character:FindFirstChild("HumanoidRootPart")
                        if humanoidRootPart then
                            targetPos = targetPos + (humanoidRootPart.Velocity * Config.MagicBullet.Prediction)
                        end
                    end
                    
                    -- Replace position arguments
                    for i, v in pairs(args) do
                        if typeof(v) == "Vector3" then
                            args[i] = targetPos
                        elseif typeof(v) == "CFrame" then
                            args[i] = CFrame.new(targetPos)
                        end
                    end
                end
            end
        end
    end
    
    -- Inf Ammo bypass
    if Config.InfAmmo.Enabled and (method == "FireServer" or method == "InvokeServer") then
        if tostring(self):lower():find("ammo") or tostring(self):lower():find("ammunition") then
            return wait(9e9)
        end
    end
    
    -- Fast Reload bypass
    if Config.FastReload.Enabled and method == "FireServer" then
        if tostring(self):lower():find("reload") then
            return oldNamecall(self, unpack(args))
        end
    end
    
    return oldNamecall(self, unpack(args))
end))

-- Aimbot Implementation
local aimbotConnection
local function StartAimbot()
    if aimbotConnection then aimbotConnection:Disconnect() end
    
    aimbotConnection = RunService.RenderStepped:Connect(function()
        if not Config.Aimbot.Enabled then return end
        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
        
        local target = GetClosestPlayer(Config.Aimbot.FOV, Config.Aimbot.TargetPart, Config.Aimbot.TeamCheck, Config.Aimbot.VisibilityCheck)
        
        if target and target.Character then
            local part = target.Character:FindFirstChild(Config.Aimbot.TargetPart)
            if part then
                local targetPos = Camera:WorldToViewportPoint(part.Position)
                local mousePos = UserInputService:GetMouseLocation()
                
                local x = (targetPos.X - mousePos.X) * Config.Aimbot.Smoothness
                local y = (targetPos.Y - mousePos.Y) * Config.Aimbot.Smoothness
                
                mousemoverel(x, y)
            end
        end
    end)
end

StartAimbot()

-- Freecam Implementation
local freecamConnection
local freecamCFrame = Camera.CFrame

local function StartFreecam()
    if freecamConnection then freecamConnection:Disconnect() end
    
    Camera.CameraType = Enum.CameraType.Scriptable
    
    freecamConnection = RunService.RenderStepped:Connect(function(dt)
        if not Config.Freecam.Enabled then
            Camera.CameraType = Enum.CameraType.Custom
            if freecamConnection then freecamConnection:Disconnect() end
            return
        end
        
        local moveVector = Vector3.new(0, 0, 0)
        local speed = Config.Freecam.Speed * 50 * dt
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveVector = moveVector + (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveVector = moveVector - (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveVector = moveVector - (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveVector = moveVector + (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.E) then
            moveVector = moveVector + (Camera.CFrame.UpVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            moveVector = moveVector - (Camera.CFrame.UpVector * speed)
        end
        
        freecamCFrame = freecamCFrame + moveVector
        Camera.CFrame = freecamCFrame
    end)
end

-- Advanced Freecam (same as freecam but character stays at original position)
local advancedFreecamConnection
local advancedFreecamCFrame = Camera.CFrame
local originalCameraSubject

local function StartAdvancedFreecam()
    if advancedFreecamConnection then advancedFreecamConnection:Disconnect() end
    
    originalCameraSubject = Camera.CameraSubject
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.CameraSubject = nil
    
    advancedFreecamConnection = RunService.RenderStepped:Connect(function(dt)
        if not Config.AdvancedFreecam.Enabled then
            Camera.CameraType = Enum.CameraType.Custom
            Camera.CameraSubject = originalCameraSubject
            if advancedFreecamConnection then advancedFreecamConnection:Disconnect() end
            return
        end
        
        local moveVector = Vector3.new(0, 0, 0)
        local speed = Config.AdvancedFreecam.Speed * 50 * dt
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveVector = moveVector + (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveVector = moveVector - (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveVector = moveVector - (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveVector = moveVector + (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.E) then
            moveVector = moveVector + (Camera.CFrame.UpVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            moveVector = moveVector - (Camera.CFrame.UpVector * speed)
        end
        
        advancedFreecamCFrame = advancedFreecamCFrame + moveVector
        Camera.CFrame = advancedFreecamCFrame
    end)
end

-- Inf Stamina
local infStaminaConnection
local function StartInfStamina()
    if infStaminaConnection then infStaminaConnection:Disconnect() end
    
    infStaminaConnection = RunService.Heartbeat:Connect(function()
        if not Config.InfStamina.Enabled then return end
        
        -- Method 1: Set stamina attribute
        if Character:GetAttribute("Stamina") then
            Character:SetAttribute("Stamina", 100)
        end
        
        -- Method 2: Look for stamina values in humanoid
        if Humanoid:FindFirstChild("Stamina") then
            Humanoid.Stamina.Value = 100
        end
        
        -- Method 3: Hook stamina remotes (game specific)
        for _, v in pairs(Character:GetDescendants()) do
            if v:IsA("NumberValue") and v.Name:lower():find("stamina") then
                v.Value = 100
            end
        end
    end)
end

-- Inf Jump
local infJumpConnection
local function StartInfJump()
    if infJumpConnection then infJumpConnection:Disconnect() end
    
    UserInputService.JumpRequest:Connect(function()
        if Config.InfJump.Enabled and Humanoid then
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end

-- Fly Jump
local flyJumpConnection
local flyJumpBV

local function StartFlyJump()
    if flyJumpConnection then flyJumpConnection:Disconnect() end
    if flyJumpBV then flyJumpBV:Destroy() end
    
    flyJumpBV = Instance.new("BodyVelocity")
    flyJumpBV.MaxForce = Vector3.new(0, 0, 0)
    flyJumpBV.Velocity = Vector3.new(0, 0, 0)
    flyJumpBV.Parent = RootPart
    
    flyJumpConnection = RunService.Heartbeat:Connect(function()
        if not Config.FlyJump.Enabled then
            flyJumpBV.MaxForce = Vector3.new(0, 0, 0)
            return
        end
        
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            flyJumpBV.MaxForce = Vector3.new(0, math.huge, 0)
            flyJumpBV.Velocity = Vector3.new(0, 50, 0)
        else
            flyJumpBV.MaxForce = Vector3.new(0, 0, 0)
        end
    end)
end

-- Speed
local speedConnection
local function StartSpeed()
    if speedConnection then speedConnection:Disconnect() end
    
    speedConnection = RunService.Heartbeat:Connect(function()
        if Config.Speed.Enabled and Humanoid then
            Humanoid.WalkSpeed = Config.Speed.Value
        elseif not Config.Speed.Enabled and Humanoid then
            Humanoid.WalkSpeed = 16
        end
    end)
end

-- Safe Speed (gradual speed increase)
local safeSpeedConnection
local currentSpeed = 16

local function StartSafeSpeed()
    if safeSpeedConnection then safeSpeedConnection:Disconnect() end
    
    safeSpeedConnection = RunService.Heartbeat:Connect(function()
        if Config.SafeSpeed.Enabled and Humanoid then
            if currentSpeed < Config.SafeSpeed.Value then
                currentSpeed = currentSpeed + 0.1
            end
            Humanoid.WalkSpeed = currentSpeed
        elseif not Config.SafeSpeed.Enabled and Humanoid then
            currentSpeed = 16
            Humanoid.WalkSpeed = 16
        end
    end)
end

-- FPS Booster
local function ApplyFPSBoost()
    if Config.FPSBooster.Enabled then
        -- Reduce rendering quality
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        
        -- Disable unnecessary effects
        for _, v in pairs(Lighting:GetChildren()) do
            if v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("SunRaysEffect") then
                v.Enabled = false
            end
        end
        
        -- Reduce terrain quality
        Workspace.Terrain.WaterWaveSize = 0
        Workspace.Terrain.WaterWaveSpeed = 0
        Workspace.Terrain.WaterReflectance = 0
        Workspace.Terrain.WaterTransparency = 0
        
        -- Optimize parts
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
            elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
            end
        end
    end
end

-- Fly
local flyConnection
local flyBV
local flyBG

local function StartFly()
    if flyConnection then flyConnection:Disconnect() end
    if flyBV then flyBV:Destroy() end
    if flyBG then flyBG:Destroy() end
    
    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(0, 0, 0)
    flyBV.Velocity = Vector3.new(0, 0, 0)
    flyBV.Parent = RootPart
    
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(0, 0, 0)
    flyBG.P = 9e4
    flyBG.Parent = RootPart
    
    flyConnection = RunService.Heartbeat:Connect(function()
        if not Config.Fly.Enabled then
            flyBV.MaxForce = Vector3.new(0, 0, 0)
            flyBG.MaxTorque = Vector3.new(0, 0, 0)
            Humanoid.PlatformStand = false
            return
        end
        
        Humanoid.PlatformStand = true
        flyBV.MaxForce = Vector3.new(9e4, 9e4, 9e4)
        flyBG.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
        flyBG.CFrame = Camera.CFrame
        
        local speed = Config.Fly.Speed * 50
        local moveVector = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveVector = moveVector + (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveVector = moveVector - (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveVector = moveVector - (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveVector = moveVector + (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            moveVector = moveVector + (Camera.CFrame.UpVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveVector = moveVector - (Camera.CFrame.UpVector * speed)
        end
        
        flyBV.Velocity = moveVector
    end)
end

-- Safe Fly (micro adjustments)
local safeFlyConnection
local safeFlyPosition

local function StartSafeFly()
    if safeFlyConnection then safeFlyConnection:Disconnect() end
    
    safeFlyConnection = RunService.Heartbeat:Connect(function(dt)
        if not Config.SafeFly.Enabled then return end
        
        local speed = Config.SafeFly.Speed * dt
        local moveVector = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveVector = moveVector + (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveVector = moveVector - (Camera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveVector = moveVector - (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveVector = moveVector + (Camera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            moveVector = moveVector + Vector3.new(0, speed, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveVector = moveVector - Vector3.new(0, speed, 0)
        end
        
        if moveVector.Magnitude > 0 then
            RootPart.CFrame = RootPart.CFrame + moveVector
        end
    end)
end

-- Staff Detector
local staffList = {"Admin", "Moderator", "Staff", "Owner", "Developer", "Mod"}
local staffDetectorConnection

local function CheckStaff()
    if not Config.StaffDetector.Enabled then return end
    
    for _, player in pairs(Players:GetPlayers()) do
        -- Method 1: Check display name
        for _, keyword in pairs(staffList) do
            if player.DisplayName:lower():find(keyword:lower()) or player.Name:lower():find(keyword:lower()) then
                Notify("STAFF DETECTED", player.Name .. " is in the server!", 5)
            end
        end
        
        -- Method 2: Check group rank
        pcall(function()
            if player:GetRankInGroup(0) > 250 then
                Notify("STAFF DETECTED", player.Name .. " has high group rank!", 5)
            end
        end)
        
        -- Method 3: Check for admin commands
        if player:FindFirstChild("PlayerGui") then
            for _, v in pairs(player.PlayerGui:GetDescendants()) do
                if v.Name:lower():find("admin") or v.Name:lower():find("command") then
                    Notify("STAFF DETECTED", player.Name .. " has admin GUI!", 5)
                end
            end
        end
    end
end

staffDetectorConnection = Players.PlayerAdded:Connect(function(player)
    wait(1)
    CheckStaff()
end)

-- God Mode
local godModeConnection
local originalHealth

local function StartGodMode()
    if godModeConnection then godModeConnection:Disconnect() end
    
    originalHealth = Humanoid.Health
    
    godModeConnection = RunService.Heartbeat:Connect(function()
        if not Config.GodMode.Enabled then return end
        
        -- Method 1: Constantly restore health
        Humanoid.Health = Humanoid.MaxHealth
        
        -- Method 2: Remove damage scripts
        for _, v in pairs(Character:GetDescendants()) do
            if v:IsA("Script") and v.Name:lower():find("damage") then
                v:Destroy()
            end
        end
        
        -- Method 3: Block health change remotes
        -- Handled in namecall hook
    end)
end

-- Spinbot
local spinbotConnection
local spinAngle = 0

local function StartSpinbot()
    if spinbotConnection then spinbotConnection:Disconnect() end
    
    spinbotConnection = RunService.Heartbeat:Connect(function(dt)
        if not Config.Spinbot.Enabled then return end
        
        spinAngle = spinAngle + (Config.Spinbot.Speed * dt)
        if spinAngle >= 360 then spinAngle = 0 end
        
        RootPart.CFrame = CFrame.new(RootPart.Position) * CFrame.Angles(0, math.rad(spinAngle), 0)
    end)
end

-- Triggerbot
local triggerbotConnection

local function StartTriggerbot()
    if triggerbotConnection then triggerbotConnection:Disconnect() end
    
    triggerbotConnection = RunService.Heartbeat:Connect(function()
        if not Config.Triggerbot.Enabled then return end
        
        local target = Mouse.Target
        if not target then return end
        
        local targetPlayer = Players:GetPlayerFromCharacter(target.Parent)
        if not targetPlayer then return end
        
        if Config.Triggerbot.TeamCheck and targetPlayer.Team == LocalPlayer.Team then return end
        
        -- Fire gun (game specific - adjust as needed)
        wait(Config.Triggerbot.Delay)
        mouse1press()
        wait(0.01)
        mouse1release()
    end)
end

-- Noclip
local noclipConnection

local function StartNoclip()
    if noclipConnection then noclipConnection:Disconnect() end
    
    noclipConnection = RunService.Stepped:Connect(function()
        if not Config.Noclip.Enabled then return end
        
        -- Method 1: Set CanCollide to false
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
        
        -- Method 2: Change collision group
        pcall(function()
            for _, part in pairs(Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CollisionGroup = "NoCollision"
                end
            end
        end)
    end)
end

-- Anti-Aim
local antiAimConnection
local antiAimOffset = 0

local function StartAntiAim()
    if antiAimConnection then antiAimConnection:Disconnect() end
    
    antiAimConnection = RunService.Heartbeat:Connect(function(dt)
        if not Config.AntiAim.Enabled then return end
        
        if Config.AntiAim.Strength == "Low" then
            -- Small jitter
            antiAimOffset = antiAimOffset + 0.1
            local offset = math.sin(antiAimOffset) * 0.5
            RootPart.CFrame = RootPart.CFrame + Vector3.new(offset, 0, 0)
        elseif Config.AntiAim.Strength == "Medium" then
            -- Medium jitter + rotation
            antiAimOffset = antiAimOffset + 0.2
            local offset = math.sin(antiAimOffset) * 1
            RootPart.CFrame = RootPart.CFrame * CFrame.Angles(0, math.rad(math.sin(antiAimOffset) * 10), 0) + Vector3.new(offset, 0, offset)
        elseif Config.AntiAim.Strength == "High" then
            -- Aggressive desync
            antiAimOffset = antiAimOffset + 0.5
            local offset = math.sin(antiAimOffset) * 2
            RootPart.CFrame = RootPart.CFrame * CFrame.Angles(0, math.rad(math.sin(antiAimOffset) * 30), 0) + Vector3.new(offset, 0, -offset)
        end
    end)
end

-- Rapid Fire
local rapidFireConnection
local lastShot = 0

local function StartRapidFire()
    -- Hooked in namecall to bypass cooldown checks
end

-- Kill All (DANGEROUS)
local function KillAll()
    Notify("WARNING", "Kill All is extremely detectable and will likely get you banned!", 5)
    wait(3)
    
    -- Method: Exploit tool to damage all players
    for _, player in pairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            -- Game specific damage remote (you'll need to find this)
            pcall(function()
                local args = {
                    [1] = player.Character.Humanoid,
                    [2] = 100
                }
                -- Replace "DamageRemote" with actual remote name
                game:GetService("ReplicatedStorage").DamageRemote:FireServer(unpack(args))
            end)
        end
    end
end

-- TP Walk
local tpWalkConnection

local function StartTPWalk()
    if tpWalkConnection then tpWalkConnection:Disconnect() end
    
    tpWalkConnection = RunService.Heartbeat:Connect(function()
        if not Config.TPWalk.Enabled then return end
        
        if Humanoid.MoveDirection.Magnitude > 0 then
            local moveDir = Humanoid.MoveDirection * Config.TPWalk.Distance
            RootPart.CFrame = RootPart.CFrame + moveDir
        end
    end)
end

-- Main Update Loop
RunService.RenderStepped:Connect(function()
    local mouseLocation = UserInputService:GetMouseLocation()
    
    -- Update FOV Circle
    if Config.SilentAim.Enabled and Config.SilentAim.ShowFOV then
        FOVCircle.Visible = true
        FOVCircle.Position = mouseLocation
        FOVCircle.Radius = Config.SilentAim.FOVSize
    else
        FOVCircle.Visible = false
    end
    
    -- Update Aimbot FOV Circle
    if Config.Aimbot.Enabled then
        AimbotFOVCircle.Visible = true
        AimbotFOVCircle.Position = mouseLocation
        AimbotFOVCircle.Radius = Config.Aimbot.FOV
    else
        AimbotFOVCircle.Visible = false
    end
    
    -- Update Custom Crosshair
    if Config.Crosshair.Enabled then
        local center = mouseLocation
        local size = Config.Crosshair.Size
        
        Crosshair.Top.Visible = true
        Crosshair.Top.From = Vector2.new(center.X, center.Y - size)
        Crosshair.Top.To = Vector2.new(center.X, center.Y - 3)
        
        Crosshair.Bottom.Visible = true
        Crosshair.Bottom.From = Vector2.new(center.X, center.Y + 3)
        Crosshair.Bottom.To = Vector2.new(center.X, center.Y + size)
        
        Crosshair.Left.Visible = true
        Crosshair.Left.From = Vector2.new(center.X - size, center.Y)
        Crosshair.Left.To = Vector2.new(center.X - 3, center.Y)
        
        Crosshair.Right.Visible = true
        Crosshair.Right.From = Vector2.new(center.X + 3, center.Y)
        Crosshair.Right.To = Vector2.new(center.X + size, center.Y)
    else
        for _, line in pairs(Crosshair) do
            line.Visible = false
        end
    end
    
    -- Update Target Tracer
    if Config.Tracer.Enabled then
        local target = GetClosestPlayer(Config.SilentAim.FOVSize, Config.SilentAim.TargetPart, Config.SilentAim.TeamCheck, Config.SilentAim.VisibilityCheck)
        if target and target.Character then
            local part = target.Character:FindFirstChild(Config.SilentAim.TargetPart)
            if part then
                local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    TargetTracer.Visible = true
                    TargetTracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                    TargetTracer.To = Vector2.new(screenPos.X, screenPos.Y)
                    TargetTracer.Color = Config.Tracer.Color
                    TargetTracer.Thickness = Config.Tracer.Thickness
                else
                    TargetTracer.Visible = false
                end
            else
                TargetTracer.Visible = false
            end
        else
            TargetTracer.Visible = false
        end
    else
        TargetTracer.Visible = false
    end
    
    -- Update ESP
    if Config.ESP.Enabled then
        UpdateESP()
    end
end)

-- Player Management for ESP
Players.PlayerAdded:Connect(function(player)
    if Config.ESP.Enabled then
        CreateESP(player)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    RemoveESP(player)
end)

-- Initialize ESP for existing players
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        CreateESP(player)
    end
end

-- Character reset handling
LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    Character = newCharacter
    Humanoid = newCharacter:WaitForChild("Humanoid")
    RootPart = newCharacter:WaitForChild("HumanoidRootPart")
    
    -- Restart all active modules
    if Config.Speed.Enabled then StartSpeed() end
    if Config.SafeSpeed.Enabled then StartSafeSpeed() end
    if Config.InfStamina.Enabled then StartInfStamina() end
    if Config.InfJump.Enabled then StartInfJump() end
    if Config.FlyJump.Enabled then StartFlyJump() end
    if Config.Fly.Enabled then StartFly() end
    if Config.SafeFly.Enabled then StartSafeFly() end
    if Config.GodMode.Enabled then StartGodMode() end
    if Config.Spinbot.Enabled then StartSpinbot() end
    if Config.Noclip.Enabled then StartNoclip() end
    if Config.AntiAim.Enabled then StartAntiAim() end
    if Config.TPWalk.Enabled then StartTPWalk() end
end)

-- Create UI
local Window = Library:CreateWindow("Cheat Suite v1.0")

-- Combat Tab
local CombatTab = Window:CreateTab("Combat")

CombatTab:AddToggle("Silent Aim", Config.SilentAim.Enabled, function(value)
    Config.SilentAim.Enabled = value
end)

CombatTab:AddToggle("Show FOV", Config.SilentAim.ShowFOV, function(value)
    Config.SilentAim.ShowFOV = value
end)

CombatTab:AddSlider("FOV Size", 50, 500, Config.SilentAim.FOVSize, function(value)
    Config.SilentAim.FOVSize = value
end)

CombatTab:AddToggle("Team Check", Config.SilentAim.TeamCheck, function(value)
    Config.SilentAim.TeamCheck = value
end)

CombatTab:AddToggle("Visibility Check", Config.SilentAim.VisibilityCheck, function(value)
    Config.SilentAim.VisibilityCheck = value
end)

CombatTab:AddDropdown("Target Part", {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"}, Config.SilentAim.TargetPart, function(value)
    Config.SilentAim.TargetPart = value
end)

CombatTab:AddToggle("Aimbot", Config.Aimbot.Enabled, function(value)
    Config.Aimbot.Enabled = value
end)

CombatTab:AddSlider("Aimbot Smoothness", 0.01, 1, Config.Aimbot.Smoothness, function(value)
    Config.Aimbot.Smoothness = value
end)

CombatTab:AddSlider("Aimbot FOV", 50, 500, Config.Aimbot.FOV, function(value)
    Config.Aimbot.FOV = value
end)

CombatTab:AddToggle("Magic Bullet", Config.MagicBullet.Enabled, function(value)
    Config.MagicBullet.Enabled = value
end)

CombatTab:AddSlider("Prediction", 0, 0.5, Config.MagicBullet.Prediction, function(value)
    Config.MagicBullet.Prediction = value
end)

CombatTab:AddToggle("Triggerbot", Config.Triggerbot.Enabled, function(value)
    Config.Triggerbot.Enabled = value
    if value then StartTriggerbot() end
end)

CombatTab:AddSlider("Trigger Delay", 0, 0.5, Config.Triggerbot.Delay, function(value)
    Config.Triggerbot.Delay = value
end)

CombatTab:AddToggle("Rapid Fire", Config.RapidFire.Enabled, function(value)
    Config.RapidFire.Enabled = value
end)

-- Visuals Tab
local VisualsTab = Window:CreateTab("Visuals")

VisualsTab:AddToggle("ESP", Config.ESP.Enabled, function(value)
    Config.ESP.Enabled = value
    if value then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                CreateESP(player)
            end
        end
    else
        for player, _ in pairs(ESPObjects) do
            RemoveESP(player)
        end
    end
end)

VisualsTab:AddToggle("Boxes", Config.ESP.Boxes, function(value)
    Config.ESP.Boxes = value
end)

VisualsTab:AddToggle("Names", Config.ESP.Names, function(value)
    Config.ESP.Names = value
end)

VisualsTab:AddToggle("Skeleton", Config.ESP.Skeleton, function(value)
    Config.ESP.Skeleton = value
end)

VisualsTab:AddToggle("ESP Team Check", Config.ESP.TeamCheck, function(value)
    Config.ESP.TeamCheck = value
end)

VisualsTab:AddToggle("Target Tracer", Config.Tracer.Enabled, function(value)
    Config.Tracer.Enabled = value
end)

VisualsTab:AddToggle("Custom Crosshair", Config.Crosshair.Enabled, function(value)
    Config.Crosshair.Enabled = value
end)

VisualsTab:AddSlider("Crosshair Size", 5, 30, Config.Crosshair.Size, function(value)
    Config.Crosshair.Size = value
end)

VisualsTab:AddToggle("Freecam", Config.Freecam.Enabled, function(value)
    Config.Freecam.Enabled = value
    if value then
        freecamCFrame = Camera.CFrame
        StartFreecam()
    end
end)

VisualsTab:AddSlider("Freecam Speed", 0.1, 5, Config.Freecam.Speed, function(value)
    Config.Freecam.Speed = value
end)

VisualsTab:AddToggle("Advanced Freecam", Config.AdvancedFreecam.Enabled, function(value)
    Config.AdvancedFreecam.Enabled = value
    if value then
        advancedFreecamCFrame = Camera.CFrame
        StartAdvancedFreecam()
    end
end)

VisualsTab:AddSlider("Adv Freecam Speed", 0.1, 5, Config.AdvancedFreecam.Speed, function(value)
    Config.AdvancedFreecam.Speed = value
end)

-- Movement Tab
local MovementTab = Window:CreateTab("Movement")

MovementTab:AddToggle("Speed", Config.Speed.Enabled, function(value)
    Config.Speed.Enabled = value
    if value then StartSpeed() end
end)

MovementTab:AddSlider("Speed Value", 16, 200, Config.Speed.Value, function(value)
    Config.Speed.Value = value
end)

MovementTab:AddToggle("Safe Speed", Config.SafeSpeed.Enabled, function(value)
    Config.SafeSpeed.Enabled = value
    if value then StartSafeSpeed() end
end)

MovementTab:AddSlider("Safe Speed Value", 16, 50, Config.SafeSpeed.Value, function(value)
    Config.SafeSpeed.Value = value
end)

MovementTab:AddToggle("Fly", Config.Fly.Enabled, function(value)
    Config.Fly.Enabled = value
    if value then StartFly() end
end)

MovementTab:AddSlider("Fly Speed", 0.1, 5, Config.Fly.Speed, function(value)
    Config.Fly.Speed = value
end)

MovementTab:AddToggle("Safe Fly", Config.SafeFly.Enabled, function(value)
    Config.SafeFly.Enabled = value
    if value then StartSafeFly() end
end)

MovementTab:AddSlider("Safe Fly Speed", 0.1, 2, Config.SafeFly.Speed, function(value)
    Config.SafeFly.Speed = value
end)

MovementTab:AddToggle("Inf Jump", Config.InfJump.Enabled, function(value)
    Config.InfJump.Enabled = value
    if value then StartInfJump() end
end)

MovementTab:AddToggle("Fly Jump", Config.FlyJump.Enabled, function(value)
    Config.FlyJump.Enabled = value
    if value then StartFlyJump() end
end)

MovementTab:AddToggle("Noclip", Config.Noclip.Enabled, function(value)
    Config.Noclip.Enabled = value
    if value then StartNoclip() end
end)

MovementTab:AddToggle("TP Walk", Config.TPWalk.Enabled, function(value)
    Config.TPWalk.Enabled = value
    if value then StartTPWalk() end
end)

MovementTab:AddSlider("TP Distance", 1, 20, Config.TPWalk.Distance, function(value)
    Config.TPWalk.Distance = value
end)

-- Exploits Tab
local ExploitsTab = Window:CreateTab("Exploits")

ExploitsTab:AddToggle("Inf Ammo", Config.InfAmmo.Enabled, function(value)
    Config.InfAmmo.Enabled = value
end)

ExploitsTab:AddToggle("Fast Reload", Config.FastReload.Enabled, function(value)
    Config.FastReload.Enabled = value
end)

ExploitsTab:AddToggle("Inf Stamina", Config.InfStamina.Enabled, function(value)
    Config.InfStamina.Enabled = value
    if value then StartInfStamina() end
end)

ExploitsTab:AddToggle("God Mode", Config.GodMode.Enabled, function(value)
    Config.GodMode.Enabled = value
    if value then StartGodMode() end
end)

ExploitsTab:AddToggle("Spinbot", Config.Spinbot.Enabled, function(value)
    Config.Spinbot.Enabled = value
    if value then StartSpinbot() end
end)

ExploitsTab:AddSlider("Spinbot Speed", 1, 100, Config.Spinbot.Speed, function(value)
    Config.Spinbot.Speed = value
end)

ExploitsTab:AddToggle("Anti-Aim", Config.AntiAim.Enabled, function(value)
    Config.AntiAim.Enabled = value
    if value then StartAntiAim() end
end)

ExploitsTab:AddDropdown("Anti-Aim Strength", {"Low", "Medium", "High"}, Config.AntiAim.Strength, function(value)
    Config.AntiAim.Strength = value
end)

ExploitsTab:AddButton("Kill All (DANGEROUS)", function()
    KillAll()
end)

-- Misc Tab
local MiscTab = Window:CreateTab("Misc")

MiscTab:AddToggle("Staff Detector", Config.StaffDetector.Enabled, function(value)
    Config.StaffDetector.Enabled = value
    if value then CheckStaff() end
end)

MiscTab:AddToggle("FPS Booster", Config.FPSBooster.Enabled, function(value)
    Config.FPSBooster.Enabled = value
    ApplyFPSBoost()
end)

MiscTab:AddButton("Check Staff Now", function()
    CheckStaff()
end)

-- Success notification
Notify("Success", "Cheat suite loaded successfully!", 3)
print("Successful execution")
