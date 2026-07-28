local mouse = game.Players.LocalPlayer:GetMouse()
local buttonDown = false

mouse.Button1Down:Connect(function()
	buttonDown = true
	print("Mouse Down")
end)

mouse.Button1Up:Connect(function()
	buttonDown = false
	print("Mouse Up")

end)

game:GetService("RunService").RenderStepped:Connect(function()
	if buttonDown == true then
		print("Charging")
	end	
end)
