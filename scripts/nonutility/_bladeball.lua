local KEYBIND=Enum.KeyCode.C

local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")

--local mouse=player:GetMouse()

--[[local c=workspace.DescendantAdded:Connect(function(a)
    print(a:GetFullName())
end)
humanoid.Died:Wait()
c:Disconnect()]]
print("started----------------------------")
local pv=0
local c=game["Run Service"].Heartbeat:Connect(function(dt)
    for _,i in ipairs(workspace.Balls:GetDescendants()) do
                    if i:IsA("BasePart") then
                        if i.AssemblyLinearVelocity.Magnitude>0 then
                            pv=(i.AssemblyLinearVelocity.Magnitude-pv)*dt
                        end
                    end
                end
end)
while humanoid.Health>0 do
    player.PlayerGui:WaitForChild("Hotbar"):WaitForChild("Block").Active=false
    for _,i in ipairs(workspace.Balls:GetDescendants()) do
        if i:IsA("Highlight") then
            if i.FillTransparency<0.5 then
                for _,j in ipairs(workspace.Balls:GetDescendants()) do
                    if j:IsA("BasePart") then
                        if (j.AssemblyLinearVelocity-root.AssemblyLinearVelocity).Magnitude==0 then continue end
                        if (j.Position-root.Position).Magnitude<40+pv*6 then
                            player.PlayerGui:WaitForChild("Hotbar"):WaitForChild("Block").Active=true
                            player.PlayerGui:WaitForChild("Hotbar"):WaitForChild("Block").Activated:Wait()
                            player.PlayerGui:WaitForChild("Hotbar"):WaitForChild("Block").Active=false
                while i.FillTransparency<0.5 do task.wait() end
                break
                        end
                    end
                end
            end
        end
    end
    task.wait()
end
c:Disconnect()
--[[local elements=0
for _,i in ipairs(game.ReplicatedStorage:GetDescendants()) do
    if i:IsA("RemoteEvent") then
        i.Activated:Connect(function()
            print("-- "..i:GetFullName())
        end)
        print(i.ClassName..": "..i:GetFullName())
        elements+=1
        task.wait()
    end
end
print("Got "..elements.." elements ----------------------")]]