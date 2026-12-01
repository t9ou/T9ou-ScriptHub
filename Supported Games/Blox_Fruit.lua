if game.PlaceId == 77747658251236 then
--=========================
-- Sea 1
--=========================
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/i77lhm/Libraries/refs/heads/main/Utopia/Library.lua"))()

local Window = Library:Window({
    Name = "T 9 O U | Sailor Piece",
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
    local Islands ={
        ["Starter Island"] = CFrame.new()
        ["Jungle Island"] = CFrame.new()
        ["Desert Island"] = CFrame.new()
        ["Snow Island"] = CFrame.new()
        ["Sailor Island"] = CFrame.new()
        ["Shibuya Station"] = CFrame.new()
        ["Hollow Island"] = CFrame.new()
        ["Boss Island"] = CFrame.new()
        ["Dungeon Island"] = CFrame.new()
        ["Shinjuku Island"] = CFrame.new()
        ["Slime Island"] = CFrame.new()
        ["Academy Island"] = CFrame.new()
        ["Judgement Island"] = CFrame.new()
        ["Soul Dominion"] = CFrame.new()
        ["Ninja Island"] = CFrame.new()
        ["Lawless Island"] = CFrame.new()
        ["Tower Island"] = CFrame.new()
        ["Easter Island"] = CFrame.new()
        ["World Island"] = CFrame.new()
    }
    local Player = game.Players.LocalPlayer.Character.HumanoidRootPart
    
    local TeleportTab = Window:Page({Name = "Teleport", Columns = 2})
    local IslandTP = TeleportTab:Section({Name = "Island TP", Side = 1})
    
    local SelectIsland = IslandTP:Dropdown({
        Name = "Select Island:",
        Flag = "SelectIsland",
        Items = {"Starter Island", "Jungle Island", "Desert Island", "Snow Island", "Sailor Island", "Shibuya Station", "Hollow Island", "Boss Island", "Dungeon Island", "Shinjuku Island", "Slime Island", "Academy Island", "Judgement Island", "Soul Dominion", "Ninja Island", "Lawless Island", "Tower Island", "Easter Island", "World Island"},
        Multi = false,
        Default = nil,
        Callback = function(v) 
            print("Island Selected:".. tostring(v))
        end
    })
    
local NPCTP = TeleportTab:Section({Name = "NPC TP", Side = 2})
end
end