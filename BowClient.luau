local buttonDown = false
local plr = game.Players.LocalPlayer
local mouse = game.Players.LocalPlayer:GetMouse()

local TrayFolder = Instance.new("Folder")
TrayFolder.Name = plr.Name .. "Tray"
TrayFolder.Parent = game.Workspace


local animator = script.Parent:WaitForChild("AnimationController"):WaitForChild("Animator")
local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://105133943003678"
local track1 = animator:LoadAnimation(animation)
animation.AnimationId = "rbxassetid://105254399292054"
local track2 = animator:LoadAnimation(animation)


local function ShootTray()
	while buttonDown == true do
		task.wait(0.01)
		
		local StartPos = script.Parent.Handle.Position 

		local EndPos = mouse.Hit.Position
		TrayFolder:ClearAllChildren()
		for i = 0,1,0.05 do 
			local calcul = StartPos + (EndPos + Vector3.new(0,30,0) - StartPos) * i + Vector3.new(0, -40 * i^2, 0)
			local part = Instance.new("Part")
			part.BrickColor = BrickColor.new("Really red")
			part.Parent = TrayFolder
			part.Shape = Enum.PartType.Ball
			part.CanCollide = false
			part.Size = Vector3.new(0.5,0.5,0.5)
			part.Transparency = 0.80
			part.Material = Enum.Material.Glass
			part.Anchored = true
			part.Position = calcul
		end

	end
	TrayFolder:ClearAllChildren()

end

local function Shoot(endpos,startpos)
	script.Parent.ShootEvent:FireServer(endpos,startpos)
end

mouse.Button1Down:Connect(function()
	buttonDown = true
	track1:Play()
	ShootTray()
	task.wait(1)
	if buttonDown == true then
			track2:Play()
		
	end
	
	
end)


mouse.Button1Up:Connect(function()
	buttonDown = false
	track1:Stop()
	track2:Stop()
	Shoot(mouse.Hit.Position,script.Parent.Handle.Position)

end)


print(140430412312137)
