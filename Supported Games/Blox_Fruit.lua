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
        "Starter Island", 
        "Jungle Island", 
        "Desert Island", 
        "Snow Island", 
        "Sailor Island", 
        "Shibuya Station", 
        "Hollow Island", 
        "Boss Island", 
        "Dungeon Island", 
        "Shinjuku Island", 
        "Slime Island", 
        "Academy Island", 
        "Judgement Island", 
        "Soul Dominion", 
        "Ninja Island", 
        "Lawless Island", 
        "Tower Island", 
        "Easter Island", 
        "World Island"
    }
    
    local TeleportTab = Window:Page({Name = "Teleport", Columns = 2})
    local IslandTP = TeleportTab:Section({Name = "Island TP", Side = 1})
    
    local SelectIsland = IslandTP:Dropdown({
        Name = "Select Island:",
        Flag = "SelectIsland",
        Items = Islands,
        Multi = false,
        Default = nil,
        Callback = function(v) 
            print("Island Selected:".. tostring(v))
        end
    })
    
local NPCTP = TeleportTab:Section({Name = "NPC TP", Side = 2})
end
end