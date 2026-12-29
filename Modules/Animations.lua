local TweenService = game:GetService("TweenService")

local Animations = {}

function Animations.Open(object)
    object.Visible = true
    object.Size = UDim2.fromOffset(0, 0)

    local tween = TweenService:Create(
        object,
        TweenInfo.new(
            0.3,
            Enum.EasingStyle.Back,
            Enum.EasingDirection.Out
        ),
        {
            Size = UDim2.fromOffset(520, 330)
        }
    )

    tween:Play()
    return tween
end

function Animations.Close(object)
    local tween = TweenService:Create(
        object,
        TweenInfo.new(0.2),
        {
            Size = UDim2.fromOffset(0, 0)
        }
    )

    tween:Play()
    tween.Completed:Connect(function()
        object.Visible = false
    end)

    return tween
end

return Animations
