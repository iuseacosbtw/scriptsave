local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local animation=Instance.new("Animation")
animation.AnimationId="rbxassetid://86741486282201"
local track=humanoid.Animator:LoadAnimation(animation)
track:Play()