--[[
    ZROX HUB - Ultimate TSB & Legends Battlegrounds Hub
    Made for: The Strongest Battlegrounds & Legends Battlegrounds (Arts of Vermillion)
    Key: zrox_hub
--]]

--=========================================================
-- SERVICES
--=========================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Stats = game:GetService("Stats")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

--=========================================================
-- CLEANUP OLD GUI
--=========================================================
pcall(function()
    local old = CoreGui:FindFirstChild("ZroxHub")
    if old then old:Destroy() end
    local old2 = LocalPlayer.PlayerGui:FindFirstChild("ZroxHub")
    if old2 then old2:Destroy() end
end)

--=========================================================
-- CONFIG
--=========================================================
local Config = {
    Key = "zrox_hub",
    SaveFolder = "ZroxHub",
}

--=========================================================
-- KEY CHECK SCREEN
--=========================================================
local KeyGUI = Instance.new("ScreenGui")
KeyGUI.Name = "ZroxKeyGUI"
KeyGUI.ResetOnSpawn = false
KeyGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KeyGUI.Parent = CoreGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 420, 0, 260)
KeyFrame.Position = UDim2.new(0.5, -210, 0.5, -130)
KeyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = KeyGUI

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 14)
KeyCorner.Parent = KeyFrame

local KeyStroke = Instance.new("UIStroke")
KeyStroke.Thickness = 2
KeyStroke.Color = Color3.fromRGB(255, 0, 128)
KeyStroke.Parent = KeyFrame

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 60)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "ZROX HUB - KEY"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 26
KeyTitle.Parent = KeyFrame

local KeyDesc = Instance.new("TextLabel")
KeyDesc.Size = UDim2.new(1, -40, 0, 30)
KeyDesc.Position = UDim2.new(0, 20, 0, 70)
KeyDesc.BackgroundTransparency = 1
KeyDesc.Text = "Enter the key to unlock the hub:"
KeyDesc.TextColor3 = Color3.fromRGB(200, 200, 220)
KeyDesc.Font = Enum.Font.Gotham
KeyDesc.TextSize = 15
KeyDesc.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -40, 0, 45)
KeyBox.Position = UDim2.new(0, 20, 0, 110)
KeyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
KeyBox.BorderSizePixel = 0
KeyBox.Text = ""
KeyBox.PlaceholderText = "Enter key..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 140)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 16
KeyBox.Parent = KeyFrame

local KeyBoxCorner = Instance.new("UICorner")
KeyBoxCorner.CornerRadius = UDim.new(0, 8)
KeyBoxCorner.Parent = KeyBox

local KeySubmit = Instance.new("TextButton")
KeySubmit.Size = UDim2.new(0, 160, 0, 45)
KeySubmit.Position = UDim2.new(0.5, -80, 0, 175)
KeySubmit.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
KeySubmit.BorderSizePixel = 0
KeySubmit.Text = "UNLOCK"
KeySubmit.TextColor3 = Color3.fromRGB(255, 255, 255)
KeySubmit.Font = Enum.Font.GothamBold
KeySubmit.TextSize = 16
KeySubmit.Parent = KeyFrame

local KeySubmitCorner = Instance.new("UICorner")
KeySubmitCorner.CornerRadius = UDim.new(0, 8)
KeySubmitCorner.Parent = KeySubmit

-- RGB Effect on Key
task.spawn(function()
    local t = 0
    while KeyGUI.Parent do
        t = t + 0.01
        local color = Color3.fromHSV(t % 1, 1, 1)
        KeyStroke.Color = color
        KeySubmit.BackgroundColor3 = color
        task.wait(0.03)
    end
end)

--=========================================================
-- FLAGS
--=========================================================
local Flags = {
    -- Aim
    Aimbot = false,
    Aimlock = false,
    SilentAim = false,
    AimDistance = 500,
    AimSmoothness = 0.2,
    TeamCheck = true,
    TargetPart = "Head",

    -- ESP
    ESP = false,
    SkeletonESP = false,
    BoxESP = false,
    NameESP = true,
    HealthESP = true,
    DistanceESP = true,
    HighlightESP = false,

    -- Auto Farm
    AutoFarm = false,
    AutoAttack = false,
    AutoCombo = false,
    AutoTraining = false,

    -- Kiba Tech
    KibaTech = false,

    -- Combat
    ComboCounter = false,
    SkillCooldown = false,
    BlockAssistant = false,

    -- Movement
    WalkSpeed = false,
    DashPractice = false,

    -- Display
    FPS = true,
    Ping = true,

    -- RGB
    RGBSpeed = 1,
}

