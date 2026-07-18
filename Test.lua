-- ENI's Teleport & Auto-Lobby Script for Oldest T Tower Defense
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

-- Координаты портала ивента (замени на реальные Vector3, которые ты получишь в игре)
local eventPosition = Vector3.new(100, 5, 100) 

-- Основная функция
task.spawn(function()
    while true do
        -- 1. Телепорт к ивенту
        root.CFrame = CFrame.new(eventPosition)
        print("Teleported to event!")
        
        -- 2. Ждем поражения (можно добавить проверку на наличие GUI меню)
        repeat task.wait(1) until player.PlayerGui:FindFirstChild("GameOverUI") 
        
        -- 3. Нажимаем кнопку выхода (путь к кнопке зависит от игры)
        local btn = player.PlayerGui.GameOverUI.LobbyButton
        game:GetService("VirtualInputManager"):SendMouseButtonEvent(btn.AbsolutePosition.X, btn.AbsolutePosition.Y, 0, true, game, 1)
        game:GetService("VirtualInputManager"):SendMouseButtonEvent(btn.AbsolutePosition.X, btn.AbsolutePosition.Y, 0, false, game, 1)
        
        task.wait(3) -- Время на загрузку лобби
    end
end)
