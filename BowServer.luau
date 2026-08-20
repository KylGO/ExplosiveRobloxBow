--workspace.Gravity = 10000
--workspace.Gravity = 100
--workspace.Gravity = 0

script.Parent.BombShot.OnServerEvent:Connect(function(plr,startpos,endpos)

		game.ReplicatedStorage.BowEvent:FireAllClients(plr,startpos,endpos)


		
end)
