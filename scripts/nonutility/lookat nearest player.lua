local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local selectedModel
game:GetService("RunService").RenderStepped:Connect(function()
	local dist=1000000000
	for _,victim in ipairs(game.Players:GetPlayers()) do
		if victim.Name~=character.Name then
			local char=victim.Character
			if char then
				local root2=char:FindFirstChild("HumanoidRootPart")
                local humanoid2=char:FindFirstChild("Humanoid")
				if root2 and humanoid2 then
					if (root2.Position-root.Position).Magnitude<dist and humanoid2.Health>0 then
						dist=(root2.Position-root.Position).Magnitude
						selectedModel=char
					end
				end
			end
		end
	end
	if character and selectedModel then
		if character:FindFirstChild("HumanoidRootPart") and selectedModel:FindFirstChild("HumanoidRootPart") then
			character.HumanoidRootPart.CFrame=CFrame.lookAt(character.HumanoidRootPart.Position,Vector3.new(selectedModel.HumanoidRootPart.Position.X,character.HumanoidRootPart.Position.Y,selectedModel.HumanoidRootPart.Position.Z))
		end
	end
	task.wait()
end)
humanoid.Died:Wait()
error("Player died, so lookat has stopped.")