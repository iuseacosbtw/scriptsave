local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character.Humanoid
local camera=workspace.CurrentCamera
local root=character.HumanoidRootPart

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

while humanoid.Health>0 do
    local dist=10000
    local ro
    for _,i in ipairs(game.Players:GetPlayers()) do
        local r=getRoot(i.Name)
        if r then
            local d=(r.Position-root.Position).Magnitude
            if d<dist then
                dist=d
                ro=r
            end
        end
    end
    if ro then camera.CFrame=CFrame.new(camera.CFrame.Position,ro.Position) end
    task.wait()
end