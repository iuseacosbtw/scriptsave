task.spawn(function()

local KEYBIND=Enum.KeyCode.X

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local camera=workspace.CurrentCamera
local finish=false
local toggle=false
local toggled=false
local speed=3
local ui=Instance.new("ScreenGui")
ui.Parent=player.PlayerGui
local box=Instance.new("TextBox")
box.Parent=ui
box.Position=UDim2.fromScale(0,0.4)
box.Size=UDim2.fromScale(0.05,0.1)
box.TextScaled=true
box.Font=Enum.Font.FredokaOne
box.BorderSizePixel=0
box.BackgroundColor3=Color3.fromRGB(200,200,200)
box.TextColor3=Color3.new(0,0,0)
box.BackgroundTransparency=0.5
box.PlaceholderText="Speed"
box.Text=speed
box.FocusLost:Connect(function()
	speed=box.Text
end)
local part=Instance.new("Part")
part.Parent=workspace
part.CanCollide=false
part.Anchored=true
part.CFrame=root.CFrame
part.Transparency=1

player.CharacterRemoving:Connect(function()
	finish=true
    part:Destroy()
end)


local input={}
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
		if not input[inp.KeyCode] then
			input[inp.KeyCode]=true
		end
	end
end)
game:GetService("UserInputService").InputEnded:Connect(function(inp) 
	if inp.UserInputType==Enum.UserInputType.Keyboard then
		if input[inp.KeyCode]==true then
			input[inp.KeyCode]=false
		end
	end
end)
while not finish do
	task.wait()
	if toggle==true then
        if toggled==true then
		    toggled=false
            part.CFrame=root.CFrame
        end
        root.AssemblyLinearVelocity=Vector3.zero
        root.AssemblyAngularVelocity=Vector3.zero
		root.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation
		humanoid.PlatformStand=true
		if input[Enum.KeyCode.W] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation+camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.S] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation-camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.D] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation+camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.A] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation-camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.R] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation+camera.CFrame.UpVector*speed
		end
		if input[Enum.KeyCode.F] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation-camera.CFrame.UpVector*speed
		end
	elseif toggled==true then
		toggled=false
		humanoid.PlatformStand=false
		root.Anchored=false
	end
end

end)

local player=game.Players.LocalPlayer
local KEYBIND=Enum.KeyCode.V
local character=player.Character
local humanoid=character.Humanoid
print("Start")
local omniing=false
local doing=false

local c=humanoid.Animator.AnimationPlayed:Connect(function(anim)
    local a=anim.Animation.AnimationId
    local s=anim.Speed

    function play(id,tim,speed)
        anim:Stop()
        if not speed then speed=1 end
        if not tim then tim=0 end
        if tim<0 then
            task.wait(-tim)
            tim=0
        end
        local ani=Instance.new("Animation")
        ani.AnimationId=id
        local track=humanoid.Animator:LoadAnimation(ani)
        track:Play()
        track.TimePosition=tim
        track:AdjustSpeed(speed)
    end
    
    if a=="rbxassetid://10471336737" then play("rbxassetid://12351854556",-0.4) end
    if a=="rbxassetid://10503381238" then play("rbxassetid://12509505723",0,2) end
    if a=="rbxassetid://10466974800" then play("rbxassetid://16945550029",0.1,3) end
    if a=="rbxassetid://12510170988" then play("rbxassetid://18179181663") end
    if a=="rbxassetid://10470104242" then play("rbxassetid://17857880283",-0.2) end
    if a=="rbxassetid://10479335397" then play("rbxassetid://17838006839",0,1.5) end
    if a=="rbxassetid://12447707844" then play("rbxassetid://17325254223",1) end
    if a=="rbxassetid://10468665991" then
        omniing=true
        task.delay(1,function() omniing=false end)
        play("rbxassetid://12983333733",4,3)
    end
    if a=="rbxassetid://11365563255" then
        doing=true
        task.delay(8,function() doing=false end)
        play("rbxassetid://13927612951",0,0.4)
    end
    --if a=="rbxassetid://13927612951" and not omniing then play("rbxassetid://13499771836",0,1.2) end
    if a=="rbxassetid://12983333733" and not omniing then play("rbxassetid://77727115892579",20) end
    if a=="rbxassetid://13927612951" and not doing then play("rbxassetid://17140902079",-1.8,1.5) end
    --if a=="rbxassetid://14516273501" then play("rbxassetid://17140902079",-1.8,1.5) end

end)

-- Ultimate: rbxassetid://12447707844 walkspeed 32
-- omni punch: rbxassetid://13927612951
-- serious punch: rbxassetid://12983333733
-- hero hunter grasp: rbxassetid://12307656616
-- prey peril: rbxassetid://12351854556 10470104242

-- normal punch: rbxassetid://10468665991
-- consecutive punches: rbxassetid://10466974800
-- shove: rbxassetid://10471336737
-- uppercut: rbxassetid://12510170988

