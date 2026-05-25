local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")

local healthfactor=2

local blockers={"Prey's Peril"}
local aggressors={"Flowing Water","Lethal Whirlwind Stream","Hunter's Grasp","The Final Hunt","Water Stream Cutting Fist","Rock Splitting Fist"}

local highlight=Instance.new("Highlight")
highlight.Parent=character
highlight.FillTransparency=1
highlight.OutlineTransparency=0
highlight.Enabled=true
function attack()
	for _,i in ipairs(aggressors) do
		if player.Backpack:FindFirstChild(i) then
			humanoid:EquipTool(player.Backpack:FindFirstChild(i))
			task.wait()
		end
	end
	humanoid:UnequipTools()
end
function defend()
	for _,i in ipairs(blockers) do
		if player.Backpack:FindFirstChild(i) then
			humanoid:EquipTool(player.Backpack:FindFirstChild(i))
			task.wait()
		end
	end
	humanoid:UnequipTools()
end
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
function flee(dist)
	local p
	local dist2=dist
	for _,i in ipairs(game.Players:GetPlayers()) do
		local r=getRoot(i.Name)
		if r and i.Name~=player.Name then
			if (root.Position-r.Position).Magnitude<dist2 then
				dist2=(root.Position-r.Position).Magnitude
				p=r
			end
		end
	end
	if p then
		highlight.Adornee=p.Parent
		print("Fleeing from "..p.Parent.Name)
		highlight.OutlineColor=Color3.fromRGB(255,0,0)
		humanoid:MoveTo(dist*(root.Position-p.Position).Unit+p.Position)
	else
		highlight.Adornee=nil
	end
end
local stage=1
local delaythread
game:GetService("UserInputService").InputBegan:Connect(function(inp) 
	if inp.UserInputType==Enum.UserInputType.Keyboard then
		if inp.KeyCode==Enum.KeyCode.C then
			stage=0
			task.cancel(delaythread)
		end
	end
end)
humanoid.Died:Connect(function()
	stage=0
end)
while humanoid.Health>0 do
	-- Stage 1: ASSESS

	stage=1
	highlight.Adornee=character
	local players={}
	while stage==1 and stage~=0 do
		local done=false
		players={}
		for _,i in ipairs(game.Players:GetPlayers()) do
			if getRoot(i.Name) then
				players[i.Name]=getRoot(i.Name).Parent.Humanoid.Health
			end
		end
		delaythread=task.delay(5,function() done=true end)
		while not done and stage~=0 do
			flee(32)
			highlight.OutlineColor=Color3.fromRGB(255,255,255)
			for _,i in ipairs(game.Players:GetPlayers()) do
				if players[i.Name] then
					if i.Name~=player.Name and getRoot(i.Name) then
						if players[i.Name]>=getRoot(i.Name).Parent.Humanoid.Health then continue end
					end
				end
				players[i.Name]=nil
			end
            humanoid.WalkSpeed=24	
			task.wait()
		end
		stage=2
	end

	-- Stage 2: SELECT

	local bestdist=math.huge
	local selection
	for i,_ in pairs(players) do
		local r=getRoot(i)
		if r then
			if humanoid.Health*healthfactor>=r.Parent.Humanoid.Health and (root.Position-r.Position).Magnitude*(math.pow(r.Parent.Humanoid.Health/100,-0.5))<bestdist then
				bestdist=(root.Position-r.Position).Magnitude*(math.pow(r.Parent.Humanoid.Health/r.Parent.Humanoid.MaxHealth,-0.5))
				selection=r
			end
		end
	end
	if not selection then continue end
	stage=3
	highlight.Adornee=selection.Parent

	-- Stage 3: FIGHT

	local fighting=true
	while fighting and stage~=0 do
        humanoid.WalkSpeed=24
		humanoid:MoveTo(selection.Position)
		if (root.Position-selection.Position).Magnitude<8 then
			if selection.AssemblyLinearVelocity.Magnitude>12 then
				highlight.OutlineColor=Color3.fromRGB(0,0,255)
				defend()
			else
				attack()
				highlight.OutlineColor=Color3.fromRGB(0,255,0)
			end
		else
			highlight.OutlineColor=Color3.fromRGB(0,255,255)
		end
		if humanoid.Health*healthfactor<selection.Parent.Humanoid.Health or selection.Parent.Humanoid.Health<=0 then fighting=false end
		task.wait()
	end

	-- Stage 4: FLEE

	highlight.OutlineColor=Color3.fromRGB(255,0,0)
	while selection.Parent.Humanoid.Health>0 and (root.Position-selection.Position).Magnitude<60 and stage~=0 do
        humanoid.WalkSpeed=24
        flee(80)
    end
end
highlight:Destroy()