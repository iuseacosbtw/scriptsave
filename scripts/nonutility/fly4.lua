local KEYBIND=Enum.KeyCode.C
local KEYBIND2=Enum.KeyCode.V

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local camera=workspace.CurrentCamera
local mouse=player:GetMouse()
local finish=false
local toggle=false
local toggle2=false
local tar
local toggled=false
local speed=3
local ui=Instance.new("ScreenGui")
ui.Parent=player.PlayerGui
local box=Instance.new("TextBox")
box.Parent=ui
box.Position=UDim2.fromScale(0,0.45)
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
part.Shape=Enum.PartType.Ball
part.Material=Enum.Material.Neon
part.Size=Vector3.new(2,2,2)
local part2=Instance.new("Part")
part2.Parent=workspace
part2.CanCollide=false
part2.Anchored=true
part2.CFrame=root.CFrame
part2.Transparency=1
local grav=workspace.Gravity

player.CharacterRemoving:Connect(function()
	finish=true
    part:Destroy()
    part2:Destroy()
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
		elseif inp.KeyCode==KEYBIND2 then
            if toggle2==true then
				toggle2=false
                tar=nil
			else
				toggle2=true
                tar=mouse.Target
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
while humanoid.Health>0 do
	task.wait()
	if toggle==true then
        if toggled==true then
		    toggled=false
            part.CFrame=root.CFrame
            part2.CFrame=root.CFrame
            grav=workspace.Gravity
            workspace.Gravity=0
            part2.AssemblyAngularVelocity=Vector3.new(math.random(-100,100),math.random(-100,100),math.random(-100,100)).Unit*4
            part2.Anchored=false
            part.Transparency=0.5
            camera.CameraSubject=part
        end
        part2.AssemblyAngularVelocity=part2.AssemblyAngularVelocity.Unit*4
        part2.AssemblyLinearVelocity=part.Position-part2.Position-(part.Position-part2.Position).Unit*4+root.CFrame.LookVector*8
		root.CFrame=part2.CFrame
        root.AssemblyLinearVelocity=part2.AssemblyLinearVelocity
        root.AssemblyAngularVelocity=part2.AssemblyAngularVelocity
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
        if tar then
            part.CFrame=tar.CFrame
            part.Color=Color3.new(0,0,1)
        else
            part.Color=Color3.new(1,1,1)
        end
	elseif toggled==true then
		toggled=false
		humanoid.PlatformStand=false
		root.Anchored=false
        workspace.Gravity=grav
        part2.Anchored=true
        part.Transparency=1
        camera.CameraSubject=humanoid
	end
end
while not finish do
    workspace.Gravity=0
    task.wait()
end
workspace.Gravity=grav