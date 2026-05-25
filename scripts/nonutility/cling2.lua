local KEYBIND=Enum.KeyCode.C

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local mouse=player:GetMouse()
local finish=false
local toggle=false
local toggled=false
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
local model
local position
while not finish do
	task.wait()
	if toggle==true then
        if toggled==true then
		    toggled=false
            model=mouse.Target
            position=root.CFrame
        end
        part.CFrame=model.CFrame
        root.CFrame=part.CFrame
        root.AssemblyLinearVelocity=model.AssemblyLinearVelocity
        root.AssemblyAngularVelocity=Vector3.new(0,50000,0)
		humanoid.PlatformStand=true
        if model and model.Position.Magnitude>800 then
            toggled=true
            toggle=false
        end
	elseif toggled==true then
        root.Anchored=true
        root.AssemblyAngularVelocity=Vector3.new(0,0,0)
        root.AssemblyLinearVelocity=Vector3.new(0,0,0)
        root.CFrame=position
        task.wait()
        task.wait()
        task.wait()
        root.CFrame=position
		toggled=false
		humanoid.PlatformStand=false
		root.Anchored=false
	end
end