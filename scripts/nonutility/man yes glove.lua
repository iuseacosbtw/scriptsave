-- The max load is how many parts this searches through in one frame. If your game lags turn it down, and if it's too slow turn it up.
local MAXLOAD=200
-- Select the keybind you use to lock the camera.
local keybind=Enum.KeyCode.LeftShift

local highlight=Instance.new("Highlight")
highlight.FillTransparency=1
highlight.OutlineColor=Color3.new(1,0,0)
local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local mouse=player:GetMouse()
local camera=workspace.CurrentCamera
local gui=Instance.new("ScreenGui")
gui.Parent=player.PlayerGui
local frame=Instance.new("Frame")
frame.Parent=gui
frame.AnchorPoint=Vector2.new(1,1)
frame.Position=UDim2.fromScale(1,1)
frame.Size=UDim2.fromScale(0.2,0.2)
frame.BorderColor3=Color3.fromRGB(150,150,150)
frame.BorderSizePixel=5
local playersOn=true
local pler=Instance.new("TextButton")
pler.Parent=frame
pler.Position=UDim2.fromScale(1/4,0)
pler.Size=UDim2.fromScale(1/4,1)
pler.TextScaled=true
pler.Text="Players: ON"
pler.BorderSizePixel=0
pler.BackgroundColor3=Color3.fromRGB(200,200,200)
pler.Font=Enum.Font.FredokaOne
pler.Activated:Connect(function()
	if playersOn==false then
		playersOn=true
		pler.Text="Players: ON"
	else
		playersOn=false
		pler.Text="Players: OFF"
	end
end)
local selected=false
local selecting=false
local selectedModel=nil
local sel=Instance.new("TextButton")
sel.Parent=frame
sel.Size=UDim2.fromScale(1/4,1)
sel.TextScaled=true
sel.Text="Select: OFF"
sel.BorderSizePixel=0
sel.BackgroundColor3=Color3.fromRGB(200,200,200)
sel.Font=Enum.Font.FredokaOne
local cameraLocked=false
local camLock=Instance.new("TextButton")
camLock.Parent=frame
camLock.Position=UDim2.fromScale(2/4,0)
camLock.Size=UDim2.fromScale(1/4,1)
camLock.TextScaled=true
camLock.Text="Camera: UNLOCKED"
camLock.BorderSizePixel=0
camLock.BackgroundColor3=Color3.fromRGB(200,200,200)
camLock.Font=Enum.Font.FredokaOne
function lock()
	if cameraLocked==false then
		cameraLocked=true
		camLock.Text="Camera: LOCKED"
		camera.CameraType=Enum.CameraType.Attach
	else
		cameraLocked=false
		camLock.Text="Camera: UNLOCKED"
		camera.CameraType=Enum.CameraType.Custom
	end
end
camLock.Activated:Connect(function() lock() end)
game:GetService("UserInputService").InputBegan:Connect(function(key)
	if key.KeyCode==keybind then
		lock()
	end
end)
local unSelect=Instance.new("TextButton")
unSelect.Parent=frame
unSelect.Position=UDim2.fromScale(3/4,0)
unSelect.Size=UDim2.fromScale(1/4,1)
unSelect.TextScaled=true
unSelect.Text="Unselect"
unSelect.BorderSizePixel=0
unSelect.BackgroundColor3=Color3.fromRGB(200,200,200)
unSelect.Font=Enum.Font.FredokaOne
unSelect.Activated:Connect(function()
	selected=false
	selectedModel=nil
	sel.Text="Select: OFF"
    highlight.Enabled=false
end)
mouse.Button1Down:Connect(function()
	if selecting==true then
		local count=0
		selecting=false
		sel.Interactable=false
		sel.Text="Select: Searching..."
		local pos=mouse.Hit
		local winningDist=math.huge
		local winningModel=nil
		local function find(mod)
			local humanoid=mod:FindFirstChildWhichIsA("Humanoid")
			if humanoid and mod:IsA("Model") and mod.Name~=player.Name then
				local root=mod:FindFirstChild("HumanoidRootPart")
				if root then
					if root:IsA("Part") then
						if (root.Position-pos.Position).Magnitude<winningDist then
							winningDist=(root.Position-pos.Position).Magnitude
							winningModel=mod
						end
					end
				end
			end
		end
        if playersOn==false then
            for i,model in ipairs(workspace:GetDescendants()) do
                sel.Text="Select: Searching... "..tostring(math.round(100*i/#workspace:GetDescendants())).."%"
                find(model)
                if count>=MAXLOAD then
                    wait()
                    count=0
                end
                count=count+1
            end
        else
            for i,notModel in ipairs(game.Players:GetChildren()) do
                sel.Text="Select: Searching... "..tostring(math.round(100*i/#workspace:GetDescendants())).."%"
                if notModel.Character then
                    find(notModel.Character)
                end
                if count>=MAXLOAD then
                    wait()
                    count=0
                end
                count=count+1
            end
        end
		if winningModel then
			sel.Text="Select: "..winningModel.Name
			selectedModel=winningModel
			selected=true
			local sphere=Instance.new("Part")
			sphere.Shape=Enum.PartType.Ball
			sphere.Material=Enum.Material.Neon
			sphere.Color=Color3.new(1,1,1)
			sphere.Anchored=true
			sphere.CanCollide=false
			sphere.CFrame=pos
			sphere.Size=Vector3.new(2*winningDist,2*winningDist,2*winningDist)
			sphere.Parent=workspace
			local tween=game:GetService("TweenService"):Create(sphere,TweenInfo.new(0.5,Enum.EasingStyle.Linear,Enum.EasingDirection.In),{Transparency=1})
			tween:Play()
			tween.Completed:Connect(function()
				sphere:Destroy()
			end)
		else
			sel.Text="Select: OFF"
			selectedModel=nil
			selected=false
		end
		sel.Interactable=true
	end
    if selectedModel then
        highlight.Enabled=true
        highlight.Parent=selectedModel
    end
end)
sel.Activated:Connect(function()
	selecting=true
	sel.Text="Select: ON"
end)
while true do
	if character and selectedModel then
		if character:FindFirstChild("HumanoidRootPart") and selectedModel:FindFirstChild("HumanoidRootPart") then
			character.HumanoidRootPart.CFrame=CFrame.new(character.HumanoidRootPart.Position,Vector3.new(selectedModel.HumanoidRootPart.Position.X,character.HumanoidRootPart.Position.Y,selectedModel.HumanoidRootPart.Position.Z))
		end
	end
	task.wait()
end