local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")

local blockers={"Prey's Peril"}
local aggressors={"Flowing Water","Lethal Whirlwind Stream","Hunter's Grasp","Final Hunt","Crushed Rock","Water Stream Cutting Fist","Rock Splitting Fist"}

local target
for _,i in ipairs(workspace.Map.Trash:GetChildren()) do
	print(i.Name)
end
while humanoid.Health>0 do
    humanoid.WalkSpeed=32
	local bestdist=math.huge
	target=root
	for _,tar in ipairs(game.Players:GetPlayers()) do
		if tar.Character and tar.Name~=player.Name then
			car=tar.character
			if car:FindFirstChildWhichIsA("Humanoid") and car:FindFirstChild("HumanoidRootPart") then
				if car.Humanoid.Health>0 then
					if car.HumanoidRootPart.AssemblyLinearVelocity.Magnitude>8 and (car.HumanoidRootPart.Position-root.Position).Magnitude<6 then
						--print("Saving")
						for _,i in ipairs(blockers) do
                            if player.Backpack:FindFirstChild(i) then
							    humanoid:EquipTool(player.Backpack:FindFirstChild(i))
							    task.wait()
                            end
						end
						target=root
						break
					elseif (car.HumanoidRootPart.Position-root.Position).Magnitude<bestdist then
						bestdist=(car.HumanoidRootPart.Position-root.Position).Magnitude
						target=car.HumanoidRootPart
					end
				end
			end
		end
	end
	local trashbestdist=math.huge
	local besttrash=root
	for _,tar in ipairs(workspace.Map.Trash:GetChildren()) do
		if tar:FindFirstChild("Trashcan") then
			local trash=tar.Trashcan
			if (trash.Position-root.Position).Magnitude<trashbestdist then
				besttrash=trash
				trashbestdist=(trash.Position-root.Position).Magnitude
			end
		end
	end
	if trashbestdist<bestdist and bestdist<64 then
		target=besttrash
	end
	if target~=root then
		humanoid:MoveTo(target.Position)
		if (target.Position-root.Position).Magnitude<8 and game.Players:GetPlayerFromCharacter(target.Parent) then
			--print("Getting tool")
			for _,i in ipairs(aggressors) do
                if player.Backpack:FindFirstChild(i) then
				    humanoid:EquipTool(player.Backpack:FindFirstChild(i))
				    task.wait()
                end
			end
		end
	end
	humanoid:UnequipTools()
	task.wait(0.1)
end