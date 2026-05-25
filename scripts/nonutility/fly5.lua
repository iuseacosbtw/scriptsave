local KEYBIND=Enum.KeyCode.C
local DELAY=0.01

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local camera=workspace.CurrentCamera
local finish=false
local toggle=false
local toggled=false
local speed=5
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

player.CharacterRemoving:Connect(function()
	finish=true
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
local posi
local posi2
local tween=game:GetService("TweenService")
local tim
while not finish do
	if toggle==true then
		if toggled==true then
			posi=root.CFrame
			toggled=false
		end
        for _, track in humanoid:GetPlayingAnimationTracks() do
            track:Stop()
        end
		root.Anchored=true
		root.CFrame=CFrame.new(root.Position)*camera.CFrame.Rotation
		humanoid.PlatformStand=true
		if input[Enum.KeyCode.W] then
			root.CFrame=CFrame.new(root.Position)*camera.CFrame.Rotation+camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.S] then
			root.CFrame=CFrame.new(root.Position)*camera.CFrame.Rotation-camera.CFrame.LookVector*speed
		end
		if input[Enum.KeyCode.D] then
			root.CFrame=CFrame.new(root.Position)*camera.CFrame.Rotation+camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.A] then
			root.CFrame=CFrame.new(root.Position)*camera.CFrame.Rotation-camera.CFrame.RightVector*speed
		end
		if input[Enum.KeyCode.R] then
			root.CFrame=CFrame.new(root.Position)*camera.CFrame.Rotation+camera.CFrame.UpVector*speed
		end
		if input[Enum.KeyCode.F] then
			root.CFrame=CFrame.new(root.Position)*camera.CFrame.Rotation-camera.CFrame.UpVector*speed
		end
	elseif toggled==true then
		toggled=false
		humanoid.PlatformStand=false
		root.Anchored=false
		posi2=root.CFrame
		root.CFrame=posi
		root.Anchored=false
		task.wait()
		tim=tween:Create(
			root,
			TweenInfo.new(
				DELAY*(posi.Position-posi2.Position).Magnitude,
				Enum.EasingStyle.Sine,
				Enum.EasingDirection.InOut
			),
			{CFrame=posi2}
		)
        tim:Play()
        local don=false
        tim.Completed:Connect(function() don=true end)
        while not don and not toggled do
            for _, track in humanoid:GetPlayingAnimationTracks() do
                track:Stop()
            end
            root.AssemblyLinearVelocity=Vector3.zero
            task.wait()
        end
        if toggled then tim:Cancel() end
	end
	task.wait()
end