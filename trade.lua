-- Локальный скрипт для тестирования и изменения интерфейса трейда
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function testTradeInterface(targetPlayerName)
    local tradeUI = playerGui:FindFirstChild("TradeGui") or playerGui:FindFirstChild("Trade")
    
    if tradeUI then
        for _, descendant in ipairs(tradeUI:GetDescendants()) do
            if descendant:IsA("TextLabel") then
                if string.find(descendant.Text, "'s Offer") or string.find(descendant.Text, "@") then
                    descendant.Text = "@" .. targetPlayerName .. "'s Offer"
                end
            end
        end
        print("Тестовый интерфейс трейда обновлен!")
    else
        print("Окно трейда не найдено. Открой трейд перед запуском.")
    end
end

testTradeInterface("TestUser123")
