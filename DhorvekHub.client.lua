
--================================
-- DHORVEK HUB | VERSION 2.0
--================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "DhorvekHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local BLACK = Color3.fromRGB(12, 12, 12)
local DARK = Color3.fromRGB(22, 22, 22)
local WHITE = Color3.fromRGB(245, 245, 245)
local GRAY = Color3.fromRGB(145, 145, 145)

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(520, 330)
main.Position = UDim2.new(0.5, -260, 0.5, -165)
main.BackgroundColor3 = BLACK
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(65, 65, 65)
stroke.Parent = main

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = DARK
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.fromOffset(18, 0)
title.BackgroundTransparency = 1
title.Text = "DHORVEK HUB"
title.TextColor3 = WHITE
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(38, 38)
close.Position = UDim2.new(1, -45, 0, 8)
close.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
close.Text = "X"
close.TextColor3 = WHITE
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.Parent = header

Instance.new("UICorner", close).CornerRadius =
    UDim.new(0, 8)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 135, 1, -65)
sidebar.Position = UDim2.fromOffset(8, 60)
sidebar.BackgroundColor3 = DARK
sidebar.BorderSizePixel = 0
sidebar.Parent = main

Instance.new("UICorner", sidebar).CornerRadius =
    UDim.new(0, 8)

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 8)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 12)
sidePadding.Parent = sidebar

-- CONTENT
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -160, 1, -70)
content.Position = UDim2.fromOffset(150, 62)
content.BackgroundTransparency = 1
content.Parent = main

local pages = {}
local buttons = {}

local function createPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.Parent = page

    pages[name] = page
    return page
end

local function createLabel(parent, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 0, 40)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = WHITE
    label.Font = Enum.Font.GothamBold
    label.TextSize = 17
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

local function createButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -10, 0, 42)
    button.BackgroundColor3 = DARK
    button.Text = text
    button.TextColor3 = WHITE
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.Parent = parent

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function createTab(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 40)
    button.BackgroundColor3 = BLACK
    button.Text = name
    button.TextColor3 = GRAY
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    buttons[name] = button

    button.MouseButton1Click:Connect(function()
        for pageName, page in pairs(pages) do
            page.Visible = pageName == name
            buttons[pageName].BackgroundColor3 =
                page.Visible and Color3.fromRGB(55, 55, 55) or BLACK
            buttons[pageName].TextColor3 =
                page.Visible and WHITE or GRAY
        end
    end)
end

-- HOME
local home = createPage("Início")
createLabel(home, "Bem-vindo ao Dhorvek Hub")
createLabel(home, "Versão 2.0")
createLabel(home, "Desenvolvido por Dhorvek")

-- VISUAL
local visual = createPage("Visual")
createLabel(visual, "CONFIGURAÇÕES VISUAIS")

local markers = false

createButton(visual, "Marcadores de teste: OFF", function()
    markers = not markers
end)

-- SETTINGS
local settings = createPage("Configurações")
createLabel(settings, "CONFIGURAÇÕES")

local animations = true

createButton(settings, "Animações: ON", function()
    animations = not animations
end)

-- TABS
createTab("Início")
createTab("Visual")
createTab("Configurações")

-- OPEN MENU
local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(115, 42)
open.Position = UDim2.new(0, 15, 0.5, 0)
open.BackgroundColor3 = BLACK
open.Text = "DHORVEK"
open.TextColor3 = WHITE
open.Font = Enum.Font.GothamBold
open.TextSize = 15
open.Parent = gui

Instance.new("UICorner", open).CornerRadius =
    UDim.new(0, 9)

open.MouseButton1Click:Connect(function()
    main.Visible = true
    main.Size = UDim2.fromOffset(480, 300)

    if animations then
        TweenService:Create(
            main,
            TweenInfo.new(0.25, Enum.EasingStyle.Back),
            {Size = UDim2.fromOffset(520, 330)}
        ):Play()
    else
        main.Size = UDim2.fromOffset(520, 330)
    end

    pages["Início"].Visible = true
end)

close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

print("DHORVEK HUB 2.0 LOADED")
