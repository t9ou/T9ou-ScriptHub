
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
    local SelectedMob = {
        "Bandit",
        "Monkey",
        "Gorilla",
        "Pirate",
        "Brute",
        "Tavern Pirate",
        "Desert Skeleton",
        "Desert Bandit",
        "Snowman",
        "Chief Petty Officer",
        "Sky Bandit",
        "Dark Master",
        "Prisoner",
        "Dangerous Prisoner",
        "Ruthless Prisoner",
        "Toga Warrior",
        "Gladiator",
        "Military Soldier",
        "Military Spy",
        "Fishman Warrior",
        "Fishman Commando",
        "God's Guard",
        "Shanda",
        "Royal Squad",
        "Royal Soldier",
        "Galley Pirate",
        "Galley Captain"
    }

    local Player = game.Players.LocalPlayer
    local Backpack = Player:WaitForChild("Backpack")
    local Character = Player.Character or Player.CharacterAdded:Wait()

    local Weapons = {}
    local SelectWeapon

    --=========================
    -- Update Weapons
    --=========================
    local function UpdateWeapons()
        table.clear(Weapons)

        for _, v in pairs(Backpack:GetChildren()) do
            if v:IsA("Tool") and v.Name ~= "Tool" then
                if not table.find(Weapons, v.Name) then
                    table.insert(Weapons, v.Name)
                end
            end
        end

        for _, v in pairs(Character:GetChildren()) do
            if v:IsA("Tool") and v.Name ~= "Tool" then
                if not table.find(Weapons, v.Name) then
                    table.insert(Weapons, v.Name)
                end
            end
        end

        if SelectWeapon then
            SelectWeapon:Refresh(Weapons)
        end
    end

    local AutoFarmTab = Window:Page({
        Name = "Auto Farms",
        Columns = 2
    })

    local MobFarm = AutoFarmTab:Section({
        Name = "Auto Mob Farm",
        Side = 1
    })

    local IsAutoFarmEnabled = false
    local SelectedMobName = nil

    local MobFarmToggle = MobFarm:Toggle({
        Name = "Enable Auto Farm",
        Default = false,
        Flag = "EnableAutoFarm",
        Risky = true,
        Callback = function(v)
            IsAutoFarmEnabled = v
        end
    })

    local SelectMob = MobFarm:Dropdown({
        Name = "Select A Mob:",
        Flag = "SelectAMob",
        Items = SelectedMob,
        Multi = false,
        Default = nil,
        Callback = function(v)
            SelectedMobName = v
        end
    })

    SelectWeapon = MobFarm:Dropdown({
        Name = "Select A Weapon:",
        Flag = "SelectWeapon",
        Items = Weapons,
        Multi = false,
        Default = nil,
        Callback = function(v)
            -- Selected weapon
        end
    })

    UpdateWeapons()

    Backpack.ChildAdded:Connect(UpdateWeapons)
    Backpack.ChildRemoved:Connect(UpdateWeapons)

    Character.ChildAdded:Connect(UpdateWeapons)
    Character.ChildRemoved:Connect(UpdateWeapons)

    Player.CharacterAdded:Connect(function(NewCharacter)
        Character = NewCharacter

        NewCharacter.ChildAdded:Connect(UpdateWeapons)
        NewCharacter.ChildRemoved:Connect(UpdateWeapons)

        UpdateWeapons()
    end)
end
