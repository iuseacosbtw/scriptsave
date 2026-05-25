local OMNIPOSITIONS=4
local OMNIRADIUS=3

local captureCFrame=CFrame.new()
local currentPosition=1
local positions={}
local max=16
local offset=0
local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local camera=workspace.CurrentCamera
local mouse=player:GetMouse()
local tool=Instance.new("Tool")
local part=Instance.new("Part")
local handle=Instance.new("Part")
handle.Parent=tool
handle.Massless=true
handle.Transparency=1
handle.Size=Vector3.new(0.01,0.01,0.01)
handle.Name="Handle"
local toggle=false
local realToggle=false
part.Parent=workspace
part.Transparency=1
part.Anchored=true
part.CanCollide=false
part.Material=Enum.Material.Neon
part.Color=Color3.new(1,1,0)
part.Size=Vector3.new(2*max,0.5,0.5)
tool.Name="Serious Side Hops"
tool.Parent=player.Backpack
local ui=Instance.new("ScreenGui")
ui.Parent=player.PlayerGui
local box=Instance.new("TextBox")
box.Parent=ui
box.TextScaled=true
box.Font=Enum.Font.FredokaOne
box.PlaceholderText="Seriousness"
box.Text=max
box.BackgroundTransparency=0.5
box.Position=UDim2.fromScale(0,0.45)
box.Size=UDim2.fromScale(0.1,0.1)
box.Visible=false
tool.Equipped:Connect(function()
	box.Visible=true
end)
tool.Unequipped:Connect(function()
	box.Visible=false
end)
tool.Activated:Connect(function()
	if toggle==false then
		toggle=true
	else
		toggle=false
	end
	realToggle=true
end)
box.Focused:Connect(function()
	part.Transparency=0.5
end)
box.FocusLost:Connect(function()
	part.Transparency=1
	if not tonumber(box.Text) then
		box.Text=16
		max=16
		part.Size=Vector3.new(32,0.5,0.5)
	end
end)
box:GetPropertyChangedSignal("Text"):Connect(function()
	if tonumber(box.Text) then
		max=tonumber(box.Text)
		part.Size=Vector3.new(2*max,0.5,0.5)
	end
end)

local realToggle2=false
local tool2=Instance.new("Tool")
local part2=nil
local handle2=Instance.new("Part")
handle2.Parent=tool2
handle2.Massless=true
handle2.Transparency=1
handle2.Size=Vector3.new(0.01,0.01,0.01)
handle2.Name="Handle"
local toggle2=false
local equipped=false
tool2.Name="Omni-Directional Death Glare"
tool2.Parent=player.Backpack
tool2.Activated:Connect(function()
	if toggle2==false then
		toggle2=true
	else
		toggle2=false
	end
	realToggle2=true
end)
mouse.Button2Down:Connect(function()
	if equipped then
		part2=mouse.Target
		if mouse.Target then
			print("Selected target: "..mouse.Target.Name)
		else
			print("No target!")
		end
	end
end)
local box2=Instance.new("TextBox")
box2.Parent=ui
box2.TextScaled=true
box2.Font=Enum.Font.FredokaOne
box2.PlaceholderText="Positions"
box2.Text=OMNIPOSITIONS
box2.BackgroundTransparency=0.5
box2.Position=UDim2.fromScale(0,0.4)
box2.Size=UDim2.fromScale(0.1,0.1)
box2.Visible=false
box2.FocusLost:Connect(function(entered)
	if entered and tonumber(box2.Text) then
		OMNIPOSITIONS=tonumber(box2.Text)
	end
	positions={}
	for i=1,OMNIPOSITIONS do
		table.insert(positions,Vector3.new(math.random()*2-1,math.random()*2-1,math.random()*2-1).Unit*OMNIRADIUS)
	end
end)
local box3=Instance.new("TextBox")
box3.Parent=ui
box3.TextScaled=true
box3.Font=Enum.Font.FredokaOne
box3.PlaceholderText="Distance"
box3.Text=OMNIRADIUS
box3.BackgroundTransparency=0.5
box3.Position=UDim2.fromScale(0,0.5)
box3.Size=UDim2.fromScale(0.1,0.1)
box3.Visible=false
box3.FocusLost:Connect(function(entered)
	if entered and tonumber(box3.Text) then
		OMNIRADIUS=tonumber(box3.Text)
	end
	positions={}
	for i=1,OMNIPOSITIONS do
		table.insert(positions,Vector3.new(math.random()*2-1,math.random()*2-1,math.random()*2-1).Unit*OMNIRADIUS)
	end
end)
tool2.Equipped:Connect(function()
	equipped=true
	box2.Visible=true
	box3.Visible=true
end)
tool2.Unequipped:Connect(function()
	equipped=false
	box2.Visible=false
	box3.Visible=false
end)

local positionOn=0
game:GetService("RunService").RenderStepped:Connect(function(delta)
	if toggle==true then
		if realToggle==true then
			realToggle=false
		end
		camera.CameraSubject=part
		offset=math.random(-max*10,max*10)/10
        if positionOn==0 then
            root.CFrame=CFrame.new((part.CFrame+(part.CFrame.RightVector*offset)+(humanoid.MoveDirection*delta*50)).Position)*CFrame.lookAt(Vector3.zero, Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z).Unit)
            part.CFrame=root.CFrame-(root.CFrame.RightVector*offset)
        else
            root.CFrame=CFrame.new((part.CFrame+(humanoid.MoveDirection*delta*50)).Position)*CFrame.lookAt(Vector3.zero, Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z).Unit)
            part.CFrame=root.CFrame
        end
        positionOn=positionOn+1
        if positionOn>=1 then -- ADJUST THIS TO INCREASE THE AMOUNT THAT YOU ACTUALLY HIT! :) -----------------------------------
            positionOn=0
        end
	else
		if realToggle==true then
			realToggle=false
			camera.CameraSubject=humanoid
			root.CFrame=part.CFrame
		end
		part.CFrame=root.CFrame
	end
	if toggle2==true then
		if realToggle2==true then
			realToggle2=false
			captureCFrame=root.CFrame
			positions={}
			for i=1,OMNIPOSITIONS do
				table.insert(positions,Vector3.new(math.random()*2-1,math.random()*2-1,math.random()*2-1).Unit*OMNIRADIUS)
			end
		end
		root.AssemblyLinearVelocity=Vector3.new(0,0,0)
		camera.CameraSubject=part2
		currentPosition=currentPosition+1
		if currentPosition>OMNIPOSITIONS then
			currentPosition=1
		end
		
		root.CFrame=CFrame.new(part2.Position+positions[currentPosition],part2.Position)
	elseif realToggle2==true then
		realToggle2=false
		root.CFrame=captureCFrame
		root.Anchored=false
		camera.CameraSubject=humanoid
	end
end)
humanoid.Died:Wait()
part:Destroy()
error("SIDE HOP SCRIPT HAS FINISHED: PLAYER HAS DIED")