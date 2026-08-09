local RunService = game:GetService("RunService")
local arrowON = false
local arc = script.Parent
local arcHandle = script.Parent.Handle
local arcHandleCFrame = script.Parent.Handle.CFrame


script.Parent.ShootEvent.OnServerEvent:Connect(function(plr,endpos,startpos)


	local playerChar = plr.Character
	
	local arrow2 = game.ReplicatedStorage.Arrow:Clone()
	arrow2.Parent = game.Workspace
	arrow2:PivotTo(CFrame.lookAt(startpos,startpos + endpos))
	arrow2.PrimaryPart.Anchored = true
	
	local arrow = game.ReplicatedStorage.Arrow:Clone()
	arrow.Parent = workspace
	--arrow.Mesh.CFrame = CFrame.new(arcHandleCFrame.X,arcHandleCFrame.Y,arcHandleCFrame.Z)
	--arrow.Mesh.CFrame = playerChar:WaitForChild("HumanoidRootPart").CFrame
	--arrow.Mesh.Position = script.Parent.Handle.Position

	
	for i = 0,1,0.01 do 
		local calcul = startpos + (endpos + Vector3.new(0,20,0) - startpos) * i + Vector3.new(0, -40 * i^2, 0)
	
		arrow:PivotTo(CFrame.lookAt(calcul,calcul + endpos))
		task.wait(0.001)
	end
	
	
	--print(arrow.PrimaryPart)
	--arrow.PrimaryPart.AssemblyLinearVelocity = script.Parent.Handle.CFrame.LookVector * 10
	--arrow:MoveTo(arcHandle.Position)

	arrowON = true
	
	
end)