--[[

local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character.Humanoid
print("Start")
local c=humanoid.Animator.AnimationPlayed:Connect(function(a)
    local animation=a.Animation
    print(animation.AnimationId)
end)
while humanoid.Health>0 do task.wait() end
c:Disconnect()

-- Ultimate: rbxassetid://12447707844 walkspeed 32
-- omni punch: rbxassetid://13927612951
-- serious punch: rbxassetid://12983333733
-- hero hunter grasp: rbxassetid://12307656616
-- prey peril: rbxassetid://12351854556

-- normal punch: rbxassetid://10468665991
-- consecutive punches: rbxassetid://10466974800
-- shove: rbxassetid://10471336737
-- uppercut: rbxassetid://12510170988

-- actual uppercut: rbxassetid://10503381238
-- ravage: rbxassetid://16945550029
-- head first: rbxassetid://18179181663
-- stone coffin: rbxassetid://16431491215
-- ig 1: rbxassetid://12502664044
-- ig 2: rbxassetid://12509505723
-- collateral ruin: rbxassetid://17325254223
-- serious mode: rbxassetid://12447707844
-- tableflip: rbxassetid://11365563255
-- vanishing kick: rbxassetid://17838006839
-- whirlwind drop: rbxassetid://17857788598
-- whirldwind drop 2: rbxassetid://17857880283
-- sonic ult: rbxassetid://13499771836
-- omni 2: rbxassetid://13891242085

-- downslam: rbxassetid://10470104242
-- uppercut: rbxassetid://10503381238
-- dash: rbxassetid://10479335397
-- stop: rbxassetid://14516273501
-- block: rbxassetid://10470389827

-- kj ult: rbxassetid://17140902079
-- five season start: rbxassetid://18462892217
-- five season end: rbxassetid://18461540788
-- five season ???: rbxassetid://18462894593
-- kj ultimate ultie: rbxassetid://77727115892579
]]

local root=character:WaitForChild("HumanoidRootPart")
local camera=workspace.CurrentCamera
local finish=false
local toggle=false
local toggled=false
local speed=192
local ui=Instance.new("ScreenGui")
ui.Parent=player.PlayerGui
local box=Instance.new("TextBox")
box.Parent=ui
box.Position=UDim2.fromScale(0,0.5)
box.Size=UDim2.fromScale(0.05,0.1)
box.TextScaled=true
box.Font=Enum.Font.FredokaOne
box.BorderSizePixel=0
box.BackgroundColor3=Color3.fromRGB(200,200,200)
box.TextColor3=Color3.new(0,0,0)
box.BackgroundTransparency=0.5
box.PlaceholderText="Speed"
box.Text=speed
box.FocusLost:Connect(function()
	speed=box.Text
end)
local part=Instance.new("Part")
part.Parent=workspace
part.CanCollide=false
part.Anchored=true
part.CFrame=root.CFrame
part.Transparency=1

player.CharacterRemoving:Connect(function()
	finish=true
    part:Destroy()
end)


local input={}
game:GetService("UserInputService").InputBegan:Connect(function(inp) 
	if inp.UserInputType==Enum.UserInputType.Keyboard then
		if inp.KeyCode==KEYBIND then
			toggle=true
			toggled=true
		elseif inp.KeyCode==Enum.KeyCode.R then
            --root.AssemblyLinearVelocity=root.CFrame.LookVector*500+root.CFrame.UpVector*1000
            root.CFrame=CFrame.new(0,workspace.FallenPartsDestroyHeight-8,0)
            --humanoid.Health=0
        end
		if not input[inp.KeyCode] then
			input[inp.KeyCode]=true
		end
	end
end)
game:GetService("UserInputService").InputEnded:Connect(function(inp) 
	if inp.UserInputType==Enum.UserInputType.Keyboard then
		if input[inp.KeyCode]==true then
            if inp.KeyCode==KEYBIND then
				toggle=false
				toggled=true
            end
			input[inp.KeyCode]=false
		end
	end
end)
local ani=Instance.new("Animation")
ani.AnimationId="rbxassetid://17838006839"
local track=humanoid.Animator:LoadAnimation(ani)
local played=false
while not finish do
	task.wait()
	if toggle==true then
        if toggled==true then
		    toggled=false
            part.CFrame=root.CFrame
        end

        if not played then
            track:Play()
            track.TimePosition=0.3
            played=true
            task.delay(0.2,function() played=false end)
        end

        root.AssemblyLinearVelocity=(root.AssemblyLinearVelocity+root.CFrame.LookVector*speed).Unit*speed
        --[[root.AssemblyLinearVelocity=Vector3.new(0,0,0)
		root.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation
		humanoid.PlatformStand=true
        part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation+camera.CFrame.LookVector*speed]]
		--[[if input[Enum.KeyCode.W] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation+camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.S] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation-camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.D] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation+camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.A] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation-camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.R] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation+camera.CFrame.UpVector*speed
		end
		if input[Enum.KeyCode.F] then
			part.CFrame=CFrame.new(part.Position)*camera.CFrame.Rotation-camera.CFrame.UpVector*speed
		end]]
	elseif toggled==true then
		toggled=false
		humanoid.PlatformStand=false
		root.Anchored=false
        track:Stop()
	end
end
c:Disconnect()