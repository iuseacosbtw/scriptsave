function getRoot(name)
	if name and game.Players:FindFirstChild(name) then
		local c=game.Players:FindFirstChild(name).Character
		if c then
			if c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildWhichIsA("Humanoid") then
				if c.Humanoid.Health>0 then return c.HumanoidRootPart end
			end
		end
	end
end
local player=game.Players.LocalPlayer
local character=player.Character
local humanoid=character:WaitForChild("Humanoid")
local root=character:WaitForChild("HumanoidRootPart")

local going=true
local users={}
local ais={}
local max=4

local http=game:GetService("HttpService")
local RBXGeneral = game:GetService("TextChatService"):WaitForChild("TextChannels"):WaitForChild("RBXGeneral")

function move(prompt)
	local data={
		model="llama3.2:1b",
		messages={
			{
				role="system",
				content=[[User will provide you with information about their environment, including the nearest player. You must respond with only one word that best fits the action the user should take unless the user specifies otherwise. Your goal is to interact with players and keep your health up. You can respond with:
					Nothing: Simply stand still and stop doing everything else
					Wander: Walk around randomly, which could help find a player
					Follow: Follow the nearest player
					Flee: Attempt to run away from all players
					Chat: Start talking to the nearest player
					
					Start by standing still, then make your own decisions. Try not to repeat the same action over and over again, unless you're making progress.
				]]
			},
			{
				role="assistant",
				content="Nothing"
			}
           },
		stream=false
	}
	--[[
	
					
					Fight: Attempt to fight the nearest player
	]]
	
	if #users==max then
		table.remove(users,1)
	end
	if #ais==max then
		table.remove(ais,1)
	end
	
	table.insert(
		users,
		{
			role="user",
			content=prompt
		}
	)
	for i=1,#users+#ais do
		if i%2==1 then
			table.insert(data.messages,users[math.ceil(i/2)])
		else
			table.insert(data.messages,ais[math.ceil(i/2)])
		end
	end
	
      data=http:JSONEncode(data)
       
	local response=request({
           Url="https://mailable-jenine-agile.ngrok-free.dev/api/chat",
           Method="POST",
           Headers={
               ["Content-Type"] = "application/json"
           },
           Body=data
       })

       response=http:JSONDecode(response.Body).message.content
	
	table.insert(
		ais,
		{
			role="assistant",
			content=response
		}
	)
	
	return response
end

local users2={}
local ais2={}
local greeting="Hi there!"

function chat(prompt)
	local data={
		model="llama3.2:1b",
		messages={
			{
				role="system",
				content=[[You are chatting with a player in a game!
				
				The phrase {USER} will be replaced with the player's name
				The phrase {ASSISTANT} will be replaced with your character's name
				
				Begin by greeting the user.
				]]
			}
           },
		stream=false
	}
	
	if not prompt then
		users2={}
		ais2={}
		greeting="Hi there!"
	else
		table.insert(
			users2,
			{
				role="user",
				content=prompt
			}
		)
		table.insert(
			data.messages,
			{
				role="assistant",
				content=greeting
			}
		)
	end
	
	if #users2==max then
		table.remove(users2,1)
	end
	if #ais2==max then
		table.remove(ais2,1)
	end
	for i=1,#users2+#ais2 do
		if i%2==1 then
			table.insert(data.messages,users2[math.ceil(i/2)])
		else
			table.insert(data.messages,ais2[math.ceil(i/2)])
		end
	end
	
      data=http:JSONEncode(data)
       
	local response=request({
           Url="https://mailable-jenine-agile.ngrok-free.dev/api/chat",
           Method="POST",
           Headers={
               ["Content-Type"] = "application/json"
           },
           Body=data
       })

       response=http:JSONDecode(response.Body).message.content
	
	if prompt then
		table.insert(
			ais2,
			{
				role="assistant",
				content=response
			}
		)
	elseif not prompt then
		greeting=response
	end
	
	response=response:gsub("{USER}",player.Name)
	
	if playerToFollow then
		response=response:gsub("{PLAYER}",playerToFollow.Name)
	else
		response=response:gsub("{PLAYER}","player")
	end
	
	RBXGeneral:SendAsync(response)
	
	return response
end

local ca=game:GetService("TextChatService").MessageReceived:Connect(function(t)
	local sender=nil
	if t.TextSource then sender=t.TextSource.Name end
	if sender==player.Name then
		local text=t.Text
		if text=="exit" then
			going=false
			return
		end
		
	end
end)

