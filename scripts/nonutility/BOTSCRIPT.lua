local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
local humanoid=character:WaitForChild("Humanoid")
local camera=workspace.CurrentCamera
local selectedModel
local preCFrame=CFrame.new()
local found=false

local LOWESTHEALTH=0
local USEMAXHEALTH=true
local MAXHEALTH=100
local DISTANCE=2
local TELEPORTPOINT=Vector3.new(-178,439,-404) -- (540,439,470), (132,592,-506)
local PRIORITIZEKILLS=true
local SAFEHEALTH=50

local teleporting=0

local ui
local button
local button2
local button3
local toggle
local toggle2
local label
local box1
local box2
local box3
function generateUI()
	ui=Instance.new("ScreenGui")
	ui.Parent=player.PlayerGui
	button=Instance.new("TextButton")
	button.Parent=ui
	button.Font=Enum.Font.FredokaOne
	button.Text="Stop Return"
	button.Position=UDim2.fromScale(0.8,0.8)
	button.Size=UDim2.fromScale(0.2,0.2)
	button.Visible=true
	button.TextScaled=true
	button.Transparency=0.5
	button.BackgroundColor3=Color3.new(1,1,1)
	button.Activated:Connect(function()
		found=false
	end)
	toggle=false
	button2=Instance.new("TextButton")
	button2.Parent=ui
	button2.Font=Enum.Font.FredokaOne
	button2.Text="Effeciency: OFF"
	button2.Position=UDim2.fromScale(0,0.9)
	button2.Size=UDim2.fromScale(0.2,0.1)
	button2.Visible=true
	button2.TextScaled=true
	button2.Transparency=0.5
	button2.BackgroundColor3=Color3.new(1,1,1)
	button2.Activated:Connect(function()
		if toggle==false then
			toggle=true
			button2.Text="Effeciency: ON"
		else
			toggle=false
			button2.Text="Effeciency: OFF"
		end
	end)
	toggle2=true
	button3=Instance.new("TextButton")
	button3.Parent=ui
	button3.Font=Enum.Font.FredokaOne
	button3.Text="Teleporting: ON"
	button3.Position=UDim2.fromScale(0,0.8)
	button3.Size=UDim2.fromScale(0.2,0.1)
	button3.Visible=true
	button3.TextScaled=true
	button3.Transparency=0.5
	button3.BackgroundColor3=Color3.new(1,1,1)
	button3.Activated:Connect(function()
		if toggle2==false then
			toggle2=true
			button3.Text="Teleporting: ON"
		else
			toggle2=false
			button3.Text="Teleporting: OFF"
		end
	end)
	label=Instance.new("TextLabel")
	label.Parent=ui
	label.Font=Enum.Font.FredokaOne
	label.Text="Loading..."
	label.Position=UDim2.fromScale(0.45,0)
	label.Size=UDim2.fromScale(0.1,0.05)
	label.Visible=true
	label.TextScaled=true
	label.Transparency=0.5
	label.BackgroundColor3=Color3.new(1,1,1)

	box1=Instance.new("TextLabel")
	box1.Parent=ui
	box1.Font=Enum.Font.FredokaOne
	box1.Text="0"
	box1.Position=UDim2.fromScale(0.45,0.05)
	box1.Size=UDim2.fromScale(1/30,0.05)
	box1.Visible=true
	box1.TextScaled=true
	box1.Transparency=0.5
	box1.BackgroundColor3=Color3.new(0.5,0.5,0.5)
	box2=Instance.new("TextLabel")
	box2.Parent=ui
	box2.Font=Enum.Font.FredokaOne
	box2.Text="1"
	box2.Position=UDim2.fromScale(0.45+1/30,0.05)
	box2.Size=UDim2.fromScale(1/30,0.05)
	box2.Visible=true
	box2.TextScaled=true
	box2.Transparency=0.5
	box2.BackgroundColor3=Color3.new(1,1,1)
	box3=Instance.new("TextLabel")
	box3.Parent=ui
	box3.Font=Enum.Font.FredokaOne
	box3.Text="2"
	box3.Position=UDim2.fromScale(0.45+1/15,0.05)
	box3.Size=UDim2.fromScale(1/30,0.05)
	box3.Visible=true
	box3.TextScaled=true
	box3.Transparency=0.5
	box3.BackgroundColor3=Color3.new(1,1,1)
end
generateUI()

