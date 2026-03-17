-- Rayfield
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ESPEnabled = false

local Window = Rayfield:CreateWindow({
	Name = "MM2 ESP",
	LoadingTitle = "MM2 Script",
	LoadingSubtitle = "by twin",
	ConfigurationSaving = {
		Enabled = false
	}
})

local Tab = Window:CreateTab("ESP", 4483362458)

local function clearESP()
	for _,player in pairs(Players:GetPlayers()) do
		if player.Character then
			if player.Character:FindFirstChild("MM2Highlight") then
				player.Character.MM2Highlight:Destroy()
			end
			if player.Character:FindFirstChild("RoleBill") then
				player.Character.RoleBill:Destroy()
			end
		end
	end
end

local function createESP(player,role)
	if not player.Character then return end

	local char = player.Character

	if char:FindFirstChild("MM2Highlight") then
		char.MM2Highlight:Destroy()
	end
	if char:FindFirstChild("RoleBill") then
		char.RoleBill:Destroy()
	end

	local highlight = Instance.new("Highlight")
	highlight.Name = "MM2Highlight"
	highlight.Parent = char
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

	local color = Color3.fromRGB(0,255,0)

	if role == "Murderer" then
		color = Color3.fromRGB(255,0,0)
	elseif role == "Sheriff" then
		color = Color3.fromRGB(0,0,255)
	end

	highlight.FillColor = color
	highlight.OutlineColor = color

	local head = char:FindFirstChild("Head")
	if head then
		local bill = Instance.new("BillboardGui")
		bill.Name = "RoleBill"
		bill.Size = UDim2.new(0,120,0,40)
		bill.StudsOffset = Vector3.new(0,2,0)
		bill.AlwaysOnTop = true
		bill.Parent = head

		local text = Instance.new("TextLabel")
		text.Size = UDim2.new(1,0,1,0)
		text.BackgroundTransparency = 1
		text.TextScaled = true
		text.Font = Enum.Font.SourceSansBold
		text.TextColor3 = color
		text.Text = player.Name.." ("..role..")"
		text.Parent = bill
	end
end

local function getRole(player)
	local role = "Innocent"

	if player.Backpack:FindFirstChild("Knife") or player.Character:FindFirstChild("Knife") then
		role = "Murderer"
	elseif player.Backpack:FindFirstChild("Gun") or player.Character:FindFirstChild("Gun") then
		role = "Sheriff"
	end

	return role
end

task.spawn(function()
	while true do
		if ESPEnabled then
			for _,player in pairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					local role = getRole(player)
					createESP(player,role)
				end
			end
		end
		task.wait(0.3)
	end
end)

Tab:CreateToggle({
	Name = "Role ESP",
	CurrentValue = false,
	Callback = function(Value)
		ESPEnabled = Value
		if not Value then
			clearESP()
		end
	end
})
