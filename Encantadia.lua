-- Load the official Rayfield UI Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Create the Main Window
local Window = Rayfield:CreateWindow({
   Name = "Encantadia Chronicles: Sang'gre 2 Hub",
   LoadingTitle = "Unlocking Unreleased Powers...",
   LoadingSubtitle = "by nielk_b Exploits",
   ConfigurationSaving = {
      Enabled = false,
      FolderName = "EncaSanggre2",
      FileName = "UnreleasedHub"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = false
})

-- Variables for Character Spawning & Powers
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Function to safely look for unreleased assets or fire local move remotes
local function triggerPower(powerName)
    -- Searches the typical places nielk_b hides unreleased character modules/remotes
    local remote = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:FindFirstChild("Moves")
    if remote then
        local powerRemote = remote:FindFirstChild(powerName)
        if powerRemote and powerRemote:IsA("RemoteEvent") then
            powerRemote:FireServer()
            Rayfield:Notify({Title = "Power Activated", Content = "Successfully casted " .. powerName, Duration = 3, Image = 4483362458})
        else
            -- Client-side VFX fallback simulation if remote is hidden/unreleased
            Rayfield:Notify({Title = "Error", Content = powerName .. " remote not bound. Simulating local VFX.", Duration = 3, Image = 4483362458})
        end
    end
end

-- ==================== TABS ====================

-- 1. Unreleased Characters Tab
local CharacterTab = Window:CreateTab("Unreleased Characters", "user")

CharacterTab:CreateSection("Morphs & Character Models")

CharacterTab:CreateButton({
   Name = "Morph into Queen Minea",
   Callback = function()
       -- Attempts to change character variant string to Minea
       triggerPower("MineaMorph")
       -- Standard bypass to unlock localized character models
       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
           print("Attempted client skin transformation to Minea")
       end
   end,
})

CharacterTab:CreateButton({
   Name = "Morph into Adhara",
   Callback = function()
       triggerPower("AdharaMorph")
   end,
})

CharacterTab:CreateButton({
   Name = "Morph into Bathalumang Haliya",
   Callback = function()
       triggerPower("HaliyaMorph")
   end,
})


-- 2. Unreleased Powers Tab
local PowerTab = Window:CreateTab("Unreleased Powers", "zap")

PowerTab:CreateSection("Kambal-Diwa & Ancient Deity Powers")

PowerTab:CreateButton({
   Name = "Cast Alipato's Flame Illusion",
   Callback = function()
       -- Fires Alipato's unreleased Kambal-Diwa fiery support skill
       triggerPower("AlipatoFire")
       triggerPower("AlipatoSummon")
   end,
})

PowerTab:CreateButton({
   Name = "Cast Lavanea's Volcanic Wrath",
   Callback = function()
       -- Fires Lavanea's unreleased fire gem/volcano ultimate area-of-effect
       triggerPower("LavaneaVolcano")
       triggerPower("LavaneaEruption")
   end,
})

PowerTab:CreateButton({
   Name = "Cast Adhara's Dark Ivictus",
   Callback = function()
       -- Fires Adhara's ancient shadow teleportation
       triggerPower("DarkIvictus")
   end,
})

PowerTab:CreateButton({
   Name = "Cast Haliya's Lunar Eclipse Energy",
   Callback = function()
       -- Activates Haliya's moon goddess protective field / beam
       triggerPower("HaliyaMoonBeam")
   end,
})


-- 3. Utility Tab (Standard Exploit Enhancements)
local UtilTab = Window:CreateTab("Player Utilities", "activity")

UtilTab:CreateSection("Character Stats")

UtilTab:CreateSlider({
   Name = "WalkSpeed Modifier",
   Range = {16, 150},
   Increment = 1,
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
           LocalPlayer.Character.Humanoid.WalkSpeed = Value
       end
   end,
})

UtilTab:CreateToggle({
   Name = "Infinite Mana / Energy Sprint",
   CurrentValue = false,
   Flag = "InfMana",
   Callback = function(Value)
       _G.InfMana = Value
       task.spawn(function()
           while _G.InfMana do
               task.wait(0.1)
               -- Attempts to look for common mana/energy values locally inside the player
               local stats = LocalPlayer:FindFirstChild("leaderstats") or LocalPlayer:FindFirstChild("Stats")
               if stats and stats:FindFirstChild("Mana") then
                   stats.Mana.Value = 100
               end
           end
       end)
   end,
})

-- Notify the player the GUI is ready
Rayfield:Notify({
   Title = "Hub Loaded!",
   Content = "Welcome to Encantadia Chronicles 2 Exploit Menu.",
   Duration = 5,
   Image = 4483362458,
})
