local KEYBIND=Enum.KeyCode.C
local DIAMONDS=false

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local mouse=player:GetMouse()
local finish=false
local toggle=false
local toggled=false
function getRoot2(name)
	if name then
		if game.Players:FindFirstChild(name) then
			if game.Players:FindFirstChild(name).Character then
                if not game.Players[name].Backpack:FindFirstChild("Spectator") and not game.Players[name].Character:FindFirstChild("Spectator") then
                    local c=game.Players:FindFirstChild(name).Character
                    if c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildWhichIsA("Humanoid") then
                        if c:FindFirstChildWhichIsA("Humanoid").Health>0 and c.HumanoidRootPart.Position.Y>-8 and c.HumanoidRootPart.Position.Y<300 and c.HumanoidRootPart.AssemblyLinearVelocity.Magnitude<32 then
                            if DIAMONDS then if c.HumanoidRootPart.AssemblyLinearVelocity.Magnitude>0 then return c.HumanoidRootPart end
                            else return c.HumanoidRootPart end
                        end
                    end
                end
			end
		end
	end
    return nil
end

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
local model=nil
while not finish do
	task.wait()
	if toggle==true then
        if toggled==true then
		    toggled=false
            position=root.CFrame
        end
        local best=0
        model=nil
        for _,i in ipairs(game.Players:GetPlayers()) do
            local r=getRoot2(i.Name)
            if r and i.Name~=player.Name and r.Position.Magnitude>best then
                model=r
                best=r.Position.Magnitude
            end
        end
        if model then
            root.Anchored=false
            local cf=CFrame.new(model.Position+model.AssemblyLinearVelocity/12,(model.Position+model.AssemblyLinearVelocity/12)*2)
            root.CFrame=cf-cf.LookVector*4-cf.RightVector
            root.AssemblyLinearVelocity=model.AssemblyLinearVelocity
            humanoid.PlatformStand=true
        else
            root.Anchored=true
        end
	elseif toggled==true then
        root.Anchored=true
        root.AssemblyAngularVelocity=Vector3.new(0,0,0)
        root.AssemblyLinearVelocity=Vector3.new(0,0,0)
        root.CFrame=position
        task.wait()
        root.CFrame=position
		toggled=false
		humanoid.PlatformStand=false
		root.Anchored=false
	end
    if root.Position.Y<-10 then
        root.CFrame=CFrame.new(0,20,0)
    end
end