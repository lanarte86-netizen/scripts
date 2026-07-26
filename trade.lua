-- Облегченный локальный скрипт для трейда
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function updateTradeVisuals(targetName)
    local tradeUI = playerGui:FindFirstChild("BrainrotTrader")
    
    if tradeUI then
        -- Ищем конкретный путь, где обычно находится текст с оффером
        pcall(function()
            for _, v in ipairs(tradeUI:GetDescendants()) do
                if v:IsA("TextLabel") and string.find(v.Text, "'s Offer") then
                    v.Text = "@" .. targetName .. "'s Offer"
                end
            end
        end)
        print("Скрипт выполнен без краша!")
    end
end

updateTradeVisuals("TestUser123")
