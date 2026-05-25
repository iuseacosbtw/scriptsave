local KEYBIND=Enum.KeyCode.C

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local camera=workspace.CurrentCamera
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local mouse=player:GetMouse()
local finish=false
local toggle=false
local toggled=false
local part=Instance.new("Part")
local campart=Instance.new("Part")
part.Parent=workspace
part.CanCollide=false
part.Anchored=true
part.CFrame=root.CFrame
part.Transparency=1
campart.Parent=workspace
campart.CanCollide=false
campart.Anchored=true
campart.CFrame=root.CFrame
campart.Transparency=1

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
local model=root
local targetpos=Vector3.new(0,0,0)
local playerlist
local valu=1
local minivalu=0
while not finish do
	task.wait()
	if toggle==true then
        playerlist=game.Players:GetPlayers()
        if not playerlist[valu] then
            valu+=1
        elseif not playerlist[valu].Character then
            valu+=1
        elseif not playerlist[valu].Character:FindFirstChild("HumanoidRootPart") then
            valu+=1
        elseif playerlist[valu].Character.HumanoidRootPart.AssemblyLinearVelocity.Magnitude>10 then
            valu+=1
        elseif playerlist[valu].Name==player.Name then
            valu+=1
        elseif not playerlist[valu].Character:FindFirstChild("Humanoid") then
            valu+=1
        elseif playerlist[valu].Character.Humanoid.Health<=0 then
            valu+=1
        else
            model=playerlist[valu].Character.HumanoidRootPart
        end
        if valu>#playerlist then valu=1 end
        if toggled==true then
		    toggled=false
            targetpos=mouse.Hit
            position=root.CFrame
            campart.CFrame=targetpos
        end
        --camera.CameraSubject=campart
        part.CFrame=model.CFrame
        root.CFrame=part.CFrame
        root.AssemblyLinearVelocity=(targetpos.Position-root.Position).Unit*1000
        --root.AssemblyAngularVelocity=Vector3.new(0,10000,0)
		humanoid.PlatformStand=true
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
        --camera.CameraSubject=humanoid
	end
end
camera.CameraSubject=game.Players.LocalPlayer.Character:WaitForChild("Humanoid")