local player=game.Players.LocalPlayer

local ui=Instance.new("ScreenGui")
ui.Parent=player.PlayerGui
local box=Instance.new("TextBox")
box.Parent=ui
box.Size=UDim2.fromScale(1,1)
box.ClearTextOnFocus=false
box.FocusLost:Connect(function(entered)
    if entered then
        ui:Destroy()
    end
end)
box.TextScaled=true
box.Text=game.JobId

-- job id