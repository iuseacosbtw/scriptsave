local KEYBIND=Enum.KeyCode.C

local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")

local safeAnimations={
    "rbxassetid://14516273501",
    "rbxassetid://7807831448",
    "rbxassetid://7815618175",
    "http://www.roblox.com/asset/?id=125750702",
    "http://www.roblox.com/asset/?id=180436148",
    "rbxassetid://10480793962",
    "rbxassetid://10480796021",
    "rbxassetid://10491993682"
}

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
local c1=workspace.ChildAdded:Connect(function()
    for _,i in ipairs(game.Players:GetPlayers()) do
        if i.Name==c1.Name then
            while not getRoot(i.Name) do task.wait() end
            getRoot(i.Name).Parent.Humanoid.Animator.AnimationPlayed:Connect(function(a)
                local yes=false
                for _,j in ipairs(safeAnimations) do
                    if a.Animation.AnimationId==j then
                        yes=true
                        break
                    end
                end
                if not yes then
                    root.AssemblyLinearVelocity+=root.CFrame.RightVector*32
                end
            end)
            break
        end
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
c1:Disconnect()