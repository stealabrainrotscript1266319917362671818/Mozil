local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")


-- anti leave

task.spawn(function() while task.wait() do pcall(function() for _,v in ipairs(getconnections(game:GetService("CoreGui").RobloxGui.SettingsClippingShield.SettingsShield.MenuContainer.Page.PageViewClipper.PageView.PageViewInnerFrame.LeaveGamePage.LeaveButtonsContainer.LeaveButtonsContainer.LeaveGameButton.Activated)) do v:Disable() end end) end end)

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")


------------------------------------------------
-- SETTINGS
------------------------------------------------

local LoadingTime = 20

local Blue = Color3.fromRGB(0,170,255)
local NeonBlue = Color3.fromRGB(0,255,255)
local Dark = Color3.fromRGB(8,12,25)

local TextSoft = Color3.fromRGB(210,240,255)
local Font = Enum.Font.FredokaOne

------------------------------------------------
-- SCREEN GUI
------------------------------------------------

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KawatanHubPremium"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = playerGui

------------------------------------------------
-- BACKGROUND
------------------------------------------------

local Bg = Instance.new("Frame")
Bg.Parent = ScreenGui
Bg.Size = UDim2.new(1,0,1,0)
Bg.BackgroundColor3 = Color3.fromRGB(0,0,0)
Bg.BackgroundTransparency = 0.35
Bg.BorderSizePixel = 0

------------------------------------------------
-- MAIN CARD
------------------------------------------------

local Card = Instance.new("Frame")
Card.Parent = Bg
Card.Size = UDim2.new(0,380,0,270)
Card.Position = UDim2.new(0.5,-190,0.5,-135)
Card.BackgroundColor3 = Dark
Card.BorderSizePixel = 0

Instance.new("UICorner",Card).CornerRadius = UDim.new(0,22)

local Stroke = Instance.new("UIStroke")
Stroke.Parent = Card
Stroke.Color = Blue
Stroke.Thickness = 2.5

local Glow = Instance.new("UIStroke")
Glow.Parent = Card
Glow.Color = NeonBlue
Glow.Thickness = 7
Glow.Transparency = 0.75

------------------------------------------------
-- TITLE
------------------------------------------------

local Title = Instance.new("TextLabel")
Title.Parent = Card
Title.Size = UDim2.new(1,0,0,42)
Title.Position = UDim2.new(0,0,0,8)
Title.BackgroundTransparency = 1
Title.Text = "KAWATAN HUB"
Title.TextColor3 = NeonBlue
Title.TextScaled = true
Title.Font = Font

local LineLeft = Instance.new("Frame")
LineLeft.Parent = Card
LineLeft.Size = UDim2.new(0,95,0,2)
LineLeft.Position = UDim2.new(0,22,0,55)
LineLeft.BackgroundColor3 = Blue
LineLeft.BorderSizePixel = 0

local LineRight = Instance.new("Frame")
LineRight.Parent = Card
LineRight.Size = UDim2.new(0,95,0,2)
LineRight.Position = UDim2.new(1,-117,0,55)
LineRight.BackgroundColor3 = Blue
LineRight.BorderSizePixel = 0

------------------------------------------------
-- AVATAR
------------------------------------------------

local AvatarHolder = Instance.new("Frame")
AvatarHolder.Parent = Card
AvatarHolder.Size = UDim2.new(0,90,0,90)
AvatarHolder.Position = UDim2.new(0.5,-45,0,75)
AvatarHolder.BackgroundColor3 = Blue
AvatarHolder.BorderSizePixel = 0
Instance.new("UICorner",AvatarHolder).CornerRadius = UDim.new(1,0)

local Avatar = Instance.new("ImageLabel")
Avatar.Parent = AvatarHolder
Avatar.Size = UDim2.new(1,-8,1,-8)
Avatar.Position = UDim2.new(0,4,0,4)
Avatar.BackgroundTransparency = 1
Avatar.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="..player.UserId.."&width=150&height=150&format=png"
Instance.new("UICorner",Avatar).CornerRadius = UDim.new(1,0)

------------------------------------------------
-- USERNAME
------------------------------------------------

local Username = Instance.new("TextLabel")
Username.Parent = Card
Username.Size = UDim2.new(1,0,0,28)
Username.Position = UDim2.new(0,0,0,168)
Username.BackgroundTransparency = 1
Username.Text = "@"..player.Name
Username.TextColor3 = TextSoft
Username.TextScaled = true
Username.Font = Font

------------------------------------------------
-- CONTINUE BUTTON (UPDATED)
------------------------------------------------

