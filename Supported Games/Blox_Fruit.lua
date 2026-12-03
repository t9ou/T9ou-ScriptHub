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
    ["Marine Starter Island"] = CFrame.new(), 
    ["Jungle"] = CFrame.new(), 
    ["Pirate Village"] = CFrame.new(), 
    ["Desert"] = CFrame.new(), 
    ["Frozen Village"] = CFrame.new(), 
    ["Middle Town"] = CFrame.new(), 
    ["Marine Fortress"] = CFrame.new(), 
    ["Skylands"] = CFrame.new(), 
    ["Prison"] = CFrame.new(), 
    ["Colosseum"] = CFrame.new(), 
    ["Magma Village"] = CFrame.new(), 
    ["Underwater City"] = CFrame.new(), 
    ["Upper Skylands"] = CFrame.new(), 
    ["Fountain City"] = CFrame.new(), 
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
                local UserInputService = game:GetService("UserInputService")
                local Character = game.Players.LocalPlayer.Character -- Javítva: LocalPlayer
                local Camera = workspace.CurrentCamera
        
                if Character and Character:FindFirstChild("HumanoidRootPart") then
                    local Hrp = Character.HumanoidRootPart
            
                    local OriginalCameraType = Camera.CameraType 
            
                    Camera.CameraType = Enum.CameraType.Scriptable
            
                    local Tween = TweenService:Create(Hrp, TweenInfo.new(25, Enum.EasingStyle.Linear), {CFrame = TargetCFrame})
                    Tween:Play()
            
                    local rotationX, rotationY = 0, 0
                    local cameraDistance = 15
            
                    local InputChangedConnection
                    InputChangedConnection = UserInputService.InputChanged:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                            if input.UserInputType == Enum.UserInputType.MouseMovement then
                                rotationX = rotationX - input.Delta.X * 0.5
                                rotationY = math.clamp(rotationY - input.Delta.Y * 0.5, -80, 80)
                            end
                        end
                    end)
            
                    local RenderConnection
                    RenderConnection = RunService.RenderStepped:Connect(function()
                        if Camera and Hrp and Hrp.Parent then
                            local focus = Hrp.Position
                            local rotX = math.rad(rotationX)
                            local rotY = math.rad(rotationY)
                    
                            local offset = Vector3.new(
                                math.sin(rotX) * math.cos(rotY),
                                math.sin(rotY),
                                math.cos(rotX) * math.cos(rotY)
                            ) * cameraDistance
                    
                            Camera.CFrame = CFrame.new(focus + offset, focus)
                        end
                    end)
            
                    Tween.Completed:Connect(function()
                        if RenderConnection then RenderConnection:Disconnect() end
                        if InputChangedConnection then InputChangedConnection:Disconnect() end
                        Camera.CameraType = OriginalCameraType
                    end)
                end
            end
            
            Library:Notification("Teleporting to: " .. tostring(SelectedIsland), 5, Color3.fromRGB(0, 255, 0))
        end
    })
end


end