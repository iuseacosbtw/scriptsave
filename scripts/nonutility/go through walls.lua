local number=4

local player=game.Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local camera=workspace.CurrentCamera

local part=workspace:FindFirstChild("awdnaiowfiowadnoano")
if part then
    part:Destroy()
end

part=Instance.new("Part")
part.Parent=workspace
part.Name="awdnaiowfiowadnoano"
part.Anchored=true
part.Material=Enum.Material.Neon
part.Color=Color3.new(0,1,0)
part.CanCollide=false
part.Transparency=0.8
part.Size=Vector3.new(2,2,2)

local ui=Instance.new("ScreenGui")
local root=character:WaitForChild("HumanoidRootPart")
ui.Parent=player.PlayerGui
local button=Instance.new("TextButton")
button.Parent=ui
button.Position=UDim2.fromScale(0.9,0.9)
button.Size=UDim2.fromScale(0.1,0.1)
button.TextScaled=true
button.Font=Enum.Font.FredokaOne
button.Text="Go Forward"
button.Activated:Connect(function()
    root.CFrame=root.CFrame+(root.CFrame.LookVector*number)
end)
--[[button.MouseEnter:Connect(function()
    part.Transparency=0.5
end)
button.MouseLeave:Connect(function()
    part.Transparency=1
end)]]
local box=Instance.new("TextBox")
box.Parent=ui
box.Position=UDim2.fromScale(0.9,0.85)
box.Size=UDim2.fromScale(0.1,0.05)
box.TextScaled=true
box.Font=Enum.Font.FredokaOne
box.Text="4"
box:GetPropertyChangedSignal("Text"):Connect(function()
    local value=tonumber(box.Text)
    if value then
        number=value
    else
        number=0
    end
end)

local deTable={}
local tool=Instance.new("Tool")
tool.Name="Decollide"
tool.Parent=player.Backpack
local handle=Instance.new("Part")
handle.Parent=tool
handle.Name="Handle"
handle.Transparency=1
handle.CanCollide=false
handle.Massless=true
tool.Activated:Connect(function()
    local mouse=player:GetMouse()
    local hit=mouse.Target
    if hit then
        table.insert(deTable,hit)
        print(hit.Name.." removed!")
    end
end)
game:GetService("RunService").RenderStepped:Connect(function()
    part.CFrame=root.CFrame+(root.CFrame.LookVector*number)
    for _,badPart in ipairs(deTable) do
        badPart.CanCollide=false
        badPart.Transparency=0.5
        badPart.CastShadow=false
    end
end)