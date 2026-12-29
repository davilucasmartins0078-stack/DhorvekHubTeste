
--========================================
-- DHORVEK HUB | VERSION 3.0
-- Developer: Dhorvek
--========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- CONFIGURATION
local Config = {
    Name = "DHORVEK HUB",
    Version = "3.0",
    Animations = true
}

local Theme = {
    Background = Color3.fromRGB(9, 9, 9),
    Secondary = Color3.fromRGB(20, 20, 20),
    Selected = Color3.fromRGB(48, 48, 48),
    White = Color3.fromRGB(245, 245, 245),
    Gray = Color3.fromRGB(145, 145, 145),
    Border = Color3.fromRGB(55, 55, 55)
}

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "DhorvekHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(520, 340)
main.Position = UDim2.fromScale(0.5, 0.5)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.BackgroundColor3 = Theme.Background
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local border = Instance.new("UIStroke")
border.Color = Theme.Border
border.Parent = main

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = Theme.Secondary
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -65, 1, 0)
title.Position = UDim2.fromOffset(16, 0)
title.BackgroundTransparency = 1
title.Text = Config.Name
title.TextColor3 = Theme.White
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(36, 36)
close.Position = UDim2.new(1, -44, 0, 9)
close.BackgroundColor3 = Theme.Selected
close.Text = "X"
close.TextColor3 = Theme.White
close.Font = Enum.Font.GothamBold
close.TextSize = 15
close.Parent = header

Instance.new("UICorner", close).CornerRadius =
    UDim.new(0, 8)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 140, 1, -70)
sidebar.Position = UDim2.fromOffset(8, 62)
sidebar.BackgroundColor3 = Theme.Secondary
sidebar.BorderSizePixel = 0
sidebar.Parent = main

Instance.new("UICorner", sidebar).CornerRadius =
    UDim.new(0, 8)

local sidebarLayout = Instance.new("UIListLayout")
sidebarLayout.Padding = UDim.new(0, 8)
sidebarLayout.HorizontalAlignment =
    Enum.HorizontalAlignment.Center
sidebarLayout.Parent = sidebar

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 12)
padding.Parent = sidebar

-- CONTENT
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -160, 1, -70)
content.Position = UDim2.fromOffset(152, 62)
content.BackgroundTransparency = 1
content.Parent = main

local pages = {}
local tabs = {}

-- NOTIFICATIONS
local function notify(message)
    local notification = Instance.new("TextLabel")

    notification.Size = UDim2.fromOffset(250, 42)
    notification.Position = UDim2.new(1, -265, 1, -55)
    notification.BackgroundColor3 = Theme.Secondary
    notification.Text = message
    notification.TextColor3 = Theme.White
    notification.Font = Enum.Font.Gotham
    notification.TextSize = 13
    notification.Parent = gui

    Instance.new("UICorner", notification).CornerRadius =
        UDim.new(0, 8)

    task.delay(3, function()
        if notification.Parent then
            notification:Destroy()
        end
    end)
end

-- PAGE CREATION
local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(
            0, 0, 0, layout.AbsoluteContentSize.Y + 15
        )
    end)

    pages[name] = page
    return page
end

-- LABEL
local function createLabel(parent, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 0, 38)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Theme.White
    label.Font = Enum.Font.GothamBold
    label.TextSize = 16
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent

    return label
end

-- BUTTON
local function createButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -10, 0, 42)
    button.BackgroundColor3 = Theme.Secondary
    button.Text = text
    button.TextColor3 = Theme.White
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.Parent = parent

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(callback)

    return button
end

-- TAB SYSTEM
local function selectTab(name)
    for tabName, page in pairs(pages) do
        local selected = tabName == name

        page.Visible = selected

        tabs[tabName].BackgroundColor3 =
            selected and Theme.Selected or Theme.Background

        tabs[tabName].TextColor3 =
            selected and Theme.White or Theme.Gray
    end
end

local function createTab(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 40)
    button.BackgroundColor3 = Theme.Background
    button.Text = name
    button.TextColor3 = Theme.Gray
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    tabs[name] = button

    button.MouseButton1Click:Connect(function()
        selectTab(name)
    end)
end

-- HOME
local home = createPage("Início")

createLabel(home, "Bem-vindo ao Dhorvek Hub")
createLabel(home, "Versão " .. Config.Version)
createLabel(home, "Desenvolvido por Dhorvek")

createButton(home, "Verificar informações", function()
    notify("Dhorvek Hub " .. Config.Version)
end)

-- VISUAL
local visual = createPage("Visual")

createLabel(visual, "CONFIGURAÇÕES VISUAIS")

local markers = false

-- CORREÇÃO DO MARKER BUTTON
local markerButton

markerButton = createButton(
    visual,
    "Marcadores de teste: OFF",
    function()
        markers = not markers

        markerButton.Text =
            "Marcadores de teste: " ..
            (markers and "ON" or "OFF")

        notify("Configuração atualizada")
    end
)

-- SETTINGS
local settings = createPage("Configurações")

createLabel(settings, "PERSONALIZAÇÃO")

local animationButton

animationButton = createButton(
    settings,
    "Animações: ON",
    function()
        Config.Animations = not Config.Animations

        animationButton.Text =
            "Animações: " ..
            (Config.Animations and "ON" or "OFF")

        notify("Configuração atualizada")
    end
)

createLabel(settings, "DHORVEK HUB | 3.0")

-- CREATE TABS
createTab("Início")
createTab("Visual")
createTab("Configurações")

selectTab("Início")

-- OPEN BUTTON
local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(115, 42)
open.Position = UDim2.new(0, 15, 0.5, 0)
open.BackgroundColor3 = Theme.Background
open.Text = "DHORVEK"
open.TextColor3 = Theme.White
open.Font = Enum.Font.GothamBold
open.TextSize = 15
open.Parent = gui

Instance.new("UICorner", open).CornerRadius =
    UDim.new(0, 9)

-- OPEN ANIMATION
open.MouseButton1Click:Connect(function()
    main.Visible = true

    if Config.Animations then
        main.Size = UDim2.fromOffset(0, 0)

        TweenService:Create(
            main,
            TweenInfo.new(
                0.3,
                Enum.EasingStyle.Back,
                Enum.EasingDirection.Out
            ),
            {
                Size = UDim2.fromOffset(520, 340)
            }
        ):Play()
    else
        main.Size = UDim2.fromOffset(520, 340)
    end

    selectTab("Início")
end)

-- CLOSE
close.MouseButton1Click:Connect(function()
    if Config.Animations then
        local tween = TweenService:Create(
            main,
            TweenInfo.new(0.2),
            {
                Size = UDim2.fromOffset(0, 0)
            }
        )

        tween:Play()

        tween.Completed:Connect(function()
            main.Visible = false
            main.Size = UDim2.fromOffset(520, 340)
        end)
    else
        main.Visible = false
    end
end)

print("DHORVEK HUB 3.0 LOADED")
