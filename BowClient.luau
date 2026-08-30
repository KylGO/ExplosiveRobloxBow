local debris = game:GetService("Debris")
local t = 0.3
local gravity = Vector3.new(0,-workspace.Gravity,0)

local hit = false

local char
local humanoid
local hrp
local shooterhrp

game.ReplicatedStorage.BowEvent.OnClientEvent:Connect(function(plr,x0,v0)
	
			
	-- Clonage du model de la flèche
	local c = game.ReplicatedStorage.Arrow:Clone()
	-- Place de la flèche dans les fichiers du jeu
	c.Parent = workspace

	-- Attribution de la vitesse à la flèche
	c.PrimaryPart.AssemblyLinearVelocity = v0

	-- Attribution de l'orientation à la flèche
	
	
	
	c:PivotTo(CFrame.lookAt(x0,x0+v0) * CFrame.Angles(0,math.rad(90),0))
	local connection 

	connection = game:GetService("RunService").Heartbeat:Connect(function()
		if c.PrimaryPart then
			-- Premier paramètre : Ne change rien car elle réaffecte la même position que maintenant
			-- Deuxième paramètre : Calcule la prochaine position et oriente la flèche seulement visiuellement vers celle ci
			-- Troisième paramètre : Change l'orientation Y de la flèche pour dirigier le bout de la flèche vers la cible
			c.PrimaryPart.CFrame = 
				CFrame.lookAt(c.PrimaryPart.Position, c.PrimaryPart.Position + c.PrimaryPart.AssemblyLinearVelocity)
				* CFrame.Angles(0,math.rad(90),0)
			
		end	
	end)
	
	c.PrimaryPart.Touched:Connect(function(hit)

		if hit.Parent.Name ~= plr.Name then
			print(hit.Name)
			print(hit.Parent.Name)
			game.ReplicatedStorage.HitEvent:FireServer(hit,c.PrimaryPart.Position)
			local ragdoll = require(game:GetService("ServerScriptService"):WaitForChild("Main").Ragdoll)

			local db = {}
				local hum = hit.Parent:FindFirstChild("Humanoid")
				if hum then
					table.insert(db,hit.Parent)
					ragdoll.Start(hit.Parent)
					task.wait(2)
					table.remove(db,table.find(hit.Parent))
					ragdoll.Stop(hit.Parent)
				end


			
		end

	end)


	-- La flèche est ajouté aux débris et donc est supprimé au bout de 2 secondes
	debris:AddItem(c,2)
	-- Vérifie si le HeartBeat tourne encore 
	task.delay(2,function()
		if connection.Connected then 
			connection:Disconnect()
		end
	end)

end)
