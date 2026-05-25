local KEYBIND=Enum.KeyCode.C

local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")
local camera=workspace.CurrentCamera

local safeAnimations={
    "rbxassetid://14516273501",
    "rbxassetid://7807831448",
    "rbxassetid://7815618175",
    "http://www.roblox.com/asset/?id=125750702",
    "http://www.roblox.com/asset/?id=180436148",
    "rbxassetid://10480793962",
    "rbxassetid://10480796021",
    "rbxassetid://10491993682",
    "rbxassetid://10470389827",
    "rbxassetid://10473654583",
    "rbxassetid://10473655645",
    "rbxassetid://10473653782",
    "rbxassetid://10473655082"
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
local c1=workspace.ChildAdded:Connect(function(c)
    for _,i in ipairs(game.Players:GetPlayers()) do
        if i.Name==c.Name and c.Name~=player.Name then
            while not getRoot(i.Name) do task.wait() end
            local r=getRoot(i.Name)
            r.Parent.Humanoid.Animator.AnimationPlayed:Connect(function(a)
                if (root.Position-r.Position).Magnitude<16 then
                    local yes=false
                    for _,j in ipairs(safeAnimations) do
                        if a.Animation.AnimationId==j then
                            yes=true
                            break
                        end
                    end
                    if not yes then
                        local pos=root.CFrame
                        local vel=root.AssemblyLinearVelocity
                        local part=Instance.new("Part")
                        part.Parent=workspace
                        part.Transparency=1
                        part.CanCollide=false
                        part.Anchored=true
                        part.CFrame=pos
                        camera.CameraSubject=part
                        root.CFrame=CFrame.new(0,workspace.FallenPartsDestroyHeight+10000,0)
                        task.wait(0.3)
                        part:Destroy()
                        camera.CameraSubject=humanoid
                        root.CFrame=pos
                        root.AssemblyLinearVelocity=vel
                    end
                end
            end)
            break
        end
    end
end)
for _,i in ipairs(game.Players:GetPlayers()) do
        if i.Name~=player.Name and getRoot(i.Name) then
            local r=getRoot(i.Name)
            r.Parent.Humanoid.Animator.AnimationPlayed:Connect(function(a)
                if (root.Position-r.Position).Magnitude<16 then
                    local yes=false
                    for _,j in ipairs(safeAnimations) do
                        if a.Animation.AnimationId==j then
                            yes=true
                            break
                        end
                    end
                    if not yes then
                        --print(a.Animation.AnimationId)
                        local pos=root.CFrame
                        local vel=root.AssemblyLinearVelocity
                        local part=Instance.new("Part")
                        part.Parent=workspace
                        part.Transparency=1
                        part.CanCollide=false
                        part.Anchored=true
                        part.CFrame=pos
                        camera.CameraSubject=part
                        root.CFrame=CFrame.new(0,workspace.FallenPartsDestroyHeight+10000,0)
                        task.wait(0.3)
                        part:Destroy()
                        camera.CameraSubject=humanoid
                        root.CFrame=pos
                        root.AssemblyLinearVelocity=vel
                    end
                end
            end)
        end
    end
while humanoid.Health>0 do
	task.wait()
	if toggle==true then
		if toggled==true then
			toggled=false
            print("ON")
		end
	elseif toggled==true then
		toggled=false
        print("OFF")
	end
end
c1:Disconnect()