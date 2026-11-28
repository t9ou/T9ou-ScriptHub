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
-- Auto Farms
--=========================
do
    local AutoFarmTab = Window:Page({Name = "Auto Farms", Columns = 2})
    
    local NPCFarm = Tab:Section({Name = "Auto NPC Farm", Side = 1})
    
    local NPCFarmToggle = NPCFarm:Toggle({
        Name = "Enable Auto Farm",
        Default = false,
        Flag = "Toggle",
        Risky = true,
        Callback = function(v) 
            print(v and "Auto Farm Enabled" or "Auto Farm Disabled")
        end
    })
end