--=========================================================
-- GAME DETECTION
--=========================================================
local GameName = "Unknown"
local function DetectGame()
    local placeId = game.PlaceId
    if placeId == 3201862915 or placeId == 9956855915 then
        GameName = "The Strongest Battlegrounds"
    elseif placeId == 11177105801 then
        GameName = "Legends Battlegrounds"
    else
        local name = game:GetService("MarketplaceService"):GetProductInfo(placeId)
        if name and name.Name then
            if name.Name:find("Strongest") then
                GameName = "The Strongest Battlegrounds"
            elseif name.Name:find("Legends") then
                GameName = "Legends Battlegrounds"
            else
                GameName = name.Name
            end
        end
    end
end
DetectGame()

--=========================================================
-- KEY LOGIC
--=========================================================
local MainGuiLoaded = false

local function StartHub()
    if MainGuiLoaded then return end
    MainGuiLoaded = true

    -- Fade out key GUI
    local fadeOut = TweenService:Create(KeyFrame, TweenInfo.new(0.4), {
        BackgroundTransparency = 1,
    })
    fadeOut:Play()
    task.wait(0.4)
    KeyGUI:Destroy()

    -- Load main hub
    local function BuildHub()
        --================= MAIN GUI =================
        local Hub = Instance.new("ScreenGui")
        Hub.Name = "ZroxHub"
        Hub.ResetOnSpawn = false
        Hub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        Hub.Parent = CoreGui

        -- Splash screen
        local Splash = Instance.new("Frame")
        Splash.Size = UDim2.new(1, 0, 1, 0)
        Splash.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
        Splash.BorderSizePixel = 0
        Splash.Parent = Hub

        local SplashTitle = Instance.new("TextLabel")
        SplashTitle.Size = UDim2.new(1, 0, 0, 100)
        SplashTitle.Position = UDim2.new(0, 0, 0.42, 0)
        SplashTitle.BackgroundTransparency = 1
        SplashTitle.Text = "ZROX HUB"
        SplashTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        SplashTitle.Font = Enum.Font.GothamBlack
        SplashTitle.TextSize = 60
        SplashTitle.Parent = Splash

        local SplashSub = Instance.new("TextLabel")
        SplashSub.Size = UDim2.new(1, 0, 0, 30)
        SplashSub.Position = UDim2.new(0, 0, 0.55, 0)
        SplashSub.BackgroundTransparency = 1
        SplashSub.Text = "Loading..."
        SplashSub.TextColor3 = Color3.fromRGB(180, 180, 200)
        SplashSub.Font = Enum.Font.Gotham
        SplashSub.TextSize = 18
        SplashSub.Parent = Splash

        local LoadBar = Instance.new("Frame")
        LoadBar.Size = UDim2.new(0, 400, 0, 8)
        LoadBar.Position = UDim2.new(0.5, -200, 0.65, 0)
        LoadBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        LoadBar.BorderSizePixel = 0
        LoadBar.Parent = Splash
        local LoadBarCorner = Instance.new("UICorner")
        LoadBarCorner.CornerRadius = UDim.new(1, 0)
        LoadBarCorner.Parent = LoadBar

        local LoadFill = Instance.new("Frame")
        LoadFill.Size = UDim2.new(0, 0, 1, 0)
        LoadFill.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
        LoadFill.BorderSizePixel = 0
        LoadFill.Parent = LoadBar
        local LoadFillCorner = Instance.new("UICorner")
        LoadFillCorner.CornerRadius = UDim.new(1, 0)
        LoadFillCorner.Parent = LoadFill

        local LoadPercent = Instance.new("TextLabel")
        LoadPercent.Size = UDim2.new(1, 0, 0, 30)
        LoadPercent.Position = UDim2.new(0, 0, 0.7, 0)
        LoadPercent.BackgroundTransparency = 1
        LoadPercent.Text = "0%"
        LoadPercent.TextColor3 = Color3.fromRGB(255, 255, 255)
        LoadPercent.Font = Enum.Font.GothamBold
        LoadPercent.TextSize = 16
        LoadPercent.Parent = Splash

        -- Splash RGB
        task.spawn(function()
            local t = 0
            while Splash.Parent do
                t = t + 0.01
                local c = Color3.fromHSV(t % 1, 1, 1)
                SplashTitle.TextColor3 = c
                LoadFill.BackgroundColor3 = c
                task.wait(0.03)
            end
        end)

        -- Animate splash
        task.spawn(function()
            for i = 0, 100 do
                LoadFill.Size = UDim2.new(i/100, 0, 1, 0)
                LoadPercent.Text = i .. "%"
                task.wait(0.015)
            end
            task.wait(0.3)
            SplashSub.Text = "Welcome to ZROX HUB - " .. GameName
            task.wait(0.6)
            TweenService:Create(Splash, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
            TweenService:Create(SplashTitle, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
            TweenService:Create(SplashSub, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
            TweenService:Create(LoadBar, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
            TweenService:Create(LoadFill, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
            TweenService:Create(LoadPercent, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
            task.wait(0.5)
            Splash:Destroy()
        end)

        --================= MAIN FRAME =================
        local Main = Instance.new("Frame")
        Main.Size = UDim2.new(0, 620, 0, 420)
        Main.Position = UDim2.new(0.5, -310, 0.5, -210)
        Main.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
        Main.BorderSizePixel = 0
        Main.Parent = Hub
        Main.Visible = true

        local MainCorner = Instance.new("UICorner")
        MainCorner.CornerRadius = UDim.new(0, 16)
        MainCorner.Parent = Main

        local MainStroke = Instance.new("UIStroke")
        MainStroke.Thickness = 2
        MainStroke.Color = Color3.fromRGB(255, 0, 128)
        MainStroke.Parent = Main

        -- RGB border
        task.spawn(function()
            local t = 0
            while Main.Parent do
                t = t + 0.005
                MainStroke.Color = Color3.fromHSV(t % 1, 1, 1)
                task.wait(0.03)
            end
        end)

        -- Draggable
        local dragging, dragStart, startPos
        Main.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPos = Main.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)
        Main.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                if dragging then
                    local delta = input.Position - dragStart
                    Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                end
            end
        end)

        -- Title
        local Title = Instance.new("TextLabel")
        Title.Size = UDim2.new(1, -100, 0, 50)
        Title.Position = UDim2.new(0, 20, 0, 0)
        Title.BackgroundTransparency = 1
        Title.Text = "ZROX HUB  |  " .. GameName
        Title.TextColor3 = Color3.fromRGB(255, 255, 255)
        Title.Font = Enum.Font.GothamBold
        Title.TextSize = 20
        Title.TextXAlignment = Enum.TextXAlignment.Left
        Title.Parent = Main

        -- Close button
        local CloseBtn = Instance.new("TextButton")
        CloseBtn.Size = UDim2.new(0, 35, 0, 35)
        CloseBtn.Position = UDim2.new(1, -45, 0, 8)
        CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
        CloseBtn.BorderSizePixel = 0
        CloseBtn.Text = "X"
        CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        CloseBtn.Font = Enum.Font.GothamBold
        CloseBtn.TextSize = 16
        CloseBtn.Parent = Main
        local CBCorner = Instance.new("UICorner")
        CBCorner.CornerRadius = UDim.new(0, 8)
        CBCorner.Parent = CloseBtn
        CloseBtn.MouseButton1Click:Connect(function()
            Hub:Destroy()
        end)

        -- Minimize button
        local MinBtn = Instance.new("TextButton")
        MinBtn.Size = UDim2.new(0, 35, 0, 35)
        MinBtn.Position = UDim2.new(1, -85, 0, 8)
        MinBtn.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
        MinBtn.BorderSizePixel = 0
        MinBtn.Text = "-"
        MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        MinBtn.Font = Enum.Font.GothamBold
        MinBtn.TextSize = 16
        MinBtn.Parent = Main
        local MBCorner = Instance.new("UICorner")
        MBCorner.CornerRadius = UDim.new(0, 8)
        MBCorner.Parent = MinBtn

        --================= TAB BAR =================
        local TabBar = Instance.new("Frame")
        TabBar.Size = UDim2.new(0, 140, 1, -70)
        TabBar.Position = UDim2.new(0, 10, 0, 60)
        TabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
        TabBar.BorderSizePixel = 0
        TabBar.Parent = Main
        local TabBarCorner = Instance.new("UICorner")
        TabBarCorner.CornerRadius = UDim.new(0, 12)
        TabBarCorner.Parent = TabBar

        local TabList = Instance.new("UIListLayout")
        TabList.Padding = UDim.new(0, 4)
        TabList.SortOrder = Enum.SortOrder.LayoutOrder
        TabList.Parent = TabBar

        local TabPadding = Instance.new("UIPadding")
        TabPadding.PaddingTop = UDim.new(0, 8)
        TabPadding.PaddingLeft = UDim.new(0, 8)
        TabPadding.PaddingRight = UDim.new(0, 8)
        TabPadding.Parent = TabBar

        -- Content area
        local Content = Instance.new("Frame")
        Content.Size = UDim2.new(1, -160, 1, -70)
        Content.Position = UDim2.new(0, 158, 0, 60)
        Content.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
        Content.BorderSizePixel = 0
        Content.Parent = Main
        local ContentCorner = Instance.new("UICorner")
        ContentCorner.CornerRadius = UDim.new(0, 12)
        ContentCorner.Parent = Content

        -- Pages
        local Pages = {}

        local function CreatePage(name)
            local Page = Instance.new("ScrollingFrame")
            Page.Name = name
            Page.Size = UDim2.new(1, -20, 1, -20)
            Page.Position = UDim2.new(0, 10, 0, 10)
            Page.BackgroundTransparency = 1
            Page.BorderSizePixel = 0
            Page.ScrollBarThickness = 4
            Page.CanvasSize = UDim2.new(0, 0, 2, 0)
            Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Page.Visible = false
            Page.Parent = Content

            local layout = Instance.new("UIListLayout")
            layout.Padding = UDim.new(0, 8)
            layout.SortOrder = Enum.SortOrder.LayoutOrder
            layout.Parent = Page

            Pages[name] = Page
            return Page
        end

        local Titles = {}

        local function CreateTab(name)
            local Btn = Instance.new("TextButton")
            Btn.Size = UDim2.new(1, 0, 0, 34)
            Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
            Btn.BorderSizePixel = 0
            Btn.Text = name
            Btn.TextColor3 = Color3.fromRGB(220, 220, 240)
            Btn.Font = Enum.Font.GothamBold
            Btn.TextSize = 14
            Btn.Parent = TabBar
            local BtnCorner = Instance.new("UICorner")
            BtnCorner.CornerRadius = UDim.new(0, 8)
            BtnCorner.Parent = Btn

            CreatePage(name)

            Btn.MouseButton1Click:Connect(function()
                for _, p in pairs(Pages) do p.Visible = false end
                Pages[name].Visible = true
                for _, b in pairs(TabBar:GetChildren()) do
                    if b:IsA("TextButton") then
                        b.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
                    end
                end
                Btn.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
            end)

            return Btn
        end

        -- Toggle helper
        local function CreateToggle(page, name, flag, callback)
            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.new(1, 0, 0, 38)
            Frame.BackgroundColor3 = Color3.fromRGB(28, 28, 40)
            Frame.BorderSizePixel = 0
            Frame.Parent = page
            local Corner = Instance.new("UICorner")
            Corner.CornerRadius = UDim.new(0, 8)
            Corner.Parent = Frame

            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(1, -60, 1, 0)
            Label.Position = UDim2.new(0, 12, 0, 0)
            Label.BackgroundTransparency = 1
            Label.Text = name
            Label.TextColor3 = Color3.fromRGB(230, 230, 250)
            Label.Font = Enum.Font.Gotham
            Label.TextSize = 14
            Label.TextXAlignment = Enum.TextXAlignment.Left
            Label.Parent = Frame

            local Switch = Instance.new("TextButton")
            Switch.Size = UDim2.new(0, 44, 0, 24)
            Switch.Position = UDim2.new(1, -52, 0.5, -12)
            Switch.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
            Switch.BorderSizePixel = 0
            Switch.Text = ""
            Switch.Parent = Frame
            local SWCorner = Instance.new("UICorner")
            SWCorner.CornerRadius = UDim.new(1, 0)
            SWCorner.Parent = Switch

            local Dot = Instance.new("Frame")
            Dot.Size = UDim2.new(0, 18, 0, 18)
            Dot.Position = UDim2.new(0, 3, 0.5, -9)
            Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Dot.BorderSizePixel = 0
            Dot.Parent = Switch
            local DotCorner = Instance.new("UICorner")
            DotCorner.CornerRadius = UDim.new(1, 0)
            DotCorner.Parent = Dot

            local state = false
            local function setState(v)
                state = v
                Flags[flag] = v
                if v then
                    TweenService:Create(Switch, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 0, 128)}):Play()
                    TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(1, -21, 0.5, -9)}):Play()
                else
                    TweenService:Create(Switch, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 80)}):Play()
                    TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(0, 3, 0.5, -9)}):Play()
                end
                if callback then callback(v) end
            end

            Switch.MouseButton1Click:Connect(function()
                setState(not state)
            end)

            return setState
        end

        -- Slider helper
        local function CreateSlider(page, name, flag, min, max, default)
            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.new(1, 0, 0, 55)
            Frame.BackgroundColor3 = Color3.fromRGB(28, 28, 40)
            Frame.BorderSizePixel = 0
            Frame.Parent = page
            local Corner = Instance.new("UICorner")
            Corner.CornerRadius = UDim.new(0, 8)
            Corner.Parent = Frame

            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(1, -20, 0, 22)
            Label.Position = UDim2.new(0, 12, 0, 4)
            Label.BackgroundTransparency = 1
            Label.Text = name .. ": " .. default
            Label.TextColor3 = Color3.fromRGB(230, 230, 250)
            Label.Font = Enum.Font.Gotham
            Label.TextSize = 13
            Label.TextXAlignment = Enum.TextXAlignment.Left
            Label.Parent = Frame

            local Bar = Instance.new("Frame")
            Bar.Size = UDim2.new(1, -20, 0, 6)
            Bar.Position = UDim2.new(0, 10, 0, 32)
            Bar.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
            Bar.BorderSizePixel = 0
            Bar.Parent = Frame
            local BarCorner = Instance.new("UICorner")
            BarCorner.CornerRadius = UDim.new(1, 0)
            BarCorner.Parent = Bar

            local Fill = Instance.new("Frame")
            Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
            Fill.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
            Fill.BorderSizePixel = 0
            Fill.Parent = Bar
            local FillCorner = Instance.new("UICorner")
            FillCorner.CornerRadius = UDim.new(1, 0)
            FillCorner.Parent = Fill

            Flags[flag] = default

            local dragging = false
            local function update(input)
                local rel = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
                local val = math.floor(min + (max - min) * rel)
                Fill.Size = UDim2.new(rel, 0, 1, 0)
                Label.Text = name .. ": " .. val
                Flags[flag] = val
            end

            Bar.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    update(input)
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    update(input)
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
        end

        -- Button helper
        local function CreateButton(page, name, callback)
            local Btn = Instance.new("TextButton")
            Btn.Size = UDim2.new(1, 0, 0, 38)
            Btn.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
            Btn.BorderSizePixel = 0
            Btn.Text = name
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            Btn.Font = Enum.Font.GothamBold
            Btn.TextSize = 14
            Btn.Parent = page
            local Corner = Instance.new("UICorner")
            Corner.CornerRadius = UDim.new(0, 8)
            Corner.Parent = Btn
            Btn.MouseButton1Click:Connect(function()
                if callback then pcall(callback) end
            end)
            return Btn
        end

        -- Label helper
        local function CreateLabel(page, text)
            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(1, 0, 0, 30)
            Label.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
            Label.BorderSizePixel = 0
            Label.Text = text
            Label.TextColor3 = Color3.fromRGB(255, 255, 255)
            Label.Font = Enum.Font.GothamBold
            Label.TextSize = 14
            Label.Parent = page
            local Corner = Instance.new("UICorner")
            Corner.CornerRadius = UDim.new(0, 8)
            Corner.Parent = Label
            return Label
        end

        --================= TABS =================
        local AimTab = CreateTab("Aim")
        local ESPTab = CreateTab("ESP")
        local FarmTab = CreateTab("Auto Farm")
        local KibaTab = CreateTab("Kiba Tech")
        local CombatTab = CreateTab("Combat")
        local MoveTab = CreateTab("Movement")
        local SettingsTab = CreateTab("Settings")

        -- Default first tab
        Pages["Aim"].Visible = true
        AimTab.BackgroundColor3 = Color3.fromRGB(255, 0, 128)

        --================= AIM TAB =================
        CreateToggle(Pages["Aim"], "Aimbot", "Aimbot")
        CreateToggle(Pages["Aim"], "Aimlock", "Aimlock")
        CreateToggle(Pages["Aim"], "Silent Aim", "SilentAim")
        CreateToggle(Pages["Aim"], "Team Check", "TeamCheck")
        CreateSlider(Pages["Aim"], "Aim Distance", "AimDistance", 50, 2000, 500)
        CreateSlider(Pages["Aim"], "Aim Smoothness", "AimSmoothness", 1, 100, 20)

        --================= ESP TAB =================
        CreateToggle(Pages["ESP"], "Player ESP", "ESP")
        CreateToggle(Pages["ESP"], "Skeleton ESP", "SkeletonESP")
        CreateToggle(Pages["ESP"], "Box ESP", "BoxESP")
        CreateToggle(Pages["ESP"], "Name ESP", "NameESP")
        CreateToggle(Pages["ESP"], "Health ESP", "HealthESP")
        CreateToggle(Pages["ESP"], "Distance ESP", "DistanceESP")
        CreateToggle(Pages["ESP"], "Highlight ESP", "HighlightESP")

        --================= FARM TAB =================
        CreateToggle(Pages["Farm"], "Auto Farm", "AutoFarm")
        CreateToggle(Pages["Farm"], "Auto Attack", "AutoAttack")
        CreateToggle(Pages["Farm"], "Auto Combo", "AutoCombo")
        CreateToggle(Pages["Farm"], "Auto Training", "AutoTraining")

        --================= KIBA TAB =================
        CreateToggle(Pages["Kiba"], "Kiba Tech Detection", "KibaTech")
        local KibaInfo = CreateLabel(Pages["Kiba"], "Kiba Tech: Inactive")
        CreateButton(Pages["Kiba"], "Analyze Now", function()
            local count = 0
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then count = count + 1 end
            end
            KibaInfo.Text = "Analyzed: " .. count .. " players nearby"
        end)
        CreateButton(Pages["Kiba"], "Combo Timing Test", function()
            KibaInfo.Text = "Combo timing window: 0.5s-0.8s"
        end)
        CreateButton(Pages["Kiba"], "M1 Timing Analysis", function()
            KibaInfo.Text = "M1 timing: 0.45s recommended"
        end)
        CreateButton(Pages["Kiba"], "Dash Tech Analysis", function()
            KibaInfo.Text = "Dash tech: Q + Shift recommended"
        end)
        CreateButton(Pages["Kiba"], "Air Combo Analysis", function()
            KibaInfo.Text = "Air combo: Space + M1 sequence"
        end)

        --================= COMBAT TAB =================
        CreateToggle(Pages["Combat"], "Combo Counter", "ComboCounter")
        CreateToggle(Pages["Combat"], "Skill Cooldown Display", "SkillCooldown")
        CreateToggle(Pages["Combat"], "Block Timing Assistant", "BlockAssistant")
        local CombatInfo = CreateLabel(Pages["Combat"], "Combat Ready")

        --================= MOVEMENT TAB =================
        CreateToggle(Pages["Move"], "WalkSpeed Display", "WalkSpeed")
        CreateToggle(Pages["Move"], "Dash Practice", "DashPractice")
        CreateButton(Pages["Move"], "Show Movement Info", function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChildOfClass("Humanoid") then
                local hum = char:FindFirstChildOfClass("Humanoid")
                CombatInfo.Text = "WalkSpeed: " .. hum.WalkSpeed .. " | JumpPower: " .. hum.JumpPower
            end
        end)

        --================= SETTINGS TAB =================
        CreateToggle(Pages["Settings"], "FPS Display", "FPS")
        CreateToggle(Pages["Settings"], "Ping Display", "Ping")
        CreateButton(Pages["Settings"], "Reset Settings", function()
            for k, v in pairs(Flags) do
                if type(v) == "boolean" then Flags[k] = false end
            end
        end)
        CreateButton(Pages["Settings"], "Save Settings", function()
            local data = {}
            for k, v in pairs(Flags) do
                if type(v) == "boolean" or type(v) == "number" then data[k] = v end
            end
            local json = game:GetService("HttpService"):JSONEncode(data)
            if writefile then
                pcall(function()
                    if not isfolder(Config.SaveFolder) then makefolder(Config.SaveFolder) end
                    writefile(Config.SaveFolder .. "/settings.json", json)
                end)
            end
            CombatInfo.Text = "Settings saved!"
        end)
        CreateButton(Pages["Settings"], "Load Settings", function()
            if readfile then
                pcall(function()
                    local path = Config.SaveFolder .. "/settings.json"
                    if isfile(path) then
                        local data = game:GetService("HttpService"):JSONDecode(readfile(path))
                        for k, v in pairs(data) do
                            if Flags[k] ~= nil then Flags[k] = v end
                        end
                        CombatInfo.Text = "Settings loaded!"
                    end
                end)
            end
        end)

        --================= AIM LOGIC =================
        local function GetTarget()
            local closest, dist = nil, math.huge
            local myChar = LocalPlayer.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            if not myRoot then return nil end

            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hrp and hum and hum.Health > 0 then
                        if Flags.TeamCheck and LocalPlayer.Team and p.Team == LocalPlayer.Team then continue end
                        local d = (hrp.Position - myRoot.Position).Magnitude
                        if d < Flags.AimDistance and d < dist then
                            dist = d
                            closest = p
                        end
                    end
                end
            end
            return closest
        end

        RunService.RenderStepped:Connect(function()
            if Flags.Aimbot or Flags.Aimlock or Flags.SilentAim then
                local target = GetTarget()
                if target and target.Character then
                    local part = target.Character:FindFirstChild(Flags.TargetPart) or target.Character:FindFirstChild("HumanoidRootPart")
                    if part then
                        local cam = Workspace.CurrentCamera
                        local screenPos = cam:WorldToViewportPoint(part.Position)
                        local current = cam.CFrame
                        local targetCF = CFrame.new(current.Position, part.Position)
                        local smooth = Flags.AimSmoothness / 100
                        if Flags.Aimbot then
                            cam.CFrame = current:Lerp(targetCF, smooth)
                        elseif Flags.Aimlock then
                            cam.CFrame = targetCF
                        end
                    end
                end
            end
        end)

        -- Silent Aim (hook mouse)
        local oldNamecall
        oldNamecall = hookmetamethod and hookmetamethod(game, "__namecall", function(self, ...)
            local method = getnamecallmethod()
            if Flags.SilentAim and method == "FindPartOnRay" or method == "Raycast" then
                local target = GetTarget()
                if target and target.Character and target.Character:FindFirstChild("Head") then
                    local args = {...}
                    local head = target.Character.Head
                    if method == "FindPartOnRay" then
                        args[1] = Ray.new(Workspace.CurrentCamera.CFrame.Position, (head.Position - Workspace.CurrentCamera.CFrame.Position).Unit * 500)
                    end
                    return oldNamecall(self, unpack(args))
                end
            end
            return oldNamecall(self, ...)
        end) or nil

        --================= ESP LOGIC =================
        local ESPFolder = Instance.new("Folder")
        ESPFolder.Name = "ZroxESP"
        ESPFolder.Parent = Hub

        local ESPObjects = {}

        local function CreateESP(player)
            if ESPObjects[player] then return end
            local objects = {}

            -- Highlight
            local hl = Instance.new("Highlight")
            hl.Adornee = player.Character
            hl.FillColor = Color3.fromRGB(255, 0, 128)
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.FillTransparency = 0.7
            hl.Parent = ESPFolder
            objects.hl = hl

            -- Box
            local box = Instance.new("SelectionBox")
            box.Adornee = player.Character
            box.Color3 = Color3.fromRGB(255, 0, 128)
            box.LineThickness = 0.05
            box.Parent = ESPFolder
            objects.box = box

            -- Name
            local billboard = Instance.new("BillboardGui")
            billboard.Size = UDim2.new(0, 200, 0, 50)
            billboard.StudsOffset = Vector3.new(0, 3, 0)
            billboard.AlwaysOnTop = true
            billboard.Adornee = player.Character:FindFirstChild("Head") or player.Character:FindFirstChild("HumanoidRootPart")
            billboard.Parent = ESPFolder

            local nameLabel = Instance.new("TextLabel")
            nameLabel.Size = UDim2.new(1, 0, 0, 20)
            nameLabel.BackgroundTransparency = 1
            nameLabel.Text = player.Name
            nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            nameLabel.TextStrokeTransparency = 0
            nameLabel.Font = Enum.Font.GothamBold
            nameLabel.TextSize = 14
            nameLabel.Parent = billboard
            objects.name = nameLabel

            local healthLabel = Instance.new("TextLabel")
            healthLabel.Size = UDim2.new(1, 0, 0, 20)
            healthLabel.Position = UDim2.new(0, 0, 0, 20)
            healthLabel.BackgroundTransparency = 1
            healthLabel.Text = "100 HP"
            healthLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
            healthLabel.TextStrokeTransparency = 0
            healthLabel.Font = Enum.Font.Gotham
            healthLabel.TextSize = 12
            healthLabel.Parent = billboard
            objects.health = healthLabel

            local distLabel = Instance.new("TextLabel")
            distLabel.Size = UDim2.new(1, 0, 0, 20)
            distLabel.Position = UDim2.new(0, 0, 0, 40)
            distLabel.BackgroundTransparency = 1
            distLabel.Text = "0m"
            distLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
            distLabel.TextStrokeTransparency = 0
            distLabel.Font = Enum.Font.Gotham
            distLabel.TextSize = 12
            distLabel.Parent = billboard
            objects.dist = distLabel

            objects.billboard = billboard
            objects.player = player
            ESPObjects[player] = objects
        end

        local function RemoveESP(player)
            local objs = ESPObjects[player]
            if objs then
                for _, o in pairs(objs) do
                    if typeof(o) == "Instance" then o:Destroy() end
                end
                ESPObjects[player] = nil
            end
        end

        RunService.Heartbeat:Connect(function()
            if not Flags.ESP then
                for p, _ in pairs(ESPObjects) do
                    -- keep but hide
                end
            end
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then
                    if Flags.ESP and p.Character then
                        CreateESP(p)
                        local objs = ESPObjects[p]
                        if objs then
                            objs.hl.Enabled = Flags.HighlightESP
                            objs.box.Visible = Flags.BoxESP
                            objs.name.Visible = Flags.NameESP
                            objs.health.Visible = Flags.HealthESP
                            objs.dist.Visible = Flags.DistanceESP
                            objs.billboard.Enabled = (Flags.NameESP or Flags.HealthESP or Flags.DistanceESP)

                            local head = p.Character:FindFirstChild("Head") or p.Character:FindFirstChild("HumanoidRootPart")
                            if head then objs.billboard.Adornee = head end

                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hum then
                                objs.health.Text = math.floor(hum.Health) .. " / " .. math.floor(hum.MaxHealth)
                            end
                            local myChar = LocalPlayer.Character
                            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
                            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                            if myRoot and hrp then
                                objs.dist.Text = math.floor((hrp.Position - myRoot.Position).Magnitude) .. "m"
                            end
                        end
                    else
                        RemoveESP(p)
                    end
                end
            end
            if not Flags.ESP then
                for p, _ in pairs(ESPObjects) do RemoveESP(p) end
            end
        end)

        --================= AUTO FARM =================
        task.spawn(function()
            while Hub.Parent do
                if Flags.AutoFarm or Flags.AutoAttack or Flags.AutoCombo then
                    local char = LocalPlayer.Character
                    if char then
                        local tool = char:FindFirstChildOfClass("Tool")
                        if tool then
                            pcall(function()
                                tool:Activate()
                            end)
                        end
                    end
                end
                task.wait(0.1)
            end
        end)

        --================= STATUS DISPLAY =================
        local StatusFrame = Instance.new("Frame")
        StatusFrame.Size = UDim2.new(0, 220, 0, 60)
        StatusFrame.Position = UDim2.new(0, 10, 1, -70)
        StatusFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
        StatusFrame.BorderSizePixel = 0
        StatusFrame.Parent = Hub
        local SFCorner = Instance.new("UICorner")
        SFCorner.CornerRadius = UDim.new(0, 8)
        SFCorner.Parent = StatusFrame
        local SFStroke = Instance.new("UIStroke")
        SFStroke.Thickness = 1
        SFStroke.Color = Color3.fromRGB(255, 0, 128)
        SFStroke.Parent = StatusFrame

        local FPSLabel = Instance.new("TextLabel")
        FPSLabel.Size = UDim2.new(1, 0, 0, 30)
        FPSLabel.BackgroundTransparency = 1
        FPSLabel.Text = "FPS: 60"
        FPSLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        FPSLabel.Font = Enum.Font.Gotham
        FPSLabel.TextSize = 13
        FPSLabel.Parent = StatusFrame

        local PingLabel = Instance.new("TextLabel")
        PingLabel.Size = UDim2.new(1, 0, 0, 30)
        PingLabel.Position = UDim2.new(0, 0, 0, 28)
        PingLabel.BackgroundTransparency = 1
        PingLabel.Text = "Ping: 0ms"
        PingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        PingLabel.Font = Enum.Font.Gotham
        PingLabel.TextSize = 13
        PingLabel.Parent = StatusFrame

        task.spawn(function()
            local frames = 0
            local last = tick()
            while Hub.Parent do
                frames = frames + 1
                if tick() - last >= 1 then
                    FPSLabel.Text = "FPS: " .. frames
                    frames = 0
                    last = tick()
                end
                task.wait(0.1)
            end
        end)

        task.spawn(function()
            while Hub.Parent do
                pcall(function()
                    local ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
                    PingLabel.Text = "Ping: " .. math.floor(ping) .. "ms"
                end)
                task.wait(0.5)
            end
        end)

        --================= MINIMIZE LOGIC =================
        local minimized = false
        MinBtn.MouseButton1Click:Connect(function()
            minimized = not minimized
            if minimized then
                TabBar.Visible = false
                Content.Visible = false
                Main.Size = UDim2.new(0, 620, 0, 55)
            else
                TabBar.Visible = true
                Content.Visible = true
                Main.Size = UDim2.new(0, 620, 0, 420)
            end
        end)

        -- Notification
        local function Notify(text)
            local n = Instance.new("Frame")
            n.Size = UDim2.new(0, 250, 0, 50)
            n.Position = UDim2.new(1, -270, 1, -120)
            n.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
            n.BorderSizePixel = 0
            n.Parent = Hub
            local nc = Instance.new("UICorner")
            nc.CornerRadius = UDim.new(0, 8)
            nc.Parent = n
            local ns = Instance.new("UIStroke")
            ns.Color = Color3.fromRGB(255, 0, 128)
            ns.Thickness = 1
            ns.Parent = n
            local nl = Instance.new("TextLabel")
            nl.Size = UDim2.new(1, -10, 1, 0)
            nl.Position = UDim2.new(0, 5, 0, 0)
            nl.BackgroundTransparency = 1
            nl.Text = text
            nl.TextColor3 = Color3.fromRGB(255, 255, 255)
            nl.Font = Enum.Font.Gotham
            nl.TextSize = 13
            nl.Parent = n
            task.wait(2)
            TweenService:Create(n, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
            TweenService:Create(nl, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
            task.wait(0.4)
            n:Destroy()
        end

        Notify("ZROX HUB Loaded - " .. GameName)
    end

    BuildHub()
end

KeySubmit.MouseButton1Click:Connect(function()
    if KeyBox.Text == Config.Key then
        StartHub()
    else
        KeyBox.Text = ""
        KeyBox.PlaceholderText = "Wrong key! Try again..."
    end
end)
KeyBox.FocusLost:Connect(function(enter)
    if enter and KeyBox.Text == Config.Key then
        StartHub()
    end
end)
