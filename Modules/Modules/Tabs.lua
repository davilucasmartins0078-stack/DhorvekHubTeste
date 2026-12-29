
local Tabs = {}

function Tabs.Create(parent, names, pages)
    local selectedTab = nil

    local function selectTab(name)
        for tabName, page in pairs(pages) do
            page.Visible = tabName == name
        end

        selectedTab = name
    end

    for _, name in ipairs(names) do
        local button = Instance.new("TextButton")

        button.Name = name
        button.Size = UDim2.new(1, -10, 0, 40)
        button.BackgroundColor3 =
            Color3.fromRGB(20, 20, 20)

        button.Text = name
        button.TextColor3 =
            Color3.fromRGB(245, 245, 245)

        button.Font = Enum.Font.GothamBold
        button.TextSize = 14
        button.Parent = parent

        Instance.new("UICorner", button).CornerRadius =
            UDim.new(0, 7)

        button.MouseButton1Click:Connect(function()
            selectTab(name)
        end)
    end

    return {
        Select = selectTab,
        GetSelected = function()
            return selectedTab
        end
    }
end

return Tabs
