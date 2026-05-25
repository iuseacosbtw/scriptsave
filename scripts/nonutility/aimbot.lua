local player=game.Players.localPlayer
local character=player.Character
local root=character.HumanoidRootPart
while character.Humanoid.Health>0 do
    task.wait()
    local part=Instance.new("Part")
    part.Parent=workspace
    part.CanCollide=false
    part.CFrame=root.CFrame*CFrame.new(0,4,0)
    part.AssemblyLinearVelocity=(root.CFrame.LookVector*3+root.CFrame.UpVector).Unit*120
    part.Size=Vector3.new(1,1,1)
end