game:GetService("RunService").RenderStepped:Connect(function()
	if teleporting~=0 then
		teleporting=0
	end
	if humanoid.Health<SAFEHEALTH and humanoid.Health>0 then
		box1.Visible=false
		teleporting=1
		box1.BackgroundColor3=Color3.new(1,1,1)
		box2.BackgroundColor3=Color3.new(0.5,0.5,0.5)
	else
		box1.Visible=true
	end
	local dist=1000000000
	if PRIORITIZEKILLS==false then
		dist=-1
	end
	selectedModel=nil
	for _,victim in ipairs(game.Players:GetPlayers()) do
		if victim.Name~=character.Name then
			local char=victim.Character
			if char then
				local root2=char:FindFirstChild("HumanoidRootPart")
				local humanoid2=char:FindFirstChild("Humanoid")
				if root2 and humanoid2 then
					if PRIORITIZEKILLS==true then
						if USEMAXHEALTH==true then
							if humanoid2.Health<dist and humanoid2.Health>LOWESTHEALTH and humanoid2.Health<MAXHEALTH then
								dist=humanoid2.Health
								selectedModel=char
							end
						else
							if humanoid2.Health<dist and humanoid2.Health>LOWESTHEALTH then
								dist=humanoid2.Health
								selectedModel=char
							end
						end
					else
						if USEMAXHEALTH==true then
							if humanoid2.Health>dist and humanoid2.Health>LOWESTHEALTH and humanoid2.Health<MAXHEALTH then
								dist=humanoid2.Health
								selectedModel=char
							end
						else
							if humanoid2.Health>dist and humanoid2.Health>LOWESTHEALTH then
								dist=humanoid2.Health
								selectedModel=char
							end
						end
					end
				end
			end
		end
	end
	if toggle2==false then
		selectedModel=nil
	end
	if teleporting==0 then
		if character and selectedModel then
			if character:FindFirstChild("HumanoidRootPart") and selectedModel:FindFirstChild("HumanoidRootPart") then
				if found==false then
					found=true
					preCFrame=character.HumanoidRootPart.CFrame
				end
				character.HumanoidRootPart.CFrame=selectedModel.HumanoidRootPart.CFrame-(selectedModel.HumanoidRootPart.CFrame.LookVector*DISTANCE)
				character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero
			end
		elseif found==true then
			button.Visible=true
			character.HumanoidRootPart.CFrame=preCFrame
			character.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero
		elseif found==false then
			button.Visible=false
		end
	elseif teleporting==1 then
		found=true
		character.HumanoidRootPart.CFrame=CFrame.new(TELEPORTPOINT)
		button.Visible=false
	end

	if toggle==true then
		local count=1000000
		local vict=nil
		for _,victim in ipairs(game.Players:GetPlayers()) do
			if victim.Name~=character.Name then
				local char=victim.Character
				if char then
					local humRoot=char:FindFirstChild("HumanoidRootPart")
					local humAnoid=char:FindFirstChild("Humanoid")
					if humRoot and humAnoid then
						if humAnoid.Health>0 and (root.Position-humRoot.Position).Magnitude<count then
							count=(root.Position-humRoot.Position).Magnitude
							vict=humRoot
						end
					end
				end
			end
		end
		local cframe=CFrame.lookAt(vict.Position,root.Position)
		humanoid:MoveTo(cframe.LookVector*100000000)
	end

	local count2=1000000000
	if PRIORITIZEKILLS==false then
		count2=-1
	end
	local humRoot2=nil
	for _,victim in ipairs(game.Players:GetPlayers()) do
		if victim.Name~=character.Name then
			local char=victim.Character
			if char then
				local humAnoid=char:FindFirstChild("Humanoid")
				local humRoot=char:FindFirstChild("HumanoidRootPart")
				if humAnoid and humRoot then
					if PRIORITIZEKILLS==true then
						if humAnoid.Health>LOWESTHEALTH and humAnoid.Health<count2 then
							count2=humAnoid.Health
							humRoot2=humRoot
						end
					else
						if humAnoid.Health<MAXHEALTH and humAnoid.Health>count2 then
							count2=humAnoid.Health
							humRoot2=humRoot
						end
					end
				end
			end
		end
	end
	if count2~=1000000000 and humRoot2 then
		label.Text=math.round(count2*10)/10
		if count2<MAXHEALTH*2 then
			if count2<=MAXHEALTH then
				label.BackgroundColor3=Color3.new(1,0,0)
			else
				label.BackgroundColor3=Color3.new(1,(count2-MAXHEALTH)/MAXHEALTH,(count2-MAXHEALTH)/MAXHEALTH)
			end
		else
			label.BackgroundColor3=Color3.new(1,1,1)
		end
	else
		label.Text="Loaded"
	end
end)
task.wait(2)
player.CharacterAdded:Connect(function(chr)
	character=chr
    humanoid=chr:WaitForChild("Humanoid")
	generateUI()
end)