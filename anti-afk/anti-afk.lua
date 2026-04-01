--[[
    Roblox Anti-AFK Script
    Built by: Non
    
    This is a complete standalone Anti-AFK script that prevents the 20-minute
    idle disconnect by simulating user activity using VirtualUser.
    
    How it works:
    - Connects to the LocalPlayer.Idled event
    - When Roblox detects idle activity, this script simulates a mouse button press
    - This tricks Roblox into thinking the player is still active
    - No external dependencies or loadstring required
]]--

-- Wait for the game to fully load
repeat task.wait() until game:IsLoaded()

-- Get the Players service and LocalPlayer
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Get the VirtualUser service (used to simulate user input)
local VirtualUser = game:GetService("VirtualUser")

-- Notification function (outputs to console)
local function notify(message)
    print("[Anti-AFK] " .. message)
end

-- Main Anti-AFK logic
local function setupAntiAFK()
    -- Check if we have a LocalPlayer
    if not LocalPlayer then
        warn("[Anti-AFK] LocalPlayer not found! Script may not work correctly.")
        return
    end
    
    -- Connect to the Idled event
    -- This event fires when Roblox detects the player has been idle for a certain time
    LocalPlayer.Idled:Connect(function()
        -- Simulate a mouse button 1 click at the center of the screen
        -- This tells Roblox that the user is still active
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
        
        notify("Idle detected - simulated activity to prevent disconnect")
    end)
    
    notify("Anti-AFK script initialized successfully!")
    notify("You will no longer be kicked for inactivity.")
end

-- Execute the Anti-AFK setup
local success, errorMessage = pcall(setupAntiAFK)

if not success then
    warn("[Anti-AFK] Failed to initialize: " .. tostring(errorMessage))
else
    notify("Script is now running. You can minimize or leave the game idle.")
end
