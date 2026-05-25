--Antivoid
local size=5
local ski=workspace:FindFirstChild("skideath")
local skar=Instance.new("BoolValue")
skar.Parent=workspace
skar.Name="skideath"
skar.Value=false
if ski then
	skar:Destroy()
	ski.Value=false
end
while true do
	if workspace:FindFirstChild("voidboy") then
		workspace.voidboy:Destroy()
	else
		break
	end
end
local void=Instance.new("Part")
void.Parent=workspace
void.Anchored=true
void.CFrame=CFrame.new(0,-9,0)
void.Name="voidboy"
void.Size=Vector3.new(10000000,1,10000000)
void.Transparency=0.8
local click=Instance.new("ClickDetector")
click.Parent=void
click.MaxActivationDistance=1000000
click.MouseClick:Connect(function()
	void.CanCollide=false
	void.Transparency=1
	wait(1)
	void.CanCollide=true
	void.Transparency=0.8
end)
--Speed and jump
while true do
	if game.Players.BHY94.PlayerGui:FindFirstChild("guiboy") then
		game.Players.BHY94.PlayerGui.guiboy:Destroy()
	else
		break
	end
end
local gui=Instance.new("ScreenGui")
gui.Name="guiboy"
gui.Parent=game.Players.BHY94.PlayerGui
local frame=Instance.new("TextBox")
frame.Parent=gui
frame.Size=UDim2.new(0.2,0,0.1,0)
frame.Position=UDim2.new(0.8,0,0.7,0)
frame.TextScaled=true
frame.Text=100
local frame2=Instance.new("TextBox")
frame2.Parent=gui
frame2.Size=UDim2.new(0.2,0,0.1,0)
frame2.Position=UDim2.new(0.8,0,0.8,0)
frame2.TextScaled=true
frame2.Text=150
local frame6=Instance.new("TextLabel")
frame6.Parent=gui
frame6.Size=UDim2.new(0.2,0,0.05,0)
frame6.Position=UDim2.new(0.8,0,0.65,0)
frame6.TextScaled=true
frame6.Text="Glove scaling disabled"
local frame3=Instance.new("TextButton")
frame3.Parent=gui
frame3.Size=UDim2.new(0.1,0,0.1,0)
frame3.Position=UDim2.new(0.7,0,0.8,0)
frame3.TextScaled=true
frame3.Text="Obvious"
frame3.MouseButton1Up:Connect(function()
	frame.Text=100
	frame2.Text=150
end)
local frame4=Instance.new("TextButton")
frame4.Parent=gui
frame4.Size=UDim2.new(0.1,0,0.1,0)
frame4.Position=UDim2.new(0.7,0,0.7,0)
frame4.TextScaled=true
frame4.Text="Default"
frame4.MouseButton1Up:Connect(function()
	frame.Text=16
	frame2.Text=50
end)
local frame5=Instance.new("TextButton")
frame5.Parent=gui
frame5.Size=UDim2.new(0.05,0,0.2,0)
frame5.Position=UDim2.new(0.65,0,0.7,0)
frame5.TextScaled=true
frame5.Text="Not Obvious"
frame5.MouseButton1Up:Connect(function()
	frame.Text=24
	frame2.Text=60
end)
local frame7=Instance.new("TextButton")
local mouse=game.Players.BHY94:GetMouse()
local toggle7=false
frame7.Parent=gui
frame7.Size=UDim2.new(0.15,0,0.05,0)
frame7.Position=UDim2.new(0.65,0,0.65,0)
frame7.TextScaled=true
frame7.Text="CtT Off"
frame7.MouseButton1Up:Connect(function()
	if toggle7==false then
		toggle7=true
		frame7.Text="CtT On"
	else
		toggle7=false
		frame7.Text="CtT Off"
	end
end)
mouse.Button1Down:Connect(function()
	if toggle7==true then
		local position=mouse.Hit.p
		workspace.BHY94.HumanoidRootPart.CFrame=CFrame.new(position)
	end
end)
local frame8=Instance.new("TextButton")
local toggle8=false
frame8.Parent=gui
frame8.Size=UDim2.new(0.15,0,0.05,0)
frame8.Position=UDim2.new(0.65,0,0.6,0)
frame8.TextScaled=true
frame8.Text="Randomizer Off"
frame8.MouseButton1Up:Connect(function()
	if toggle8==false then
		toggle8=true
		frame8.Text="Randomizer On"
	else
		toggle8=false
		frame8.Text="Randomizer Off"
	end
end)
local frame9=Instance.new("TextButton")
frame9.Parent=gui
frame9.Size=UDim2.new(0.2,0,0.05,0)
frame9.Position=UDim2.new(0.8,0,0.6,0)
frame9.TextScaled=true
frame9.Text="No Player"
frame9.MouseButton1Up:Connect(function()
	local result="BHY94"
	local resultNumber=10000
	local tchar=nil
	local troot=nil
	local tpos=nil
	local dist=0
	for _,targetPlayer in ipairs(game.Players:GetChildren()) do
		if not (targetPlayer.Name=="BHY94") then
			tchar=workspace:WaitForChild(targetPlayer.Name)
			troot=tchar:WaitForChild("HumanoidRootPart")
			tpos=troot.Position
			dist=(tpos-workspace.BHY94.HumanoidRootPart.Position).Magnitude
			print(tostring(dist))
			print(tostring(resultNumber))
			if dist<resultNumber then
				resultNumber=dist
				result=targetPlayer.Name
			end
		end
	end
	frame9.Text=result
end)

print("Preparing...")
wait(0.5)
workspace.skideath.Value=true

function split(text)
	local words={}
	for word in string.gmatch(text,"%S+") do
		table.insert(words,word)
	end
	return words
end
game.Players.BHY94.Chatted:Connect(function(msg)
    local cmds=split(msg)
	if string.lower(cmds[1])=="/run" then
        loadstring(cmds[2])()
    end
end)

print("Gui fully loaded.")
while true do
	if workspace.skideath.Value==true then
		if toggle8==true then
			if game.Players:FindFirstChild("BHY94") and game.Players:FindFirstChild(frame9.Text) then
				local player=game.Players.LocalPlayer
				local char=game.Players:WaitForChild(frame9.Text).Character
				local root=char:FindFirstChild("HumanoidRootPart")

				if root then
					local pos=root.Position
					local behind = (pos-player.Character.HumanoidRootPart.Position).unit*-3
					local new=pos+behind
					player.Character.HumanoidRootPart.CFrame=CFrame.new(new,pos)
				end
			end
		end
		workspace.BHY94:WaitForChild("Humanoid")
		if workspace.BHY94.Humanoid.Health<100 then
			if workspace.BHY94.Humanoid.Health==0 then
				workspace.BHY94.PrimaryPart.CFrame=CFrame.new(0,0,0)
			end
			workspace.BHY94.Humanoid.Health=100
		end
		workspace.BHY94.Humanoid.WalkSpeed=frame.Text
		workspace.BHY94.Humanoid.JumpPower=frame2.Text
	else
		print("Reloading gui...")
		toggle7=false
		break
	end
	wait(0.01)
end