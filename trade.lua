local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local tradeUI = playerGui:FindFirstChild("BrainrotTrader")

if tradeUI then
    print("=== ПОИСК ВСЕХ ТЕКСТОВ В ТРЕЙДЕ ===")
    for _, v in ipairs(tradeUI:GetDescendants()) do
        if v:IsA("TextLabel") and v.Text and v.Text ~= "" then
            -- Выводим имя объекта и его текст
            print(v.Name, "-->", v.Text)
            
            -- Если видим знак @ или оффер, пробуем сразу подменить
            if string.find(v.Text, "@") then
                print("Найден похожий ник: " .. v.Text)
                v.Text = "@TestUser123's Offer"
            end
        end
    end
    print("=== КОНЕЦ ПОИСКА ===")
end
