--// XyperHUB - Final (No Fly / No FOV / No FullBright)
--// LocalScript

-- SERVICES
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

-- PLAYER
local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

player.CharacterAdded:Connect(function(c)
	char = c
	humanoid = c:WaitForChild("Humanoid")
end)

-- CONFIG
local PASSWORD = "XyperHUB"
local COLOR = Color3.fromRGB(220,40,40)

local speed = 16
local jump = 50
local noclip = false
local espEnabled = false
local hubVisible = true

-- GUI ROOT
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "XyperHUB"
gui.ResetOnSpawn = false

--------------------------------------------------
-- 🔐 PASSWORD
--------------------------------------------------
local lock = Instance.new("Frame", gui)
lock.Size = UDim2.new(1,0,1,0)
lock.BackgroundColor3 = Color3.fromRGB(10,10,10)

local box = Instance.new("Frame", lock)
box.Size = UDim2.new(0,280,0,180)
box.Position = UDim2.new(0.5,-140,0.5,-90)
box.BackgroundColor3 = Color3.fromRGB(20,20,20)
Instance.new("UICorner", box).CornerRadius = UDim.new(0,16)
Instance.new("UIStroke", box).Color = COLOR

local titleLock = Instance.new("TextLabel", box)
titleLock.Size = UDim2.new(1,0,0,40)
titleLock.BackgroundTransparency = 1
titleLock.Text = "XyperHUB Access"
titleLock.Font = Enum.Font.GothamBold
titleLock.TextSize = 18
titleLock.TextColor3 = COLOR

local input = Instance.new("TextBox", box)
input.PlaceholderText = "Digite a senha"
input.Size = UDim2.new(0.85,0,0,36)
input.Position = UDim2.new(0.075,0,0.35,0)
input.BackgroundColor3 = Color3.fromRGB(30,30,30)
input.TextColor3 = COLOR
input.Font = Enum.Font.Gotham
input.TextSize = 14
Instance.new("UICorner", input)

local enter = Instance.new("TextButton", box)
enter.Text = "ENTRAR"
enter.Size = UDim2.new(0.85,0,0,36)
enter.Position = UDim2.new(0.075,0,0.62,0)
enter.BackgroundColor3 = Color3.fromRGB(30,30,30)
enter.TextColor3 = COLOR
enter.Font = Enum.Font.GothamBold
Instance.new("UICorner", enter)

--------------------------------------------------
-- 🟥 HUB
--------------------------------------------------
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,330,0,260)
main.Position = UDim2.new(0.05,0,0.25,0)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.Active = true
main.Draggable = true
main.Visible = false
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)
Instance.new("UIStroke", main).Color = COLOR

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "Xyper HUB"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = COLOR

local close = Instance.new("TextButton", main)
close.Text = "X"
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-35,0,5)
close.BackgroundColor3 = Color3.fromRGB(30,30,30)
close.TextColor3 = COLOR
Instance.new("UICorner", close)

close.MouseButton1Click:Connect(function()
	main.Visible = false
	hubVisible = false
end)

UIS.InputBegan:Connect(function(i,g)
	if g then return end
	if i.KeyCode == Enum.KeyCode.Insert then
		hubVisible = not hubVisible
		main.Visible = hubVisible
	end
end)

--------------------------------------------------
-- TABS
--------------------------------------------------
local tabMain = Instance.new("TextButton", main)
tabMain.Text = "MAIN"
tabMain.Position = UDim2.new(0.05,0,0.2,0)
tabMain.Size = UDim2.new(0.4,0,0,30)
tabMain.BackgroundColor3 = Color3.fromRGB(30,30,30)
tabMain.TextColor3 = COLOR
Instance.new("UICorner", tabMain)

local tabVisual = Instance.new("TextButton", main)
tabVisual.Text = "VISUAL"
tabVisual.Position = UDim2.new(0.55,0,0.2,0)
tabVisual.Size = UDim2.new(0.4,0,0,30)
tabVisual.BackgroundColor3 = Color3.fromRGB(30,30,30)
tabVisual.TextColor3 = COLOR
Instance.new("UICorner", tabVisual)

