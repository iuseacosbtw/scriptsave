local LAG=100

local ready=false
local t=game:GetService("TweenService")
local info=TweenInfo.new(1,Enum.EasingStyle.Linear,Enum.EasingDirection.In)
local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild("HumanoidRootPart")
--[[local light=Instance.new("PointLight")
light.Name="ijjioawjdioajiodjiow200"
light.Parent=root
light.Brightness=math.huge
light.Range=60]]
local count=0
local baseDecal=Instance.new("Decal")
baseDecal.Texture="rbxassetid://106648194515009"
baseDecal.ZIndex=2
function grid(part)
	if part:IsA("BasePart") then
		for _,badDecal in ipairs(part:GetChildren()) do
			if badDecal:IsA("Decal") then
				badDecal:Destroy()
			end
		end
		for _,face in ipairs(Enum.NormalId:GetEnumItems()) do
			local decal=baseDecal:Clone()
			decal.Face=face
			decal.Parent=part
			decal.Transparency=part.Transparency
			if part.CanCollide==true then
				decal.Color3=Color3.new(0,1,0)
			else
				decal.Color3=Color3.new(1,0,0)
			end
		end
		part.Transparency=1
	end
end
function darken()
	game.Lighting.ClockTime=0
	game.Lighting.Atmosphere.Density=0
	game.Lighting.Atmosphere.Haze=0
end
function high(model)
	if not model:FindFirstChild("oajdowodoawow209e902qe902") then
		local highlight=Instance.new("Highlight")
		highlight.Name="oajdowodoawow209e902qe902"
		highlight.FillTransparency=0.5
		highlight.FillColor=Color3.new(1,1,0)
		highlight.OutlineColor=Color3.new(1,1,0)
		highlight.Parent=model
		highlight.Adornee=model
	end
end
workspace.DescendantAdded:Connect(function(newPart)
	grid(newPart)
end)
game.Players.PlayerAdded:Connect(function(pler)
	pler.CharacterAdded:Connect(function(char)
		high(char)
	end)
end)
local sound1=Instance.new("Sound")
sound1.Parent=workspace
sound1.Volume=1
sound1.SoundId="rbxassetid://9126102254"
sound1.Playing=true
sound1.Ended:Connect(function() sound1:Destroy() end)
local ui=Instance.new("ScreenGui")
ui.Parent=player.PlayerGui
local label=Instance.new("TextLabel")
label.Parent=ui
label.Text="MATRIX MODE: ACTIVATED"
label.TextScaled=true
label.Font=Enum.Font.Arcade
label.BackgroundColor3=Color3.new(0,0,0)
label.TextColor3=Color3.new(0,1,0)
label.Position=UDim2.fromScale(0,0)
label.Size=UDim2.fromScale(1,1)
task.delay(0.2,function()
	local sound2=Instance.new("Sound")
	sound2.Parent=workspace
	sound2.Volume=1
	sound2.SoundId="rbxassetid://3359047385"
	sound2.Playing=true
	sound2.Ended:Connect(function() sound2:Destroy() end)
	local tween=t:Create(
		label,
		info,
		{BackgroundTransparency=1}
	)
	tween:Play()
	tween.Completed:Connect(function()
		ready=true
		t:Create(
			label,
			info,
			{
				Position=UDim2.fromScale(0.8,0.8),
				Size=UDim2.fromScale(0.2,0.2)
			}
		):Play()
	end)
end)
darken()
local tab=workspace:GetDescendants()
for i,newPart in ipairs(tab) do
	grid(newPart)
	if ready==true then
		label.Text=math.round(100*i/#tab).."%"
	end
	count=count+1
	if count>=LAG then
		count=0
		wait()
	end
end
ui:Destroy()
game:GetService("RunService").RenderStepped:Connect(function()
	darken()
	--[[character=player.Character or player.CharacterAdded:Wait()
	root=character:WaitForChild("HumanoidRootPart")
	if not root:FindFirstChild("ijjioawjdioajiodjiow200") then
		light=Instance.new("PointLight")
		light.Name="ijjioawjdioajiodjiow200"
		light.Parent=root
		light.Brightness=math.huge
		light.Range=60
	end]]
	for _,pler in ipairs(game.Players:GetPlayers()) do
		local char=pler.Character
		if char then
			high(char)
		end
	end
end)