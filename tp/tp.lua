--[[
    Roblox Click Teleport Script
    Built by: Non
    
    This is a complete standalone Teleport script that allows you to instantly move to wherever your mouse is pointing.
    
    How it works:
    - Detects Left Ctrl + Left Mouse Button clicks
    - Raycasts to mouse position to find the 3D world coordinate
    - Safely pivots your character to the selected location
    
    Directions: 
    1. Inject this script into any game using an executor
    2. Press left ctrl + click to where you want to teleport
    3. Re-execute the script to toggle click teleport
]]--

--Makes sure this script is only executed once
if _G.NonClickTeleport == nil then
	_G.NonClickTeleport = true
	
	local player = game:GetService("Players").LocalPlayer
	local UserInputService = game:GetService("UserInputService")
	local mouse = player:GetMouse()
	
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		-- Avoid teleporting if clicking on UI 
		if gameProcessed then return end
		
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			--Only click teleport if the toggle is enabled
			if _G.NonClickTeleport and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				local character = player.Character
				if character and character.PrimaryPart then
					-- PivotTo is safer and prevents getting stuck in the ground.
					character:PivotTo(CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)))
				end
			end
		end
	end)
--Just toggle instead of re-executing the script
else
	_G.NonClickTeleport = not _G.NonClickTeleport
	--Notify
	if _G.NonClickTeleport then
		game.StarterGui:SetCore("SendNotification", {Title="Non's Scripts"; Text="Click teleport enabled"; Duration=5;})
	else
		game.StarterGui:SetCore("SendNotification", {Title="Non's Scripts"; Text="Click teleport disabled"; Duration=5;})
	end
end