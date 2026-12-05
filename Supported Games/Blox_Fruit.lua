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
    ["Prison"] = CFrame.new(5082.72754, 19.6027031, 738.082581), 
    ["Colosseum"] = CFrame.new(-1318.3927, 12.5325251, -2821.40259), 
    ["Magma Village"] = CFrame.new(-5362.24707, 22.0109615, 8482.64062), 
    ["Underwater City"] = CFrame.new(61375.7383, 24.984375, 1620.07214), 
    ["Upper Skylands"] = CFrame.new(-5971.43311, 5469.20459, 2095.33276), 
    ["Fountain City"] = CFrame.new(5168.77441, 76.1401291, 4044.93726), 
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
                local RunService = game:GetService("RunService")
                local Character = game.Players.LocalPlayer.Character
                local Camera = workspace.CurrentCamera
                
                if Character and Character:FindFirstChild("HumanoidRootPart") then
                    local Hrp = Character.HumanoidRootPart
                    local Speed = 200
                    local Distance = (Hrp.Position - TargetCFrame.Position).Magnitude
                    local TimeToTravel = Distance / Speed
                    local OriginalCameraType = Camera.CameraType
                    
                    Camera.CameraType = Enum.CameraType.Scriptable
                    
                    local StartCameraCFrame = CameraOffset.CFrame
                    local CameraOffset = StartCameraCFrame.Position - Hrp.Position
                    local Tween = TweenService:Create(Camera, TweenInfo.new(TimeToTravel, Enum.EasingStyle.Linear) {
                        CFrame = TargetCFrame + CameraOffset
                    })
                Tween:Play()
                
                local Connection
                Connection = RunService.RenderStepped:Connect(function()
                    if Camera and Hrp and Hrp.Parent then
                        Hrp.CFrame = Camera.CFrame * CFrame.new(0, 0, -10)
                    end
                end)
    })
end


end