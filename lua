-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

--------------------------------------------------
-- SCREEN GUI
--------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "kairoXGui"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

--------------------------------------------------
-- MAIN FRAME
--------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0,300,0,350)
MainFrame.Position = UDim2.new(0.5,-150,0.5,-175)
MainFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
MainFrame.Parent = ScreenGui
Instance.new("UICorner",MainFrame).CornerRadius = UDim.new(0,10)

--------------------------------------------------
-- TITLE (DRAG HANDLE)
--------------------------------------------------
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundColor3 = Color3.fromRGB(35,35,35)
Title.Text = "kairoX V2"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame
Instance.new("UICorner",Title).CornerRadius = UDim.new(0,10)

--------------------------------------------------
-- TAB BAR
--------------------------------------------------
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1,0,0,35)
TabBar.Position = UDim2.new(0,0,0,40)
TabBar.BackgroundColor3 = Color3.fromRGB(30,30,30)
TabBar.Parent = MainFrame

local MainTabBtn = Instance.new("TextButton")
MainTabBtn.Size = UDim2.new(0.5,0,1,0)
MainTabBtn.Text = "Main"
MainTabBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
MainTabBtn.TextColor3 = Color3.new(1,1,1)
MainTabBtn.TextScaled = true
MainTabBtn.Font = Enum.Font.GothamBold
MainTabBtn.Parent = TabBar

local DiscordTabBtn = Instance.new("TextButton")
DiscordTabBtn.Size = UDim2.new(0.5,0,1,0)
DiscordTabBtn.Position = UDim2.new(0.5,0,0,0)
DiscordTabBtn.Text = "Discord"
DiscordTabBtn.BackgroundColor3 = Color3.fromRGB(20,20,20)
DiscordTabBtn.TextColor3 = Color3.new(1,1,1)
DiscordTabBtn.TextScaled = true
DiscordTabBtn.Font = Enum.Font.GothamBold
DiscordTabBtn.Parent = TabBar

--------------------------------------------------
-- TAB CONTENT
--------------------------------------------------
local MainTab = Instance.new("Frame")
MainTab.Size = UDim2.new(1,0,1,-75)
MainTab.Position = UDim2.new(0,0,0,75)
MainTab.BackgroundTransparency = 1
MainTab.Parent = MainFrame

local DiscordTab = Instance.new("Frame")
DiscordTab.Size = UDim2.new(1,0,1,-75)
DiscordTab.Position = UDim2.new(0,0,0,75)
DiscordTab.BackgroundTransparency = 1
DiscordTab.Visible = false
DiscordTab.Parent = MainFrame

--------------------------------------------------
-- TOGGLE FUNCTION (SIN KICK)
--------------------------------------------------
local function toggleButton(text,y)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.85,0,0,45)
	b.Position = UDim2.new(0.075,0,0,y)
	b.BackgroundColor3 = Color3.fromRGB(170,0,0)
	b.Text = text..": OFF"
	b.TextColor3 = Color3.new(1,1,1)
	b.TextScaled = true
	b.Font = Enum.Font.GothamBold
	b.Parent = MainTab
	Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)

	local enabled = false
	b.MouseButton1Click:Connect(function()
		enabled = not enabled
		b.Text = text .. (enabled and ": ON" or ": OFF")
		b.BackgroundColor3 = enabled and Color3.fromRGB(0,170,0) or Color3.fromRGB(170,0,0)
	end)
end

--------------------------------------------------
-- OPTIONS
--------------------------------------------------
toggleButton("Freeze Trade", 10)
toggleButton("Force Trade", 65)
toggleButton("Crash Players Trade", 120)

--------------------------------------------------
-- DISCORD TAB
--------------------------------------------------
local Link = Instance.new("TextLabel")
Link.Size = UDim2.new(0.9,0,0,45)
Link.Position = UDim2.new(0.05,0,0,20)
Link.BackgroundTransparency = 1
Link.Text = "https://discord.gg/trgH2Z5Vu2"
Link.TextColor3 = Color3.new(1,1,1)
Link.TextScaled = true
Link.Font = Enum.Font.GothamBold
Link.Parent = DiscordTab

local Copy = Instance.new("TextButton")
Copy.Size = UDim2.new(0.85,0,0,45)
Copy.Position = UDim2.new(0.075,0,0,80)
Copy.BackgroundColor3 = Color3.fromRGB(0,120,255)
Copy.Text = "Copy Discord Invite"
Copy.TextColor3 = Color3.new(1,1,1)
Copy.TextScaled = true
Copy.Font = Enum.Font.GothamBold
Copy.Parent = DiscordTab
Instance.new("UICorner",Copy).CornerRadius = UDim.new(0,8)

Copy.MouseButton1Click:Connect(function()
	setclipboard("https://discord.gg/UsVfycwN")
	Copy.Text = "Copied!"
	task.delay(1.5,function()
		Copy.Text = "Copy Discord Invite"
	end)
end)

--------------------------------------------------
-- TAB SWITCHING
--------------------------------------------------
MainTabBtn.MouseButton1Click:Connect(function()
	MainTab.Visible = true
	DiscordTab.Visible = false
end)

DiscordTabBtn.MouseButton1Click:Connect(function()
	MainTab.Visible = false
	DiscordTab.Visible = true
end)

--------------------------------------------------
-- DRAG (PC + MOBILE)
--------------------------------------------------
local dragging = false
local dragInput
local dragStart
local startPos

local function updateDrag(input)
	local delta = input.Position - dragStart
	MainFrame.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

Title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

Title.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		updateDrag(input)
	end
end)
