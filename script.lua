--// ADMIN DEBUG SYSTEM (LOCAL TESTING)
-- Press keys to toggle abilities

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local UIS = game:GetService("UserInputService")
local runService = game:GetService("RunService")

local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

--------------------------------------------------
-- SETTINGS
--------------------------------------------------

local ADMIN_USERID = player.UserId -- change if needed

--------------------------------------------------
-- STATES
--------------------------------------------------

local flying = false
local noclip = false

--------------------------------------------------
-- FLY SYSTEM (PRESS F)
--------------------------------------------------

local bodyVelocity

local function toggleFly()
	flying = not flying
	
	if flying then
		bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.MaxForce = Vector3.new(1,1,1) * 100000
		bodyVelocity.Velocity = Vector3.zero
		bodyVelocity.Parent = root
		
		runService.RenderStepped:Connect(function()
			if flying and bodyVelocity then
				local move = humanoid.MoveDirection
				bodyVelocity.Velocity = move * 60
			end
		end)
	else
		if bodyVelocity then
			bodyVelocity:Destroy()
			bodyVelocity = nil
		end
	end
end

--------------------------------------------------
-- NOCLIP (PRESS N)
--------------------------------------------------

runService.Stepped:Connect(function()
	if noclip and char then
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

local function toggleNoclip()
	noclip = not noclip
end

--------------------------------------------------
-- SIMPLE AIM ASSIST (PRESS Q)
--------------------------------------------------

local aimAssist = false

local function getClosestPlayer()
	local closest = nil
	local shortest = math.huge
	
	for _, plr in pairs(game.Players:GetPlayers()) do
		if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = plr
			end
		end
	end
	
	return closest
end

runService.RenderStepped:Connect(function()
	if aimAssist then
		local target = getClosestPlayer()
		if target and target.Character then
			local targetPos = target.Character.HHumanoidRootPart.Position
			root.CFrame = CFrame.new(root.Position, targetPos)
		end
	end
end)

local function toggleAim()
	aimAssist = not aimAssist
end

--------------------------------------------------
-- KEYBINDS
--------------------------------------------------

UIS.InputBegan:Connect(function(input, typing)
	if typing then return end
	
	if input.KeyCode == Enum.KeyCode.F then
		toggleFly()
	end
	
	if input.KeyCode == Enum.KeyCode.N then
		toggleNoclip()
	end
	
	if input.KeyCode == Enum.KeyCode.Q then
		toggleAim()
	end
end)

print("Admin Debug Loaded: F=Fly | N=Noclip | Q=Aim Assist")
