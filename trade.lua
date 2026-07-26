local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local tradeUI = playerGui:FindFirstChild("BrainrotTrader")

if tradeUI then
    for _, v in ipairs(tradeUI:GetDescendants()) do
        if v:IsA("TextLabel") and v.Text and string.find(v.Text, "'s Offer") then
            v.Text = "@TestUser123's Offer"
        end
    end
    print("Ник успешно заменен!")
else
    print("Окно трейда не найдено.")
end