local Continue = Instance.new("TextButton")
Continue.Parent = Card
Continue.Size = UDim2.new(0,265,0,52)
Continue.Position = UDim2.new(0.5,-132,1,-65)
Continue.BackgroundColor3 = Blue
Continue.Text = "Continue to Script"
Continue.TextColor3 = Color3.fromRGB(255,255,255)
Continue.TextScaled = true
Continue.Font = Font
Continue.AutoButtonColor = false
Continue.BorderSizePixel = 0

Instance.new("UICorner",Continue).CornerRadius = UDim.new(0,16)

local BtnStroke = Instance.new("UIStroke")
BtnStroke.Parent = Continue
BtnStroke.Color = NeonBlue
BtnStroke.Thickness = 3
BtnStroke.Transparency = 0.2

------------------------------------------------
-- LOADING FRAME
------------------------------------------------

local Loading = Instance.new("Frame")
Loading.Parent = Bg
Loading.Size = Card.Size
Loading.Position = Card.Position
Loading.BackgroundColor3 = Dark
Loading.Visible = false
Loading.BorderSizePixel = 0

Instance.new("UICorner",Loading).CornerRadius = UDim.new(0,22)

local LStroke = Instance.new("UIStroke")
LStroke.Parent = Loading
LStroke.Color = Blue
LStroke.Thickness = 2.5

------------------------------------------------
-- LOADING TITLE
------------------------------------------------

local LoadTitle = Instance.new("TextLabel")
LoadTitle.Parent = Loading
LoadTitle.Size = UDim2.new(1,0,0,42)
LoadTitle.Position = UDim2.new(0,0,0,8)
LoadTitle.BackgroundTransparency = 1
LoadTitle.Text = "KAWATAN HUB"
LoadTitle.TextColor3 = NeonBlue
LoadTitle.TextScaled = true
LoadTitle.Font = Font

------------------------------------------------
-- LOADING TEXT (UPDATED)
------------------------------------------------

local LoadingText = Instance.new("TextLabel")
LoadingText.Parent = Loading
LoadingText.Size = UDim2.new(1,0,0,30)
LoadingText.Position = UDim2.new(0,0,0,95)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "Please wait to fully load"
LoadingText.TextColor3 = TextSoft
LoadingText.TextScaled = true
LoadingText.Font = Font

------------------------------------------------
-- PERCENT (UPDATED)
------------------------------------------------

local Percent = Instance.new("TextLabel")
Percent.Parent = Loading
Percent.Size = UDim2.new(1,0,0,32)
Percent.Position = UDim2.new(0,0,0,132)
Percent.BackgroundTransparency = 1
Percent.Text = "0%"
Percent.TextColor3 = NeonBlue
Percent.TextScaled = true
Percent.Font = Font

------------------------------------------------
-- BAR
------------------------------------------------

local BarBG = Instance.new("Frame")
BarBG.Parent = Loading
BarBG.Size = UDim2.new(0,280,0,14)
BarBG.Position = UDim2.new(0.5,-140,0.6,0)
BarBG.BackgroundColor3 = Color3.fromRGB(25,35,55)
BarBG.BorderSizePixel = 0

Instance.new("UICorner",BarBG).CornerRadius = UDim.new(1,0)

local Bar = Instance.new("Frame")
Bar.Parent = BarBG
Bar.Size = UDim2.new(0,0,1,0)
Bar.BackgroundColor3 = Blue
Bar.BorderSizePixel = 0

Instance.new("UICorner",Bar).CornerRadius = UDim.new(1,0)

------------------------------------------------
-- BUTTON EFFECT
------------------------------------------------

Continue.MouseEnter:Connect(function()
	TweenService:Create(Continue,TweenInfo.new(0.2),{
		BackgroundColor3 = NeonBlue
	}):Play()
end)

Continue.MouseLeave:Connect(function()
	TweenService:Create(Continue,TweenInfo.new(0.2),{
		BackgroundColor3 = Blue
	}):Play()
end)

------------------------------------------------
-- CLICK EVENT (UPDATED)
------------------------------------------------

Continue.MouseButton1Click:Connect(function()

	Card.Visible = false
	Loading.Visible = true

	TweenService:Create(
		Bar,
		TweenInfo.new(LoadingTime,Enum.EasingStyle.Linear),
		{Size = UDim2.new(1,0,1,0)}
	):Play()

	for i = 1,100 do
		Percent.Text = i.."%"

		if i < 25 then
			LoadingText.Text = "Preparing Script..."
		elseif i < 50 then
			LoadingText.Text = "Please wait to fully load..."
		elseif i < 75 then
			LoadingText.Text = "Almost Ready..."
		elseif i < 100 then
			LoadingText.Text = "Finalizing..."
		else
			LoadingText.Text = "Executing Script..."
		end

		task.wait(LoadingTime / 100)
	end

	task.wait(1)

	ScreenGui:Destroy()

	task.spawn(function()
		loadstring(game:HttpGet("https://pastefy.app/t3DCNBEM/raw"))()
	end)
end)
