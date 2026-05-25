local KEYBIND=Enum.KeyCode.C
local speed=3

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local camera=workspace.CurrentCamera
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local mouse=player:GetMouse()
local finish=false
local toggle=false
local toggled=false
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
local newPart=Instance.new("Part")
part.Parent=workspace
part.CanCollide=false
part.Anchored=true
part.CFrame=root.CFrame
part.Transparency=1
newPart.Parent=workspace
newPart.CanCollide=false
newPart.Anchored=true
newPart.CFrame=root.CFrame
newPart.Transparency=0.5
newPart.Size=Vector3.new(2,2,2)
newPart.Material=Enum.Material.Neon
newPart.Shape=Enum.PartType.Ball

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
local model
local position
while not finish do
	task.wait()
		humanoid.PlatformStand=true
		

	if toggle==true then
    
    root.Anchored=false
        if toggled==true then
		    toggled=false
            model=mouse.Target
            position=root.CFrame
        end
        
    camera.CameraSubject=root
        part.CFrame=model.CFrame
        root.CFrame=part.CFrame
        root.AssemblyLinearVelocity=model.AssemblyLinearVelocity
        root.AssemblyAngularVelocity=Vector3.new(0,100000,0)
		humanoid.PlatformStand=true
	elseif toggled==true then
    root.Anchored=true
        camera.CameraSubject=newPart
        root.AssemblyAngularVelocity=Vector3.new(0,0,0)
        root.AssemblyLinearVelocity=Vector3.new(0,0,0)
        root.CFrame=position
        task.wait()
        task.wait()
        task.wait()
        root.CFrame=position
		toggled=false
		root.Anchored=false
	else
    camera.CameraSubject=newPart
if input[Enum.KeyCode.W] then
			newPart.CFrame=CFrame.new(newPart.Position)*camera.CFrame.Rotation+camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.S] then
			newPart.CFrame=CFrame.new(newPart.Position)*camera.CFrame.Rotation-camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.D] then
			newPart.CFrame=CFrame.new(newPart.Position)*camera.CFrame.Rotation+camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.A] then
			newPart.CFrame=CFrame.new(newPart.Position)*camera.CFrame.Rotation-camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.R] then
			newPart.CFrame=CFrame.new(newPart.Position)*camera.CFrame.Rotation+camera.CFrame.UpVector*speed
		end
		if input[Enum.KeyCode.F] then
			newPart.CFrame=CFrame.new(newPart.Position)*camera.CFrame.Rotation-camera.CFrame.UpVector*speed
		end
    end
end
newPart:Destroy()
camera.CameraSubject=player.Character:WaitForChild("Humanoid")