local KEYBIND=nil
local KEYBIND2=Enum.KeyCode.V

local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")
local highlight=Instance.new("Highlight")
highlight.Parent=character
highlight.OutlineTransparency=0
highlight.OutlineColor=Color3.new(255,255,255)
highlight.Enabled=false

local mouse=player:GetMouse()

local model
local position

game:GetService("UserInputService").InputBegan:Connect(function(inp) 
	if inp.UserInputType==Enum.UserInputType.Keyboard then
		if inp.KeyCode==KEYBIND then
			if toggle==true then
				toggle=false
				highlight.Enabled=false
			else
				toggle=true
				local bestdist=math.huge
				for _,i in ipairs(game.Players:GetPlayers()) do
					local r=getRoot(i.Name)
					if r and i.Name~=player.Name then
						if (r.Position-mouse.Hit.Position).Magnitude<bestdist then
							bestdist=(r.Position-mouse.Hit.Position).Magnitude
							model=r
						end
					end
				end
				highlight.Enabled=true
				highlight.Adornee=model.Parent
			end
		elseif inp.KeyCode==KEYBIND2 then
			if toggle2==true then
				toggle2=false
				root.CFrame=position
                root.AssemblyLinearVelocity=Vector3.zero
			else
				toggle2=true
				position=root.CFrame
                root.CFrame=CFrame.new(-64.5,43,20333.5)--CFrame.new(1050,150,23000)
			end
		end
	end
end)
function getRoot(name)
	if game.Players:FindFirstChild(name) then
		if game.Players:FindFirstChild(name).Character then
			local c=game.Players:FindFirstChild(name).Character
			if c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildWhichIsA("Humanoid") then
				if c.Humanoid.Health>0 then return c.HumanoidRootPart end
			end
		end
	end
end
-- 'Trash Can' will be parented to the player
-- Check workspace.Map.Trash.Trashcan.Trashcan's transparency/cancollide to see
while humanoid.Health>0 do
	task.wait()
    root.AssemblyAngularVelocity=Vector3.zero
	if toggle2==true then
       -- root.AssemblyLinearVelocity=Vector3.zero
       --root.CFrame=CFrame.new(1050,150,23000)
		--root.CFrame=CFrame.new(Vector3.new(1000000,workspace.FallenPartsDestroyHeight+1024,1000000),Vector3.new(1000000,workspace.FallenPartsDestroyHeight,1000000))
	elseif toggle==true then
		root.CFrame=model.CFrame+model.AssemblyLinearVelocity/8-model.CFrame.LookVector*2
	end
end