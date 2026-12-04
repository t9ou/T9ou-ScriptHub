if game.PlaceId == 2753915549 then
--=========================
-- Sea 1
--=========================

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/i77lhm/Libraries/refs/heads/main/Utopia/Library.lua"))()

local Window = Library:Window({
    Name = "T 9 O U | Blox Fruit",
    GradientTitle = {
        Enabled = true,
        Start = Color3.fromRGB(255, 255, 255),
        Middle = Color3.fromRGB(0, 251, 255),
        End = Color3.fromRGB(50, 135, 168),
        Speed = 1
    }
})

--=========================
-- Teleport Tab
--=========================
do
local TeleportTab = Window:Page({Name = "Teleport", Columns = 2})
local IslandTP = TeleportTab:Section({Name = "Island TP", Side = 1})

local IslandPosition = {
    ["Pirate Starter Island"] = CFrame.new(872.755066, 14.8543863, 1470.63745), 
    ["Marine Starter Island"] = CFrame.new(-2699.50269, 31.7802448, 2028.63416), 
    ["Jungle"] = CFrame.new(-1550.56921, 30.4778919, 404.794342), 
    ["Pirate Village"] = CFrame.new(-1190.71912, 17.3459663, 3875.00073), 
    ["Desert"] = CFrame.new(935.701172, 5.94839525, 4288.4917), 
    ["Frozen Village"] = CFrame.new(1146.93872, 78.0805359, -1358.25317), 
    ["Middle Town"] = CFrame.new(-420.504913, 9.09380913, 1508.68982), 
    ["Marine Fortress"] = CFrame.new(-4745.33838, 14.2623482, 4220.79688), 
    ["Skylands"] = CFrame.new(-5124.97998, 279.323273, -855.11499), 
    ["Prison"] = CFrame.new(5082.72754, 19.6027031, 738.082581, -0.208182603, 4.23655315e-08, -0.978089988, 6.5030072e-08, 1, 2.94731581e-08, 0.978089988, -5.74694603e-08, -0.208182603), 
    ["Colosseum"] = CFrame.new(-1318.3927, 12.5325251, -2821.40259, 0.869734347, -6.66356001e-08, 0.49352017, 7.83823069e-08, 1, -3.1127152e-09, -0.49352017, 4.13904857e-08, 0.869734347), 
    ["Magma Village"] = CFrame.new(), 
    ["Underwater City"] = CFrame.new(), 
    ["Upper Skylands"] = CFrame.new(), 
    ["Fountain City"] = CFrame.new(5168.77441, 76.1401291, 4044.93726, -0.89212501, 6.03106116e-08, -0.451788634, 5.79684603e-08, 1, 1.9025487e-08, 0.451788634, -9.21637877e-09, -0.89212501), 
}

local SelectedIsland = nil

    local SelectIslandSection = IslandTP:Dropdown({
        Name = "Select Island:",
        Flag = "SelectIsland",
        Items = {"Pirate Starter Island", "Marine Starter Island", "Jungle", "Pirate Village", "Desert", "Frozen Village", "Middle Town", "Marine Fortress", "Skylands", "Prison", "Colosseum", "Magma Village", "Underwater City", "Upper Skylands", "Fountain City"},
        Multi = false,
        Default = nil,
        Callback = function(v) 
            SelectedIsland = v
            print("Selected Island:", tostring(v))
        end
    })

    local IslandTPButton = IslandTP:Button({
        Name = "Teleport To Island",
        Risky = true,
        Callback = function()
            if not SelectedIsland then
                return
            end
            
            local TargetCFrame = IslandPosition[SelectedIsland]
            if TargetCFrame then 
                local TweenService = game:GetService("TweenService")
                local Character = game.Players.LocalPlayer.Character
                
                if Character and Character:FindFirstChild("HumanoidRootPart") then
                    
                    TweenService:Create(Character.HumanoidRootPart, TweenInfo.new(18, Enum.EasingStyle.Linear), {CFrame = TargetCFrame}):Play()
                end
            end
            Library:Notification("Teleporting to: " .. tostring(SelectedIsland), 5, Color3.fromRGB(0, 255, 0))
        end
    })
end


end