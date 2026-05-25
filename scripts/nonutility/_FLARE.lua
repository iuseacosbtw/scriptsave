local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid") :: Humanoid
local root=character:WaitForChild("HumanoidRootPart") :: Part

local delay=0.2

function getRoot(name)
	if name then
		if game.Players:FindFirstChild(name) then
			if game.Players:FindFirstChild(name).Character then
				local c=game.Players:FindFirstChild(name).Character
				if c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildWhichIsA("Humanoid") then
					if c.Humanoid.Health>0 then return c.HumanoidRootPart end
				end
			end
		end
	end
end
function getNearest()
	local bestdist=math.huge
	local bestplayer=nil
	for _,i in ipairs(game.Players:GetPlayers()) do
		local r=getRoot(i.Name)
		if r and player.Name~=i.Name then
			if (r.Position-root.Position).Magnitude<bestdist then
				bestdist=(r.Position-root.Position).Magnitude
				bestplayer=r
			end
		end
	end
	return bestplayer :: Part?
end
function getTool(name)
	if name then
		return character:FindFirstChild(name) :: Tool?
			or player.Backpack:FindFirstChild(name) :: Tool?
	end
end

humanoid.Died:Connect(function()
	--print(root.Position)
end)
local flow=getTool("Flowing Water")
local lethal=getTool("Lethal Whirlwind Stream")
local prey=getTool("Prey's Peril")
local hunt=getTool("Hunter's Grasp")

if flow and lethal and prey and hunt then
	flow.Equipped:Connect(function()
		task.wait(0.1)
		task.wait(delay)
		root.AssemblyLinearVelocity+=root.CFrame.LookVector*200+root.CFrame.UpVector*30
	end)
	lethal.Equipped:Connect(function()
		task.wait(0.8)
		task.wait(delay)
		local r=getNearest()
		if r then
			local yes=false
			for _,i in ipairs(r.Parent.Humanoid.Animator:GetPlayingAnimationTracks()) do
				if i.Animation.AnimationId=="rbxassetid://12295806041" then
					yes=true
					break
				end
			end
			if yes then
				local pos=root.CFrame
				local tim=Instance.new("NumberValue")
				tim.Value=0
				game.TweenService:Create(
					tim,
					TweenInfo.new(
						0.8,
						Enum.EasingStyle.Linear,
						Enum.EasingDirection.In
					),
					{Value=10}
				):Play()
				while tim.Value==0 do task.wait() end
				while tim.Value<10 do
					root.CFrame=CFrame.new(
						Vector3.new(
							pos.X+4*tim.Value*math.cos(2*tim.Value),
							pos.Y+5*tim.Value,
							pos.Z+4*tim.Value*math.sin(2*tim.Value)
						),
						Vector3.new(pos.X,root.Position.Y,pos.Z)
					)
					task.wait()
				end
				tim:Destroy()
				root.CFrame=pos+Vector3.new(0,60,0)
				task.wait()
				root.Anchored=true
				task.wait(0.2)
				root.Anchored=false
				root.CFrame=pos+Vector3.new(0,60,0)
				root.AssemblyLinearVelocity=Vector3.zero
			end
		end
	end)
	prey.Equipped:Connect(function()
		task.wait(delay)
		task.wait(0.1)
		local yes=false
		for _,i in ipairs(humanoid.Animator:GetPlayingAnimationTracks()) do
			if i.Animation.AnimationId=="rbxassetid://12351854556" then
				yes=true
				break
			end
		end
		if yes then
			local pos=root.CFrame
			local tim=Instance.new("NumberValue")
			tim.Value=5
			game.TweenService:Create(
				tim,
				TweenInfo.new(
					1,
					Enum.EasingStyle.Linear,
					Enum.EasingDirection.In
				),
				{Value=0}
			):Play()
			while tim.Value>0 do
				root.CFrame=CFrame.new(
					Vector3.new(
						math.random(-100,100),
						math.random(0,100),
						math.random(-100,100)
					).Unit*tim.Value+pos.Position
				)*pos.Rotation
				root.AssemblyLinearVelocity=Vector3.zero
				task.wait()
			end
			tim:Destroy()
			root.CFrame=pos
		end
	end)
	hunt.Equipped:Connect(function()
		task.wait(delay)
        root.Anchored=true
		task.wait(1.5)
		local r=getNearest()
		if r then
			local yes=false
			for _,i in ipairs(r.Parent.Humanoid.Animator:GetPlayingAnimationTracks()) do
				if i.Animation.AnimationId=="rbxassetid://10471478869" then
					yes=true
					break
				end
			end
			if yes then
				root.CFrame=CFrame.new(root.Position+root.CFrame.LookVector*110,root.Position)
				root.AssemblyLinearVelocity=root.CFrame.LookVector*200+root.CFrame.UpVector*40
			end
		end
        root.Anchored=false
	end)
	humanoid.Animator.AnimationPlayed:Connect(function(a)
		if a.Animation.AnimationId=="rbxassetid://13813955149" then
			local trash
            local best=math.huge
            task.wait(delay)
            while not trash do
                for _,i in ipairs(workspace.Thrown:GetChildren()) do
                    if i.Name=="Trash Can" then
                        if (i.Position-root.Position).Magnitude<best then
                            trash=i
                            best=(i.Position-root.Position).Magnitude
                        end
                    end
                end
                task.wait()
            end
			local cling=true
			task.delay(1,function() cling=false end)
			while cling do
                root.CFrame=trash.CFrame
                task.wait()
            end
		end
	end)
else
	print("You're not using hero hunter")
end
local mouse=player:GetMouse()
--[[local co=mouse.Button1Down:Connect(function()
	print(mouse.Target:GetFullName())
end)]]
--workspace.Live["Weakest Dummy"].Humanoid
--[[local co=humanoid.Animator.AnimationPlayed:Connect(function(a)
	print(a.Animation.AnimationId)
end)
while humanoid.Health>0 do
	task.wait()
end
co:Disconnect()]]