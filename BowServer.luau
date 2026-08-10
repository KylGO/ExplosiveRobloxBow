local RunService = game:GetService("RunService")
local arrowON = false
local arc = script.Parent
local arcHandle = script.Parent.Handle
local arcHandleCFrame = script.Parent.Handle.CFrame
local RunService = game:GetService("RunService")

script.Parent.BombShot.OnServerEvent:Connect(function(plr,endpos,startpos)


	local playerChar = plr.Character
	
	local arrow = game.ReplicatedStorage.Arrow:Clone()
	arrow.Parent = workspace
	arrow:MoveTo(arcHandle.Position)
	arrow.PrimaryPart.AssemblyLinearVelocity = (endpos - startpos).Unit * 100

	
	--arrow.PrimaryPart.AssemblyLinearVelocity = (endpos - startpos).Unit * 100
	--arrow:PivotTo(CFrame.new(startpos,endpos))
	--arrow.PrimaryPart.AssemblyLinearVelocity(Vector3.new(100,0,0))
	print(arrow.PrimaryPart.Name)
	print("Voilà le nom")
	
	--print(arrow.PrimaryPart)
	--arrow.PrimaryPart.AssemblyLinearVelocity = script.Parent.Handle.CFrame.LookVector * 10
	--arrow:MoveTo(arcHandle.Position)

	arrowON = true
	
	
end)



