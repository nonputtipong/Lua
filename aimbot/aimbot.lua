--[[
    Roblox Aimbot & ESP Script
    Built by: Non
    
    This is a complete standalone Aimbot & ESP script that highlights enemies and aims at them automatically.
    
    How it works:
    - Draws ESP highlights around valid players
    - Connects to RenderStepped to smoothly lock camera to closest enemy head
    - Uses UserInputService to toggle aimbot upon holding a key
]]--

-- Services
local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")

-- Local Player
local localPlayer = players.LocalPlayer
local camera = workspace.CurrentCamera

-- Settings
local espColor = Color3.new(1, 0, 0) -- Red color for highlight
local espFillTransparency = 0.5 -- Transparency for highlight fill
local espOutlineTransparency = 0 -- Transparency for highlight outline
local aimbotKey = Enum.KeyCode.E -- Key to hold for aimbot
local aimbotSmoothing = 1 -- How smooth the aimbot follows the target (1 = instant, 0.2 = smooth)
local teamCheck = true -- Ignore players on the same team
local aliveCheck = true -- Ignore dead players (Health <= 0)
local maxDistance = 300 -- Maximum screen-space distance (pixels) to lock onto a target

-- Variables
local aimbotEnabled = false -- Toggle state
local targetPlayer = nil -- The player currently being locked onto

-- Efficient ESP Setup
local function addESPToCharacter(character)
    -- Don't block the main thread, spawn a new one for yielding operations
    task.spawn(function()
        local rootPart = character:WaitForChild("HumanoidRootPart", 5)
        if not rootPart then return end

        local highlight = character:FindFirstChild("ESP")
        if not highlight then
            highlight = Instance.new("Highlight")
            highlight.Name = "ESP"
            highlight.Parent = character
            highlight.Adornee = character
        end

        highlight.FillColor = espColor
        highlight.FillTransparency = espFillTransparency
        highlight.OutlineTransparency = espOutlineTransparency
    end)
end

local function onPlayerAdded(player)
    if player == localPlayer then return end

    player.CharacterAdded:Connect(function(character)
        addESPToCharacter(character)
    end)

    if player.Character then
        addESPToCharacter(player.Character)
    end
end

-- Function to check if a player is a valid aimbot target
local function isValidTarget(player)
    if player == localPlayer then return false end
    if not player.Character then return false end
    if not player.Character:FindFirstChild("Head") then return false end
    
    -- Check if target is on the same team
    if teamCheck and localPlayer.Team and player.Team == localPlayer.Team then
        return false
    end
    
    -- Check if target is alive
    if aliveCheck then
        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then
            return false
        end
    end
    
    return true
end

-- Function to get the closest valid player within the FOV
local function getClosestPlayer()
    local closestPlayer = nil
    local closestDistance = maxDistance

    for _, player in pairs(players:GetPlayers()) do
        if isValidTarget(player) then
            local headPosition = player.Character.Head.Position
            local screenPoint, onScreen = camera:WorldToScreenPoint(headPosition)

            -- If player is on screen, check distance to mouse
            if onScreen then
                local distance = (Vector2.new(screenPoint.X, screenPoint.Y) - userInputService:GetMouseLocation()).Magnitude
                if distance < closestDistance then
                    closestDistance = distance
                    closestPlayer = player
                end
            end
        end
    end

    return closestPlayer
end

-- Aimbot logic
local function aimAtPlayer()
    if aimbotEnabled and targetPlayer then
        -- Validate that the target is still alive and a valid enemy
        if not isValidTarget(targetPlayer) then
            targetPlayer = nil
            return
        end

        local headPosition = targetPlayer.Character.Head.Position
        local cameraPosition = camera.CFrame.Position
        local targetCFrame = CFrame.lookAt(cameraPosition, headPosition)

        -- Smoothly interpolate the camera using Lerp
        camera.CFrame = camera.CFrame:Lerp(targetCFrame, aimbotSmoothing)
    end
end

-- Detect when the aimbot key is pressed or released (hold-to-activate)
userInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == aimbotKey then
        aimbotEnabled = true
        print("Aimbot Enabled")
    end
end)

userInputService.InputEnded:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == aimbotKey then
        aimbotEnabled = false
        targetPlayer = nil -- Reset the target when aimbot is disabled
        print("Aimbot Disabled")
    end
end)

-- Main Loop Thread
runService.RenderStepped:Connect(function()
    -- Aimbot Logic (ESP logic was moved to event listeners for performance)
    if aimbotEnabled then
        if not targetPlayer or not isValidTarget(targetPlayer) then
            -- Find a new target if the current one is invalid (e.g., dead or out of range)
            targetPlayer = getClosestPlayer()
        end
        aimAtPlayer()
    end
end)

-- Apply ESP to existing players when script loads
for _, player in pairs(players:GetPlayers()) do
    onPlayerAdded(player)
end

-- Apply ESP to any new players who join the game
players.PlayerAdded:Connect(onPlayerAdded)