local frameMain = Instance.new("Frame", main)
frameMain.Position = UDim2.new(0,0,0.35,0)
frameMain.Size = UDim2.new(1,0,0.65,0)
frameMain.BackgroundTransparency = 1

local frameVisual = frameMain:Clone()
frameVisual.Parent = main
frameVisual.Visible = false

tabMain.MouseButton1Click:Connect(function()
	frameMain.Visible = true
	frameVisual.Visible = false
end)

tabVisual.MouseButton1Click:Connect(function()
	frameMain.Visible = false
	frameVisual.Visible = true
end)

--------------------------------------------------
-- BUTTON MAKER
--------------------------------------------------
local function btn(parent,text,pos,callback)
	local b = Instance.new("TextButton", parent)
	b.Text = text
	b.Position = pos
	b.Size = UDim2.new(0.4,0,0,32)
	b.BackgroundColor3 = Color3.fromRGB(30,30,30)
	b.TextColor3 = COLOR
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	Instance.new("UICorner", b)
	b.MouseButton1Click:Connect(callback)
end

--------------------------------------------------
-- MAIN
--------------------------------------------------
btn(frameMain,"Speed +",UDim2.new(0.05,0,0.05,0),function()
	speed += 4
	humanoid.WalkSpeed = speed
end)

btn(frameMain,"Speed -",UDim2.new(0.55,0,0.05,0),function()
	speed = math.max(4,speed-4)
	humanoid.WalkSpeed = speed
end)

btn(frameMain,"Jump +",UDim2.new(0.05,0,0.3,0),function()
	jump += 10
	humanoid.JumpPower = jump
end)

btn(frameMain,"Jump -",UDim2.new(0.55,0,0.3,0),function()
	jump = math.max(20,jump-10)
	humanoid.JumpPower = jump
end)

btn(frameMain,"Noclip",UDim2.new(0.3,0,0.55,0),function()
	noclip = not noclip
end)

RunService.Stepped:Connect(function()
	if noclip and char then
		for _,v in pairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

--------------------------------------------------
-- VISUAL (ESP)
--------------------------------------------------
local ESP = {}

local function createESP(plr)
	if plr == player then return end

	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.new(0,170,0,40)
	bb.AlwaysOnTop = true

	local txt = Instance.new("TextLabel", bb)
	txt.Size = UDim2.new(1,0,1,0)
	txt.BackgroundTransparency = 1
	txt.Font = Enum.Font.GothamBold
	txt.TextSize = 13
	txt.TextStrokeTransparency = 0
	txt.TextColor3 = COLOR

	local function apply(c)
		local head = c:WaitForChild("Head",5)
		if not head then return end
		bb.Parent = head

		local hl = Instance.new("Highlight", c)
		hl.FillTransparency = 0.85
		hl.OutlineColor = COLOR
		ESP[plr] = {gui=bb,text=txt,hl=hl}
	end

	if plr.Character then apply(plr.Character) end
	plr.CharacterAdded:Connect(apply)
end

btn(frameVisual,"ESP",UDim2.new(0.3,0,0.25,0),function()
	espEnabled = not espEnabled
	for _,plr in pairs(Players:GetPlayers()) do
		if espEnabled then
			createESP(plr)
		elseif ESP[plr] then
			ESP[plr].gui:Destroy()
			ESP[plr].hl:Destroy()
			ESP[plr] = nil
		end
	end
end)

RunService.RenderStepped:Connect(function()
	if not espEnabled then return end
	for plr,data in pairs(ESP) do
		if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (Camera.CFrame.Position -
				plr.Character.HumanoidRootPart.Position).Magnitude
			data.text.Text = plr.Name.." | "..math.floor(dist).."m"
		end
	end
end)

--------------------------------------------------
-- PASSWORD CHECK
--------------------------------------------------
enter.MouseButton1Click:Connect(function()
	if input.Text == PASSWORD then
		lock:Destroy()
		main.Visible = true
	else
		input.Text = ""
		input.PlaceholderText = "Senha incorreta"
	end
end)
