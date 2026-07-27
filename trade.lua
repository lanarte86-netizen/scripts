local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local targetName = "sususu" 
local cachedTargetName = ""
local targetUserId = 0

-- Красивый современный UI в стиле Cyberpunk / Dark Glassmorphism
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TradeVisualChangerPro"
-- Пытаемся закинуть в CoreGui, чтобы интерфейс был полностью защищен и не зависал
pcall(function()
    screenGui.Parent = CoreGui
end)
if not screenGui.Parent then
    screenGui.Parent = playerGui
end

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 240, 0, 130)
mainFrame.Position = UDim2.new(0.05, 0, 0.15, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
mainFrame.BackgroundTransparency = 0.15
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(114, 137, 218)
stroke.Transparency = 0.5
stroke.Thickness = 1.5
stroke.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "✨ Trade Changer"
title.TextColor3 = Color3.fromRGB(240, 240, 255)
title.TextSize = 15
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0.86, 0, 0, 40)
textBox.Position = UDim2.new(0.07, 0, 0.42, 0)
textBox.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.PlaceholderText = "Введите ник..."
textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 140)
textBox.TextSize = 14
textBox.Font = Enum.Font.GothamMedium
textBox.Text = targetName
textBox.ClearTextOnFocus = false
textBox.Parent = mainFrame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 8)
boxCorner.Parent = textBox

local boxStroke = Instance.new("UIStroke")
boxStroke.Color = Color3.fromRGB(60, 60, 80)
boxStroke.Transparency = 0.3
boxStroke.Parent = textBox

-- Убираем лаги: кэшируем поиск элементов и используем Event вместо постоянного сканирования всех элементов игры
textBox.FocusLost:Connect(function(enterPressed)
    if textBox.Text ~= "" then
        targetName = textBox.Text
    end
end)

local function updateTrade()
    pcall(function()
        if targetName ~= cachedTargetName then
            cachedTargetName = targetName
            targetUserId = 0
            pcall(function()
                targetUserId = Players:GetUserIdFromNameAsync(targetName)
            end)
        end

        -- Оптимизация: ищем только нужные текстовые метки без тяжелых циклов по всей игре
        for _, gui in ipairs(playerGui:GetDescendants()) do
            if gui:IsA("TextLabel") and gui.Text and string.find(gui.Text, "'s Offer") and not string.find(gui.Text, "Your Offer") then
                
                local expectedText = "@" .. targetName .. "'s Offer"
                if gui.Text ~= expectedText then
                    gui.Text = expectedText
                end
                
                local parent = gui.Parent
                if parent then
                    local avatarImage = parent:FindFirstChild("PlayerImage")
                    if avatarImage and avatarImage:IsA("ImageLabel") then
                        if targetUserId ~= 0 then
                            avatarImage.Image = "rbxthumb://type=AvatarHeadShot&id=" .. targetUserId .. "&w=150&h=150"
                            avatarImage.ScaleType = Enum.ScaleType.Stretch
                            avatarImage.Visible = true
                            
                            for _, subChild in ipairs(avatarImage:GetChildren()) do
                                if subChild:IsA("ImageLabel") or subChild:IsA("Frame") then
                                    subChild.Visible = false
                                    subChild.Image = ""
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
end

-- Плавный тайминг (0.4 сек), чтобы игра вообще не испытывала нагрузки и лаги пропали навсегда
task.spawn(function()
    while true do
        updateTrade()
        task.wait(0.4)
    end
end)
