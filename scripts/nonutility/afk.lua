local KEYBIND=Enum.KeyCode.C

local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")

game:GetService("UserInputService").InputBegan:Connect(function(inp) 
	if inp.UserInputType==Enum.UserInputType.Keyboard then
		if inp.KeyCode==KEYBIND then
			if toggle==true then
				toggle=false
				toggled=true
			else
				toggle=true
				toggled=true
			end
		end
	end
end)
local name=""
local position
local r
function getRoot(name)
    if name then
        if game.Players:FindFirstChild(name) then
            if game.Players:FindFirstChild(name).Character then
                local c=game.Players:FindFirstChild(name).Character
                if c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildWhichIsA("Humanoid") then
                    if c.Humanoid.Health>0 then return c.HumanoidRootPart end
                end
            end
        end
    end
end
-- 'Trash Can' will be parented to the player
-- Check workspace.Map.Trash.Trashcan.Trashcan's transparency/cancollide to see
local health=humanoid.Health
connection=humanoid.HealthChanged:Connect(function(newHealth)
	if newHealth<=0 then
		connection:Disconnect()
	else
		if newHealth<health and name=="" then
			local bestdist=math.huge
			for _,i in ipairs(game.Players:GetPlayers()) do
				local r=getRoot(i.Name)
				if r and i.Name~=player.Name then
					if (r.Position-root.Position).Magnitude<bestdist then
						bestdist=(r.Position-root.Position).Magnitude
						name=i.Name
					end
				end
			end
			position=root.CFrame
			
		end
		health=newHealth
	end
end)
while humanoid.Health>0 do
	task.wait()
	if toggle==true then
		if toggled==true then
			toggled=false
            print("ON")
		end
		while humanoid.Health<80 do
			root.CFrame=CFrame.new(0,workspace.FallenPartsDestroyHeight+8,0)
            root.AssemblyLinearVelocity=Vector3.zero
			task.wait()
            root.Anchored=true
		end
        root.Anchored=false
		r=getRoot(name)
		while r do
			while not character:FindFirstChild("Trash Can") and r do
				for _,t in ipairs(workspace.Map.Trash:GetChildren()) do
					if t then
						if t.Trashcan.Transparency==0 or t.Trashcan.CanCollide==true then
							root.CFrame=t.Trashcan.CFrame-t.Trashcan.CFrame.LookVector*3
							break
						end
					end
				end
				r=getRoot(name)
				task.wait()
			end
			while character:FindFirstChild("Trash Can") and r do
				root.CFrame=r.CFrame+r.AssemblyLinearVelocity/8-r.CFrame.LookVector*8
				r=getRoot(name)
				task.wait()
			end
		end
		if not r then
            if name~="" then root.CFrame=position end
            name=""
            --[[local bestdist=math.huge
            local bestplayer
			for _,i in ipairs(game.Players:GetPlayers()) do
				local r=getRoot(i.Name)
				if r and i.Name~=player.Name then
					if (r.Position-root.Position).Magnitude<bestdist then
						bestdist=(r.Position-root.Position).Magnitude
						bestplayer=r
					end
				end
			end
            if bestplayer then humanoid:MoveTo(bestplayer.Position) end]]
        end
	elseif toggled==true then
		toggled=false
        print("OFF")
	end
end