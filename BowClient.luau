local buttonDown = false
local plr = game.Players.LocalPlayer
local mouse = game.Players.LocalPlayer:GetMouse()


local fakearrow = script.Parent:WaitForChild("Arrow")


local gravity = Vector3.new(0,-workspace.Gravity,0)
local t = 0.3
local chargingtime = 45
local connection
local maximumcharging = 80

local timer
local elapsed


local animator = script.Parent:WaitForChild("AnimationController"):WaitForChild("Animator")
local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://105133943003678"
local track1 = animator:LoadAnimation(animation)
animation.AnimationId = "rbxassetid://105254399292054"
local track2 = animator:LoadAnimation(animation)

local attach0 = Instance.new("Attachment",game.Workspace.Terrain)
local attach1 = Instance.new("Attachment",game.Workspace.Terrain)

local beam = Instance.new("Beam",game.Workspace.Terrain)
beam.Attachment0 = attach0
beam.Attachment1 = attach1

local function hidearrow()
	for _,v in fakearrow:GetChildren() do

		if v:IsA("MeshPart") then
			print("Invisibile" .. v.Name)
			v.Transparency = 1
			

		end
	end
end

local function showarrow()
	for _,v in fakearrow:GetChildren() do
		if v:IsA("MeshPart") then
			print("Pas Invisibile" .. v.Name)

			v.Transparency = 0

		end
	end
end

hidearrow()

local function beamProjectile(g, v0, x0, t1)

	--Calcul Points de Bezier
	local c = 0.5*0.5*0.5
	local p3 = 0.5*g*t1*t1 + v0*t1 + x0
	local p2 = p3 - (g*t1*t1 + v0*t1)/3
	local p1 = (c*g*t1*t1 + 0.5*v0*t1 + x0 - c*(x0+p3))/(3*c) - p2
	
	--Tailles de courbe
	local curve0 = (p1-x0).magnitude
	local curve1 = (p2-p3).magnitude
	
	local b = (x0-p3).unit
	local r1 = (p1-x0).unit
	local u1 = r1:Cross(b).unit
	local r2 = (p2-p3).unit
	local u2 = r2:Cross(b).unit
	b = u1:Cross(r1).unit
	
	local cf1 = CFrame.new(
		x0.x,x0.y,x0.z,
		r1.x, u1.x, b.x,
		r1.y, u1.y, b.y,
		r1.z, u1.z, b.z
	)
	local cf2 = CFrame.new(
		p3.x, p3.y, p3.z,
		r2.x, u2.x, b.x,
		r2.y, u2.y, b.y,
		r2.z, u2.z, b.z
	)
	
	return curve0,-curve1,cf1,cf2
end


local function Shoot(endpos,startpos)
	-- On réduit le décalage entre la hitscan et la flèche en calculant la trajectoire avant d'envoyer les informations
	
	
	local x0 = startpos
	print("Flèche Calculé")
	-- Calcul de la Vitesse pour que la flèche atteigne la destination "endpos"
	local v0 = (endpos-Vector3.new(0,(maximumcharging-elapsed*100)/2,0) - x0 -0.5*gravity*t*t)/t
	print("1")
	script.Parent.BombShot:FireServer(x0,v0)
end

mouse.Button1Down:Connect(function()
	showarrow()


	beam.Enabled = true
	timer = workspace:GetServerTimeNow()
	buttonDown = true
	
	
	connection = game:GetService("RunService").Heartbeat:Connect(function()
		fakearrow.PrimaryPart.Position:Lerp(Vector3.new(0,0,2),0.1)
		elapsed = workspace:GetServerTimeNow() - timer
		if elapsed < 0.8 then
			chargingtime -= 1
			
			--HitScan(mouse.Hit.Position,script.Parent.Handle.Position)
		else
			
			connection:Disconnect()
		end
	end)
	
	
	track1:Play()
	task.wait(1)
	if buttonDown == true then
			track2:Play()
			
	end


	
	
end)


mouse.Button1Up:Connect(function()
	hidearrow()
	buttonDown = false
	connection:Disconnect()
	
	track1:Stop()
	track2:Stop()
	
	Shoot(mouse.Hit.Position,script.Parent.Handle.Position)
	beam.Enabled = false
end)

game:GetService("RunService").RenderStepped:Connect(function(dt)
	if buttonDown == true  then
		local g = Vector3.new(0, -game.Workspace.Gravity, 0)
		local x0 = script.Parent.Handle.Position
		
		local v0 = (mouse.Hit.Position-Vector3.new(0,(maximumcharging-elapsed*100)/2,0) - x0 - 0.5*g*t*t)/t

		local curve0, curve1, cf1, cf2 = beamProjectile(g, v0, x0, t)
		beam.CurveSize0 = curve0
		beam.CurveSize1 = curve1
		beam.Width0 = 0.2
		beam.Width1 = 1
		beam.Brightness = 2
		
		-- convertir les CFrames d'espace mondial pour être relatifs au parent de l'attachement
		attach0.CFrame = attach0.Parent.CFrame:inverse() * cf1
		attach1.CFrame = attach1.Parent.CFrame:inverse() * cf2
		

	end

end)






--local HitScanFolder = Instance.new("Folder")
--HitScanFolder.Name = plr.Name .. "HitScan"
--HitScanFolder.Parent = workspace





--local function HitScan(endpos,startpos)
--	HitScanFolder:ClearAllChildren()
--	if arrowhitscan then
--		arrowhitscan:Destroy()
--	end
--	--local hrp = plr.Character:WaitForChild("HumanoidRootPart")
--	--print(hrp.CFrame)
--	local x0 = script.Parent.Handle.Position
--	--+Vector3.new
--	local v0 = (endpos - x0 -0.5*gravity*t*t)/t
--	arrowhitscan = game.ReplicatedStorage.Arrow:Clone()
--	arrowhitscan.PrimaryPart.AssemblyLinearVelocity = v0
--	arrowhitscan:PivotTo(CFrame.new(x0))
--	arrowhitscan.Parent = workspace
--	print(arrowhitscan.Parent.Name)

--	for i = 0,1,0.1  do
--		local part = Instance.new("Part")
--		part.Position = arrowhitscan.Mesh.Position
--		part.Anchored = true
--		part.CanCollide = false
--		part.Transparency = 0.5
--		part.BrickColor = BrickColor.new("Really red")
--		part.Size = Vector3.new(1,1,1)
--		part.Shape = Enum.PartType.Ball
--		part.Parent = HitScanFolder
--		task.wait(0.1)
--		print("Part créer")

--	end


--end

--local function ShootTray()
--	while buttonDown == true do
--		task.wait(0.01)

--		local StartPos = script.Parent.Handle.Position 

--		local EndPos = mouse.Hit.Position
--		TrayFolder:ClearAllChildren()
--		for i = 0,1,0.05 do 
--			local calcul = StartPos + (EndPos + Vector3.new(0,30,0) - StartPos) * i + Vector3.new(0, -40 * i^2, 0)
--			local part = Instance.new("Part")
--			part.BrickColor = BrickColor.new("Really red")
--			part.Parent = TrayFolder
--			part.Shape = Enum.PartType.Ball
--			part.CanCollide = false
--			part.Size = Vector3.new(0.5,0.5,0.5)
--			part.Transparency = 0.80
--			part.Material = Enum.Material.Glass
--			part.Anchored = true
--			part.Position = calcul
--		end

--	end
--	TrayFolder:ClearAllChildren()

--end
