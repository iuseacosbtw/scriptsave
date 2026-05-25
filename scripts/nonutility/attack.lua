function getRoot(name)
	if game.Players:FindFirstChild(name) then
		if game.Players:FindFirstChild(name).Character then
			local c=game.Players:FindFirstChild(name).Character
			if c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildWhichIsA("Humanoid") then
				if c.Humanoid.Health>0 then return c.HumanoidRootPart end
			end
		end
	end
end
local PLAYER=
local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")

local blockers={"Prey's Peril"}
local aggressors={"Flowing Water","Lethal Whirlwind Stream","Hunter's Grasp","The Final Hunt","Water Stream Cutting Fist","Rock Splitting Fist"}

local highlight=Instance.new("Highlight")
highlight.Parent=character
highlight.FillTransparency=1
highlight.OutlineTransparency=0
highlight.Enabled=true
local target
local bestdistance=0
while humanoid.Health>0 do
	local bestdist=math.huge
    local distance=math.huge
    local tear=root
    target=getRoot(PLAYER)
    if not target then target=root
    else bestdistance=(target.Position-root.Position).Magnitude end
	--[[for _,tar in ipairs(game.Players:GetPlayers()) do
		if tar.Character and tar.Name~=player.Name and tar.Name~="topologystupid" and tar.Name~="topologysmart" and tar.Name~="BHY94alt" and tar.Name~="BHY94alt3" and tar.Name~="BHY94" then
			car=tar.character
			if car:FindFirstChildWhichIsA("Humanoid") and car:FindFirstChild("HumanoidRootPart") then
				if car.Humanoid.Health>0 then
					if car.HumanoidRootPart.AssemblyLinearVelocity.Magnitude>12 and (car.HumanoidRootPart.Position-root.Position).Magnitude<6 then
						--print("Saving")
                        highlight.OutlineColor=Color3.new(0,0,255)
                        highlight.Adornee=car
						for _,i in ipairs(blockers) do
                            if player.Backpack:FindFirstChild(i) then
							    humanoid:EquipTool(player.Backpack:FindFirstChild(i))
							    task.wait()
                            end
						end
						target=root
						break
					else
                        if car.Humanoid.Health<bestdist and car.Humanoid.Health>0 then
						    bestdistance=(car.HumanoidRootPart.Position-root.Position).Magnitude
                            bestdist=car.Humanoid.Health
						    target=car.HumanoidRootPart
                        end
                        if (car.HumanoidRootPart.Position-root.Position).Magnitude<distance then
                            distance=(car.HumanoidRootPart.Position-root.Position).Magnitude
                            tear=car.HumanoidRootPart
                        end
					end
				end
			end
		end
	end]]
   
	if target~=root then
        if target.Name=="Trashcan" then
            humanoid.WalkSpeed=32+trashbestdist
            humanoid:MoveTo((root.Position-target.Position).Unit*2+target.Position)
        else
            --if humanoid.Health>=target.Parent.Humanoid.Health and humanoid.Health>20 then
                highlight.Adornee=target.Parent
                highlight.OutlineColor=Color3.new(0,255,255)
                humanoid.WalkSpeed=16+bestdistance/2
                humanoid:MoveTo(target.Position)
                if (target.Position-root.Position).Magnitude<8 and game.Players:GetPlayerFromCharacter(target.Parent) then
                    highlight.OutlineColor=Color3.new(0,255,0)
                    --print("Getting tool")
                    for _,i in ipairs(aggressors) do
                        if player.Backpack:FindFirstChild(i) then
                            humanoid:EquipTool(player.Backpack:FindFirstChild(i))
                            task.wait()
                        end
                    end
                end
            --[[else
                highlight.Adornee=character
                highlight.OutlineColor=Color3.new(255,0,0)
                humanoid.WalkSpeed=64
                humanoid:MoveTo(2*root.Position-tear.Position)
            end]]
        end
	end
    humanoid:UnequipTools()
	task.wait(0.1)
end
highlight:Destroy()