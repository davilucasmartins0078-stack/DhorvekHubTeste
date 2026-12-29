local TweenService = game:GetService("TweenService")

local Notifications = {}

function Notifications.Create(parent, message)
    local notification = Instance.new("TextLabel")

    notification.Size = UDim2.fromOffset(250, 45)
    notification.Position = UDim2.new(1, 270, 1, -65)
    notification.BackgroundColor3 =
        Color3.fromRGB(20, 20, 20)

    notification.Text = message
    notification.TextColor3 =
        Color3.fromRGB(255, 255, 255)

    notification.TextSize = 14
    notification.Font = Enum.Font.GothamBold
    notification.Parent = parent

    Instance.new("UICorner", notification).CornerRadius =
        UDim.new(0, 8)

    TweenService:Create(
        notification,
        TweenInfo.new(0.3),
        {
            Position = UDim2.new(1, -265, 1, -65)
        }
    ):Play()

    task.delay(3, function()
        if notification.Parent then
            notification:Destroy()
        end
    end)

    return notification
end

return Notifications
