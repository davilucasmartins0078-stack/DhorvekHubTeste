
local Tabs = {}

local BLACK = Color3.fromRGB(20, 20, 20)
local SELECTED = Color3.fromRGB(65, 65, 65)
local WHITE = Color3.fromRGB(245, 245, 245)
local GRAY = Color3.fromRGB(145, 145, 145)

function Tabs.Create(parent, names, pages)
    local selectedTab = nil
    local buttons = {}

    local function selectTab(name)
        if not pages[name] then
            return
        end

        for tabName, page in pairs(pages) do
            page.Visible = tabName == name

            local button = buttons[tabName]
            if button then
                button.BackgroundColor3 =
                    tabName == name and SELECTED or BLACK

                button.TextColor3 =
                    tabName == name and WHITE or GRAY
            end
        end

        selectedTab = name
    end

    for _, name in ipairs(names) do
        local button = Instance.new("TextButton")

        button.Name = name
        button.Size = UDim2.new(1, -10, 0, 40)
        button.BackgroundColor3 = BLACK
        button.Text = name
        button.TextColor3 = GRAY
        button.Font = Enum.Font.GothamBold
        button.TextSize = 14
        button.Parent = parent

        Instance.new("UICorner", button).CornerRadius =
            UDim.new(0, 7)

        buttons[name] = button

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
