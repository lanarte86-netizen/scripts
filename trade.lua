local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local targetName = "sususu" 
local cachedTargetName = ""
local targetUserId = 0

-- Стильный и крупный современный интерфейс с именем Mikayıl Qasımov
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TradeVisualChangerPro"
pcall(function()
    screenGui.Parent = CoreGui
end)
if not screenGui.Parent then
    screenGui.Parent = playerGui
end

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 185)
mainFrame.Position = UDim2.new(0.05, 0, 0.15, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(114, 137, 218)
stroke.Transparency = 0.4
stroke.Thickness = 2
stroke.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "✨ Trade Changer Pro"
title.TextColor3 = Color3.fromRGB(240, 240, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Добавлено имя пользователя Mikayıl Qasımov в шапку интерфейса
local userSubTitle = Instance.new("TextLabel")
userSubTitle.Size = UDim2.new(1, 0, 0, 20)
userSubTitle.Position = UDim2.new(0, 0, 0, 38)
userSubTitle.BackgroundTransparency = 1
userSubTitle.Text = "User: Mikayıl Qasımov"
userSubTitle.TextColor3 = Color3.fromRGB(140, 150, 180)
userSubTitle.TextSize = 12
userSubTitle.Font = Enum.Font.GothamMedium
userSubTitle.Parent = mainFrame

local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0.88, 0, 0, 45)
textBox.Position = UDim2.new(0.06, 0, 0.52, 0)
textBox.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.PlaceholderText = "Введите новый ник..."
textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 140)
textBox.TextSize = 15
textBox.Font = Enum.Font.GothamMedium
textBox.Text = targetName
textBox.ClearTextOnFocus = false
textBox.Parent = mainFrame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 10)
boxCorner.Parent = textBox

local boxStroke = Instance.new("UIStroke")
boxStroke.Color = Color3.fromRGB(80, 90, 120)
boxStroke.Transparency = 0.3
boxStroke.Parent = textBox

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

task.spawn(function()
    while true do
        updateTrade()
        task.wait(0.4)
    end
end)
