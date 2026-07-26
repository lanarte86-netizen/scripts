-- Надежный скрипт с ожиданием окна трейда
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Ждем появления контейнера до 5 секунд
local tradeUI = playerGui:WaitForChild("BrainrotTrader", 5)

if tradeUI then
    print("Контейнер BrainrotTrader найден!")
    for _, v in ipairs(tradeUI:GetDescendants()) do
        if v:IsA("TextLabel") and v.Text and string.find(v.Text, "'s Offer") then
            v.Text = "@TestUser123's Offer"
            print("Текст успешно изменен на новый ник!")
        end
    end
else
    print("Ошибка: Окно трейда не найдено! Открой трейд перед запуском скрипта.")
end
