-- rufocheck | Blox Strike
-- Executor: XENO
-- Client-side ONLY

print("rufocheck loading...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LP = Players.LocalPlayer

-- ================= GUI =================
local gui = Instance.new("ScreenGui")
gui.Name = "rufocheck"
gui.Parent = gethui()
gui.Enabled = true

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromScale(0.28, 0.36)
main.Position = UDim2.fromScale(0.05, 0.3)
main.BackgroundColor3 = Color3.fromRGB(10,10,10)
main.BorderSizePixel = 2
main.BorderColor3 = Color3.fromRGB(0,170,255)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.fromScale(1,0.14)
title.BackgroundTransparency = 1
title.Text = "rufocheck"
title.TextColor3 = Color3.fromRGB(0,170,255)
title.Font = Enum.Font.GothamBold
title.TextScaled = true

-- Tabs
local espBtn = Instance.new("TextButton", main)
espBtn.Position = UDim2.fromScale(0.05,0.16)
espBtn.Size = UDim2.fromScale(0.4,0.13)
espBtn.Text = "Smart ESP"
espBtn.BackgroundColor3 = Color3.fromRGB(20,20,20)
espBtn.TextColor3 = Color3.fromRGB(0,170,255)

local aimBtn = Instance.new("TextButton", main)
aimBtn.Position = UDim2.fromScale(0.55,0.16)
aimBtn.Size = UDim2.fromScale(0.4,0.13)
aimBtn.Text = "Aimbot"
aimBtn.BackgroundColor3 = Color3.fromRGB(20,20,20)
aimBtn.TextColor3 = Color3.fromRGB(0,170,255)

local espFrame = Instance.new("Frame", main)
espFrame.Position = UDim2.fromScale(0.05,0.32)
espFrame.Size = UDim2.fromScale(0.9,0.63)
espFrame.BackgroundTransparency = 1

local aimFrame = espFrame:Clone()
aimFrame.Parent = main
aimFrame.Visible = false

-- ================= SMART ESP =================
local ESP = {}

local function removeESP(plr)
	if ESP[plr] then
		for _,v in pairs(ESP[plr]) do
			if v.Remove then v:Remove() end
		end
	end
	ESP[plr] = nil
end

local function newESP(plr)
	ESP[plr] = {
		box = Drawing.new("Square"),
		name = Drawing.new("Text"),
		hp = Drawing.new("Text"),
		dist = Drawing.new("Text")
	}
	for _,d in pairs(ESP[plr]) do
		d.Visible = false
		d.Thickness = 1.5
	end
end

RunService.RenderStepped:Connect(function()
	local lpChar = LP.Character
	local lpHRP = lpChar and lpChar:FindFirstChild("HumanoidRootPart")
	if not lpHRP then return end

	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			if not ESP[plr] then newESP(plr) end

			local hrp = plr.Character.HumanoidRootPart
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local pos, on = Camera:WorldToViewportPoint(hrp.Position)

			local enemy = plr.Team ~= LP.Team
			local color = enemy and Color3.fromRGB(170,0,255) or Color3.fromRGB(0,255,0)

			if on then
				local distance = (lpHRP.Position - hrp.Position).Magnitude

				local box = ESP[plr].box
				box.Size = Vector2.new(42,62)
				box.Position = Vector2.new(pos.X-21, pos.Y-31)
				box.Color = color
				box.Visible = true

				local name = ESP[plr].name
				name.Text = plr.Name
				name.Position = Vector2.new(pos.X, pos.Y-40)
				name.Center = true
				name.Color = color
				name.Visible = true

				local hp = ESP[plr].hp
				hp.Text = "HP: "..math.floor(hum.Health)
				hp.Position = Vector2.new(pos.X, pos.Y+34)
				hp.Center = true
				hp.Color = color
				hp.Visible = true

				local dist = ESP[plr].dist
				dist.Text = math.floor(distance).."m"
				dist.Position = Vector2.new(pos.X, pos.Y+48)
				dist.Center = true
				dist.Color = color
				dist.Visible = true
			else
				removeESP(plr)
			end
		else
			removeESP(plr)
		end
	end
end)

-- ================= HITBOX EXPANDER =================
local hitbox = false

local function applyHitbox()
	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LP and plr.Character and plr.Character:FindFirstChild("Head") then
			local h = plr.Character.Head
			if hitbox then
				h.Size = Vector3.new(5,5,5)
				h.Transparency = 0.5
				h.CanCollide = false
			else
				h.Size = Vector3.new(2,1,1)
				h.Transparency = 0
			end
		end
	end
end

local hbBtn = Instance.new("TextButton", aimFrame)
hbBtn.Size = UDim2.fromScale(1,0.25)
hbBtn.Text = "Big Head Mode : OFF"
hbBtn.BackgroundColor3 = Color3.fromRGB(20,20,20)
hbBtn.TextColor3 = Color3.fromRGB(0,170,255)

hbBtn.MouseButton1Click:Connect(function()
	hitbox = not hitbox
	applyHitbox()
	hbBtn.Text = hitbox and "Big Head Mode : ON" or "Big Head Mode : OFF"
end)

-- ================= TABS =================
espBtn.MouseButton1Click:Connect(function()
	espFrame.Visible = true
	aimFrame.Visible = false
end)

aimBtn.MouseButton1Click:Connect(function()
	espFrame.Visible = false
	aimFrame.Visible = true
end)

-- ================= KEY (INSERT) =================
UIS.InputBegan:Connect(function(i,gp)
	if not gp and i.KeyCode == Enum.KeyCode.Insert then
		gui.Enabled = not gui.Enabled
	end
end)

print("rufocheck loaded ✓")