local state="nothing"
local valid={
	"nothing",
	"wander",
	"follow",
	"chat",
	"fight",
	"flee"
};
function cmp(str1,str2)
	return string.lower(str1)==string.lower(str2)
end

local playerToFollow=nil
local cr=nil
local timeChatting=0

task.spawn(function()
	while going do
		task.wait()
		
		if playerToFollow and cmp(state,"follow") then
			humanoid:MoveTo(8*(root.Position-playerToFollow.Position).Unit+playerToFollow.Position)
		elseif playerToFollow and cmp(state,"chat") then
			local msg
			local connection=playerToFollow.Chatted:Connect(function(message) msg=message end)
			while playerToFollow and cmp(state,"chat") and not msg do
				task.wait()
			end
			connection:Disconnect()
			if msg then
				print("Chatting!!!")
				chat(msg)
			else
				RBXGeneral:SendAsync("Bye, now!")
			end
		elseif cr and cmp(state,"flee") then
			humanoid:MoveTo(1024*(root.Position-cr.Position).Unit+cr.Position)
		end
	end
end)
print("Starting!")

while going do
	local prompt=""
	local roots={}
	for _,p in ipairs(game.Players:GetPlayers()) do
        local r=getRoot(p.Name)
        if p.Name~=player.Name and r then table.insert(roots,r) end
    end
	
	cr=nil
	local dist=math.huge
	for _,r in ipairs(roots) do
		local d=(root.Position-r.Position).Magnitude
		if d<dist then
			cr=r
			dist=d
		end
	end
	local loner=nil
	local dist2=-1
	for _,r in ipairs(roots) do
		local d=0
		for _,r2 in ipairs(roots) do
			d+=(r.Position-r2.Position).Magnitude
		end
		if d>dist then
			loner=r
			dist2=d
		end
	end
	
	if cmp(state,"follow") and not playerToFollow then
		prompt=prompt.."The player you were following no longer exists. "
		state="nothing"
	end
	
	if cmp(state,"wander") then
		prompt=prompt.."You are wandering around randomly. "
	elseif cmp(state,"nothing") then
		prompt=prompt.."You are standing still. "
	elseif cmp(state,"follow") then
		prompt=prompt.."You are following a player, and are about "..math.round((root.Position-playerToFollow.Position).Magnitude/2.5).." meters away. "
		if math.round((root.Position-playerToFollow.Position).Magnitude)==8 then
			prompt=prompt.."This is the target distance for how far you're going to follow the player. Consider doing 'chat' or 'wander'?"
		end
	elseif cmp(state,"chat") then
		timeChatting+=15
		prompt=prompt.."You have been chatting with the player for about "..timeChatting.." seconds. Keep doing 'chat' or 'flee'?"
	end
	if not cmp(state,"follow") then
		prompt=prompt.."The nearest player to you is "..math.round(dist/2.5).." meters away."
		if dist>64 then
			prompt=prompt.." A distance like this is far."
		elseif dist<16 then
			prompt=prompt.." A distance like this is close."
		end
		if cr==loner then
			prompt=prompt.." this player is also the lonliest player."
		end
	end
	
    print("USER: "..prompt)
	local command=move(prompt)
	local good=false
	
	for _,word in ipairs(valid) do
		if cmp(word,command) then
			good=true
			break
		end
	end
	
	if not good then
		print("AI: [INVALID RESPONSE]; "..command)
		table.remove(users,#users)
		table.remove(ais,#ais)
		
		--[[going=false
		print("DUMP:")
		for i=1,#users+#ais do
			if i%2==1 then
				print("USER: "..users[math.ceil(i/2)])
			else
				print("AI: "..ais[math.ceil(i/2)])
			end
		end]]
		
		continue
	else state=command end
    print("AI: "..command)
	
	playerToFollow=nil
	if cmp(state,"chat") then
		if timeChatting==0 then
			chat()
			playerToFollow=game.Players:GetPlayerFromCharacter(cr.Parent)
		end
		task.wait(12)
	else
		timeChatting=0
		if cmp(state,"wander") then
			humanoid:MoveTo(root.Position+Vector3.new(math.random(),0,math.random()).Unit*64)
		elseif cmp(state,"nothing") then
			humanoid:MoveTo(root.Position)
		elseif cmp(state,"follow") then
			playerToFollow=cr
		elseif cmp(state,"flee") then
			--nothing
		end
	end
	
	task.wait(3)
end
print("Exiting!")
ca:Disconnect()