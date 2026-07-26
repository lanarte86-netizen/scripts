-- Локальный скрипт для изменения интерфейса трейда в BrainrotTrader
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function updateTradeVisuals(targetName)
    local tradeUI = playerGui:FindFirstChild("BrainrotTrader")
    
    if tradeUI then
        for _, descendant in ipairs(tradeUI:GetDescendants()) do
            if descendant:IsA("TextLabel") then
                if string.find(descendant.Text, "'s Offer") or string.find(descendant.Text, "@") then
                    descendant.Text = "@" .. targetName .. "'s Offer"
                end
            end
        end
        print("Визуал трейда успешно изменен!")
    else
        print("Контейнер BrainrotTrader не найден. Убедись, что трейд открыт.")
    end
end

updateTradeVisuals("TestUser123")
