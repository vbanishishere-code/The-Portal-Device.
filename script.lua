if game.PlaceId == 4924922222 then
local Rayfield = loadstring(game:Http:Get('https://[Log in to view URL]') )( )
local Window = Rayfield:CreateWindow({
   Name = "BrookHaven Portal Device",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "M0NEYKEEDZZ Hub",
   LoadingSubtitle = "by ICharted",
   ShowText = "Rayfield", -- for mobile users to unhide Rayfield, change if you'd like
   Theme = "Default", -- Check https://[Log in to view URL]

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from emitting warnings when the script has a version mismatch with the interface.

   -- ScriptID = "sid_xxxxxxxxxxxx", -- Your Script ID from developer.sirius.menu — enables analytics, managed keys, and script hosting

   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "M0NEY Hub"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include Discord.gg/. E.g. Discord.gg/ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the Discord every time they load it up
   },

   KeySystem = false, -- Set this to true to use our key system
   KeySettings = {
      Title = "BrookHaven Portal Device",
      Subtitle = "FREE SKIDS!!",
      Note = "Get your money up, not your funny up.", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique, as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Hello"} -- List of keys that the system will accept, can be RAW file links (pastebin, github, etc.) or simple strings ("hello", "key22")
   }
})

local MainTab = Window:CreateTab("PortalGun", nil) -- Title, Image
local MainSection = MainTab:CreateSection("BrookhavenTeleportation")
Rayfield:Notify({
   Title = "Hahaha! God DAMN dude, badass!",
   Content = "das money..",
   Duration = 5.1,
   Image = nil,
})

local Button = MainTab:CreateButton({
   Name = "Get Portal Device",
   Callback = function()
local Players = game:GetService("Players")

local function givePortalDevice(player)
	local tool = Instance.new("Tool")
	tool.Name = "Portal Device"
	tool.RequiresHandle = false
	tool.CanBeDropped = false

	tool.Parent = player:WaitForChild("Backpack")
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		-- Prevent duplicates
		if not player.Backpack:FindFirstChild("Portal Device") then
			givePortalDevice(player)
		end
	end)
end)               
   -- The function that takes place when the button is pressed
   end,
})

local Dropdown = MainTab:CreateDropdown({
   Name = "Teleport To Area",
   Options = {"Abandoned Home", "Hospital Ruins", "School", "Bank",  "Beach",  "Police Station"}
   CurrentOption = {"nil"},
   MultipleOptions = true,
   Flag = "Dropdown1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Options)
  local locations = {
	["Abandoned House"] = CFrame.new(100, 10, 200),
	["Ruined Hospital"] = CFrame.new(-150, 15, 300),
	["School"] = CFrame.new(50, 10, -100),
	["Police Station"] = CFrame.new(-50, 10, -200),
	["Bank"] = CFrame.new(300, 10, 50),
	["Beach"] = CFrame.new(500, 10, 500)
}

local function teleportPlayer(player, locationName)
	local character = player.Character
	if not character then return end

	local root = character:FindFirstChild("HumanoidRootPart")
	local destination = locations[locationName]

	if root and destination then
		root.CFrame = destination
	end
end


teleportPlayer(player, "Abandoned House")
   end,
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Window = Rayfield:CreateWindow({
    Name = "Teleport Menu",
    LoadingTitle = "Teleport System",
    LoadingSubtitle = "Player Teleports",
    ConfigurationSaving = {
        Enabled = false}}

        
local MainTab = Window:CreateTab("Teleports", 4483362458)

local selectedPlayer

local function getPlayerNames()
    local names = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(names, player.Name)
        end
    end

    return names
end

local PlayerDropdown = MainTab:CreateDropdown({
    Name = "Select Player",
    Options = getPlayerNames(),
    CurrentOption = {},
    MultipleOptions = false,
    Flag = "PlayerDropdown",
    Callback = function(option)
        selectedPlayer = option[1]
    end,
})

MainTab:CreateButton({
    Name = "Teleport To Player",
    Callback = function()
        if not selectedPlayer then
            Rayfield:Notify({
                Title = "Teleport",
                Content = "Select a player first.",
                Duration = 3
            })
            return
        end

        local target = Players:FindFirstChild(selectedPlayer)
        local character = LocalPlayer.Character
        local targetCharacter = target and target.Character

        if character and targetCharacter then
            local root = character:FindFirstChild("HumanoidRootPart")
            local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")

            if root and targetRoot then
                root.CFrame = targetRoot.CFrame + Vector3.new(0, 3, 0)
            end
        end
    end,
})

MainTab:CreateButton({
    Name = "Refresh Player List",
    Callback = function()
        PlayerDropdown:Set(getPlayerNames())
    end,
})
