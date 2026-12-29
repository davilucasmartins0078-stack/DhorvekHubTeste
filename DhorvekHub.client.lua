
-- DHORVEK HUB
-- Version 1.0

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DhorvekHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Botão para abrir
local open = Instance.new("TextButton")
open.Size = UDim2.new(0, 110, 0, 40)
open.Position = UDim2.new(0, 20, 0.5, 0)
open.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
open.TextColor3 = Color3.new(1, 1, 1)
open.Text = "DHORVEK"
open.TextSize = 16
open.Parent = gui

Instance.new("UICorner", open).CornerRadius = UDim.new(0, 8)

-- Janela principal
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 250)
frame.Position = UDim2.new(0.5, -175, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
frame.Visible = false
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "DHORVEK HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Botão fechar
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 35, 0, 35)
close.Position = UDim2.new(1, -42, 0, 8)
close.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = frame

-- Abrir e fechar
open.MouseButton1Click:Connect(function()
    frame.Visible = true
end)

close.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

print("Dhorvek Hub carregado!")
