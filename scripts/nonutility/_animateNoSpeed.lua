local player=game.Players.LocalPlayer
local KEYBIND=Enum.KeyCode.C
local character=player.Character
local humanoid=character.Humanoid
print("Start")
local omniing=false
local doing=false

local c=humanoid.Animator.AnimationPlayed:Connect(function(anim)
    local a=anim.Animation.AnimationId
    local s=anim.Speed

    function play(id,tim,speed)
        anim:Stop()
        if not speed then speed=1 end
        if not tim then tim=0 end
        if tim<0 then
            task.wait(-tim)
            tim=0
        end
        local ani=Instance.new("Animation")
        ani.AnimationId=id
        local track=humanoid.Animator:LoadAnimation(ani)
        track:Play()
        track.TimePosition=tim
        track:AdjustSpeed(speed)
    end
    
    if a=="rbxassetid://10471336737" then play("rbxassetid://12351854556",-0.4) end
    if a=="rbxassetid://10503381238" then play("rbxassetid://12509505723",0,2) end
    if a=="rbxassetid://10466974800" then play("rbxassetid://16945550029",0.1,3) end
    if a=="rbxassetid://12510170988" then play("rbxassetid://18179181663") end
    if a=="rbxassetid://10470104242" then play("rbxassetid://17857880283",-0.2) end
    if a=="rbxassetid://10479335397" then play("rbxassetid://17838006839",0,1.5) end
    if a=="rbxassetid://12447707844" then play("rbxassetid://17325254223",1) end
    if a=="rbxassetid://10468665991" then
        omniing=true
        task.delay(1,function() omniing=false end)
        play("rbxassetid://12983333733",4,3)
    end
    if a=="rbxassetid://11365563255" then
        doing=true
        task.delay(8,function() doing=false end)
        play("rbxassetid://13927612951",0,0.4)
    end
    --if a=="rbxassetid://13927612951" and not omniing then play("rbxassetid://13499771836",0,1.2) end
    if a=="rbxassetid://12983333733" and not omniing then play("rbxassetid://77727115892579",20) end
    if a=="rbxassetid://13927612951" and not doing then play("rbxassetid://17140902079",-1.8,1.5) end
    --if a=="rbxassetid://14516273501" then play("rbxassetid://17140902079",-1.8,1.5) end

end)

-- Ultimate: rbxassetid://12447707844 walkspeed 32
-- omni punch: rbxassetid://13927612951
-- serious punch: rbxassetid://12983333733
-- hero hunter grasp: rbxassetid://12307656616
-- prey peril: rbxassetid://12351854556 10470104242

-- normal punch: rbxassetid://10468665991
-- consecutive punches: rbxassetid://10466974800
-- shove: rbxassetid://10471336737
-- uppercut: rbxassetid://12510170988

--[[

local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character.Humanoid
print("Start")
local c=humanoid.Animator.AnimationPlayed:Connect(function(a)
    local animation=a.Animation
    print(animation.AnimationId)
end)
while humanoid.Health>0 do task.wait() end
c:Disconnect()

-- Ultimate: rbxassetid://12447707844 walkspeed 32
-- omni punch: rbxassetid://13927612951
-- serious punch: rbxassetid://12983333733
-- hero hunter grasp: rbxassetid://12307656616
-- prey peril: rbxassetid://12351854556

-- normal punch: rbxassetid://10468665991
-- consecutive punches: rbxassetid://10466974800
-- shove: rbxassetid://10471336737
-- uppercut: rbxassetid://12510170988

-- actual uppercut: rbxassetid://10503381238
-- ravage: rbxassetid://16945550029
-- head first: rbxassetid://18179181663
-- stone coffin: rbxassetid://16431491215
-- ig 1: rbxassetid://12502664044
-- ig 2: rbxassetid://12509505723
-- collateral ruin: rbxassetid://17325254223
-- serious mode: rbxassetid://12447707844
-- tableflip: rbxassetid://11365563255
-- vanishing kick: rbxassetid://17838006839
-- whirlwind drop: rbxassetid://17857788598
-- whirldwind drop 2: rbxassetid://17857880283
-- sonic ult: rbxassetid://13499771836
-- omni 2: rbxassetid://13891242085

-- downslam: rbxassetid://10470104242
-- uppercut: rbxassetid://10503381238
-- dash: rbxassetid://10479335397
-- stop: rbxassetid://14516273501
-- block: rbxassetid://10470389827

-- kj ult: rbxassetid://17140902079
-- five season start: rbxassetid://18462892217
-- five season end: rbxassetid://18461540788
-- five season ???: rbxassetid://18462894593
-- kj ultimate ultie: rbxassetid://77727115892579
]]

while humanoid.Health>0 do task.wait() end
c:Disconnect()