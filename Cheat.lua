-- [[ GITHUB LOADER SCRIPT ]] --
-- Save this as your main script
-- Create a GitHub repository with this code

local function LoadFromGitHub()
    -- CHANGE THIS URL TO YOUR GITHUB RAW URL
    local GitHubURL = "https://raw.githubusercontent.com/YOUR-USERNAME/YOUR-REPO/main/Cheat.lua"
    
    local Success, Result = pcall(function()
        return game:HttpGet(GitHubURL)
    end)
    
    if Success then
        print("✅ Script loaded from GitHub successfully!")
        loadstring(Result)()
    else
        print("❌ Failed to load from GitHub:", Result)
        print("⚠️ Using local backup version...")
        LoadLocalVersion()
    end
end

-- [[ MAIN SCRIPT (LOCAL BACKUP) ]] --
local function LoadLocalVersion()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local LocalPlayer = Players.LocalPlayer
    local Camera = workspace.CurrentCamera
    local Mouse = LocalPlayer:GetMouse()

    -- SETTINGS
    local Settings = {
        Aimbot = true,
        FOV = 200,
        Smoothness = 0.3,
        AimPart = "Head",
        TeamCheck = false,
        ESP = true,
        ShowBoxes = true,
        ShowNames = true,
        ShowHealth = true,
        ShowDistance = true,
        Walkspeed = 25,
        JumpPower = 70,
        NoClip = false,
        MenuVisible = true
    }

    -- CREATE VISUAL MENU
    local function CreateMenu()
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "CheatGUI"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

        -- Main Window
        local MainFrame = Instance.new("Frame")
        MainFrame.Size = UDim2.new(0, 320, 0, 450)
        MainFrame.Position = UDim2.new(0.5, -160, 0.5, -225)
        MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
        MainFrame.BackgroundTransparency = 0.1
        MainFrame.BorderSizePixel = 2
        MainFrame.BorderColor3 = Color3.fromRGB(0, 200, 255)
        MainFrame.ClipsDescendants = true
        MainFrame.Active = true
        MainFrame.Draggable = true
        MainFrame.Parent = ScreenGui

        -- Title Bar
        local Title = Instance.new("TextLabel")
        Title.Size = UDim2.new(1, 0, 0, 35)
        Title.Position = UDim2.new(0, 0, 0, 0)
        Title.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
        Title.Text = "⚡ CHEAT MENU v2.0"
        Title.TextColor3 = Color3.fromRGB(255, 255, 255)
        Title.TextScaled = true
        Title.Font = Enum.Font.GothamBold
        Title.Parent = MainFrame

        -- Close Button
        local CloseBtn = Instance.new("TextButton")
        CloseBtn.Size = UDim2.new(0, 30, 0, 30)
        CloseBtn.Position = UDim2.new(1, -33, 0, 3)
        CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        CloseBtn.Text = "✕"
        CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        CloseBtn.TextScaled = true
        CloseBtn.Font = Enum.Font.GothamBold
        CloseBtn.Parent = MainFrame
        
        CloseBtn.MouseButton1Click:Connect(function()
            Settings.MenuVisible = not Settings.MenuVisible
            MainFrame.Visible = Settings.MenuVisible
        end)

        -- Scroll Container
        local ScrollContainer = Instance.new("ScrollingFrame")
        ScrollContainer.Size = UDim2.new(1, 0, 1, -35)
        ScrollContainer.Position = UDim2.new(0, 0, 0, 35)
        ScrollContainer.BackgroundTransparency = 1
        ScrollContainer.BorderSizePixel = 0
        ScrollContainer.CanvasSize = UDim2.new(0, 0, 0, 550)
        ScrollContainer.ScrollBarThickness = 5
        ScrollContainer.Parent = MainFrame

        local Layout = Instance.new("UIListLayout")
        Layout.Padding = UDim.new(0, 5)
        Layout.Parent = ScrollContainer

        -- CREATE TOGGLE
        local function CreateToggle(text, default, callback)
            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.new(1, -20, 0, 35)
            Frame.BackgroundTransparency = 1
            Frame.Parent = ScrollContainer

            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(0, 180, 1, 0)
            Label.Position = UDim2.new(0, 5, 0, 0)
            Label.BackgroundTransparency = 1
            Label.Text = text
            Label.TextColor3 = Color3.fromRGB(220, 220, 220)
            Label.TextXAlignment = Enum.TextXAlignment.Left
            Label.TextScaled = true
            Label.Font = Enum.Font.Gotham
            Label.Parent = Frame

            local Btn = Instance.new("TextButton")
            Btn.Size = UDim2.new(0, 50, 0, 28)
            Btn.Position = UDim2.new(1, -55, 0, 3.5)
            Btn.BackgroundColor3 = default and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(80, 80, 80)
            Btn.Text = default and "ON" or "OFF"
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            Btn.TextScaled = true
            Btn.Font = Enum.Font.GothamBold
            Btn.Parent = Frame

            local State = default
            Btn.MouseButton1Click:Connect(function()
                State = not State
                Btn.BackgroundColor3 = State and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(80, 80, 80)
                Btn.Text = State and "ON" or "OFF"
                if callback then callback(State) end
            end)
        end

        -- CREATE SLIDER
        local function CreateSlider(text, min, max, default, callback)
            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.new(1, -20, 0, 50)
            Frame.BackgroundTransparency = 1
            Frame.Parent = ScrollContainer

            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(1, 0, 0, 20)
            Label.Position = UDim2.new(0, 5, 0, 0)
            Label.BackgroundTransparency = 1
            Label.Text = text .. ": " .. tostring(default)
            Label.TextColor3 = Color3.fromRGB(220, 220, 220)
            Label.TextScaled = true
            Label.Font = Enum.Font.Gotham
            Label.Parent = Frame

            local Slider = Instance.new("Frame")
            Slider.Size = UDim2.new(1, -10, 0, 15)
            Slider.Position = UDim2.new(0, 5, 0, 25)
            Slider.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
            Slider.BorderSizePixel = 0
            Slider.Parent = Frame

            local Fill = Instance.new("Frame")
            Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
            Fill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
            Fill.BorderSizePixel = 0
            Fill.Parent = Slider

            local Value = default
            Slider.MouseButton1Down:Connect(function()
                local Connection
                Connection = RunService.RenderStepped:Connect(function()
                    local X = (Mouse.X - Slider.AbsolutePosition.X) / Slider.AbsoluteSize.X
                    X = math.clamp(X, 0, 1)
                    local NewValue = min + (max - min) * X
                    NewValue = math.round(NewValue)
                    Fill.Size = UDim2.new(X, 0, 1, 0)
                    Label.Text = text .. ": " .. tostring(NewValue)
                    Value = NewValue
                    if callback then callback(NewValue) end
                end)
                Mouse.MouseButton1Up:Connect(function()
                    Connection:Disconnect()
                end)
            end)
        end

        -- CREATE MENU ITEMS
        CreateToggle("Aimbot", Settings.Aimbot, function(v) Settings.Aimbot = v end)
        CreateToggle("ESP", Settings.ESP, function(v) Settings.ESP = v end)
        CreateToggle("Team Check", Settings.TeamCheck, function(v) Settings.TeamCheck = v end)
        CreateToggle("No Clip", Settings.NoClip, function(v) Settings.NoClip = v end)
        CreateToggle("Show Boxes", Settings.ShowBoxes, function(v) Settings.ShowBoxes = v end)
        CreateToggle("Show Names", Settings.ShowNames, function(v) Settings.ShowNames = v end)
        CreateToggle("Show Health", Settings.ShowHealth, function(v) Settings.ShowHealth = v end)
        CreateToggle("Show Distance", Settings.ShowDistance, function(v) Settings.ShowDistance = v end)
        
        CreateSlider("FOV", 50, 500, Settings.FOV, function(v) Settings.FOV = v end)
        CreateSlider("Smoothness", 0, 100, Settings.Smoothness * 100, function(v) Settings.Smoothness = v / 100 end)
        CreateSlider("Walkspeed", 16, 100, Settings.Walkspeed, function(v) Settings.Walkspeed = v end)
        CreateSlider("Jump Power", 50, 200, Settings.JumpPower, function(v) Settings.JumpPower = v end)

        -- KEYBIND: INSERT to toggle menu
        UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.KeyCode == Enum.KeyCode.Insert then
                Settings.MenuVisible = not Settings.MenuVisible
                MainFrame.Visible = Settings.MenuVisible
            end
        end)

        return ScreenGui
    end

    -- GET PLAYERS
    local function GetPlayers()
        local List = {}
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Humanoid") then
                if Settings.TeamCheck and v.Team == LocalPlayer.Team then continue end
                table.insert(List, v)
            end
        end
        return List
    end

    -- VISIBILITY CHECK
    local function IsVisible(char)
        local Head = char:FindFirstChild("Head")
        if not Head then return true end
        local Origin = Camera.CFrame.Position
        local Direction = (Head.Position - Origin).Unit * 1000
        local Ray = Ray.new(Origin, Direction)
        local Hit = workspace:FindPartOnRayWithIgnoreList(Ray, {LocalPlayer.Character, char})
        return Hit == nil or Hit:IsDescendantOf(char)
    end

    -- GET CLOSEST PLAYER
    local function GetClosest()
        local Target, MinDist = nil, Settings.FOV
        local Center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
        
        for _, player in pairs(GetPlayers()) do
            local char = player.Character
            local Part = char:FindFirstChild(Settings.AimPart) or char:FindFirstChild("HumanoidRootPart")
            if Part and IsVisible(char) then
                local Pos, OnScreen = Camera:WorldToViewportPoint(Part.Position)
                if OnScreen then
                    local Dist = (Vector2.new(Pos.X, Pos.Y) - Center).Magnitude
                    if Dist < MinDist then
                        MinDist, Target = Dist, player
                    end
                end
            end
        end
        return Target
    end

    -- ESP SYSTEM
    local ESPObjects = {}
    local function CreateESP(player)
        if not Settings.ESP then return end
        local char = player.Character
        if not char then return end
        
        -- Clear old ESP
        if ESPObjects[player] then
            for _, obj in pairs(ESPObjects[player]) do
                pcall(function() obj:Destroy() end)
            end
            ESPObjects[player] = nil
        end
        
        local Objects = {}
        local Humanoid = char:FindFirstChild("Humanoid")
        
        -- Name ESP
        if Settings.ShowNames then
            local Billboard = Instance.new("BillboardGui")
            Billboard.Adornee = char
            Billboard.Size = UDim2.new(0, 200, 0, 30)
            Billboard.StudsOffset = Vector3.new(0, 3, 0)
            Billboard.AlwaysOnTop = true
            
            local Label = Instance.new("TextLabel")
            Label.Text = player.Name
            Label.Size = UDim2.new(1, 0, 1, 0)
            Label.BackgroundTransparency = 1
            Label.TextColor3 = player.Team == LocalPlayer.Team and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            Label.TextScaled = true
            Label.Font = Enum.Font.GothamBold
            Label.Parent = Billboard
            Billboard.Parent = char
            table.insert(Objects, Billboard)
        end
        
        -- Health ESP
        if Settings.ShowHealth and Humanoid then
            local Billboard = Instance.new("BillboardGui")
            Billboard.Adornee = char
            Billboard.Size = UDim2.new(0, 100, 0, 20)
            Billboard.StudsOffset = Vector3.new(0, 2.5, 0)
            Billboard.AlwaysOnTop = true
            
            local Label = Instance.new("TextLabel")
            Label.Text = math.round(Humanoid.Health) .. " HP"
            Label.Size = UDim2.new(1, 0, 1, 0)
            Label.BackgroundTransparency = 1
            Label.TextColor3 = Humanoid.Health > 50 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            Label.TextScaled = true
            Label.Font = Enum.Font.GothamBold
            Label.Parent = Billboard
            Billboard.Parent = char
            table.insert(Objects, Billboard)
        end
        
        -- Box ESP
        if Settings.ShowBoxes then
            local Box = Instance.new("BoxHandleAdornment")
            Box.Adornee = char
            Box.Size = Vector3.new(3, 5, 3)
            Box.AlwaysOnTop = true
            Box.ZIndex = 0
            Box.Color3 = player.Team == LocalPlayer.Team and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            Box.Transparency = 0.5
            Box.Parent = char
            table.insert(Objects, Box)
        end
        
        ESPObjects[player] = Objects
    end

    local function ClearESP()
        for player, objects in pairs(ESPObjects) do
            for _, obj in pairs(objects) do
                pcall(function() obj:Destroy() end)
            end
        end
        ESPObjects = {}
    end

    -- MAIN LOOP
    CreateMenu()
    print("✅ Menu created! Press INSERT to toggle")

    RunService.RenderStepped:Connect(function()
        -- Aimbot (Right Mouse Button)
        if Settings.Aimbot and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local Target = GetClosest()
            if Target and Target.Character then
                local Part = Target.Character:FindFirstChild(Settings.AimPart) or Target.Character:FindFirstChild("HumanoidRootPart")
                if Part then
                    local Pos = Camera:WorldToViewportPoint(Part.Position)
                    local DeltaX = (Pos.X - Camera.ViewportSize.X/2) * Settings.Smoothness
                    local DeltaY = (Pos.Y - Camera.ViewportSize.Y/2) * Settings.Smoothness
                    mousemoverel(DeltaX, DeltaY)
                end
            end
        end
        
        -- ESP Update
        if Settings.ESP then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    CreateESP(player)
                end
            end
        else
            ClearESP()
        end
        
        -- Walkspeed & JumpPower
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then
                if hum.WalkSpeed ~= Settings.Walkspeed then
                    hum.WalkSpeed = Settings.Walkspeed
                end
                if hum.JumpPower ~= Settings.JumpPower then
                    hum.JumpPower = Settings.JumpPower
                end
            end
            
            -- No Clip
            if Settings.NoClip then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end
    end)

    -- Cleanup
    Players.PlayerRemoving:Connect(function(player)
        if ESPObjects[player] then
            for _, obj in pairs(ESPObjects[player]) do
                pcall(function() obj:Destroy() end)
            end
            ESPObjects[player] = nil
        end
    end)
end

-- START SCRIPT
LoadFromGitHub()
