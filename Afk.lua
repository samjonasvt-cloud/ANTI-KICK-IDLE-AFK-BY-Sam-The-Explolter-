-- Single-file AFK | Credit | Social GUI (client only)
local Players = game:GetService("Players")

local player = Players.LocalPlayer

local BG = Color3.fromRGB(25, 27, 35)
local BAR = Color3.fromRGB(38, 41, 53)
local ACCENT = Color3.fromRGB(88, 101, 242)
local WHITE = Color3.new(1, 1, 1)

local function make(class, props, parent)
	local obj = Instance.new(class)
	for k, v in pairs(props) do obj[k] = v end
	obj.Parent = parent
	return obj
end

local function corner(obj)
	make("UICorner", {CornerRadius = UDim.new(0, 8)}, obj)
end

local function label(parent, text, y, height)
	return make("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextColor3 = WHITE,
		Font = Enum.Font.GothamBold, TextScaled = true,
		Position = UDim2.new(0.05, 0, y, 0), Size = UDim2.new(0.9, 0, height, 0),
	}, parent)
end

local function button(parent, text, pos, size)
	local b = make("TextButton", {
		Text = text, TextColor3 = WHITE, BackgroundColor3 = ACCENT,
		Font = Enum.Font.GothamBold, TextSize = 18,
		Position = pos, Size = size,
	}, parent)
	corner(b)
	return b
end

local gui = make("ScreenGui", {Name = "AFKGui", ResetOnSpawn = false}, player:WaitForChild("PlayerGui"))

local window = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromScale(0.6, 0.6), BackgroundColor3 = BG,
}, gui)
corner(window)
make("UISizeConstraint", {MaxSize = Vector2.new(520, 340)}, window)

local toggle = button(gui, "Menu", UDim2.new(0, 10, 0.5, 0), UDim2.fromOffset(70, 40))
toggle.Activated:Connect(function() window.Visible = not window.Visible end)

-- Top bar: AFK | Credit | Social
local bar = make("Frame", {Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = BAR}, window)
corner(bar)

local pages, tabs = {}, {}

local function show(name)
	for n, page in pairs(pages) do
		page.Visible = (n == name)
		tabs[n].BackgroundColor3 = (n == name) and ACCENT or BAR
	end
end

for i, name in ipairs({"AFK", "Credit", "Social"}) do
	tabs[name] = button(bar, name, UDim2.new((i - 1) / 3, 3, 0, 4), UDim2.new(1 / 3, -6, 1, -8))
	pages[name] = make("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 44), Size = UDim2.new(1, 0, 1, -44),
	}, window)
	tabs[name].Activated:Connect(function() show(name) end)
end

-- AFK page
local status = label(pages.AFK, "You are not AFK", 0.1, 0.15)
local timer = label(pages.AFK, "Press start to go AFK", 0.32, 0.12)
local start = button(pages.AFK, "Start AFK", UDim2.fromScale(0.25, 0.5), UDim2.fromScale(0.5, 0.2))
local isAfk = false

local session = 0 -- stops an old timer after Stop is pressed

start.Activated:Connect(function()
	isAfk = not isAfk
	session = session + 1
	local mine = session
	status.Text = isAfk and "You are AFK" or "You are not AFK"
	start.Text = isAfk and "Stop AFK" or "Start AFK"
	timer.Text = isAfk and "AFK time: 00:00" or "Press start to go AFK"

	task.spawn(function()
		local seconds = 0
		while isAfk and mine == session do
			task.wait(1)
			if not isAfk or mine ~= session then break end
			seconds = seconds + 1
			timer.Text = string.format("AFK time: %02d:%02d", math.floor(seconds / 60), seconds % 60)
		end
	end)
end)

-- Rejoin button (only when the player presses it)
local rejoin = button(pages.AFK, "Rejoin", UDim2.fromScale(0.25, 0.75), UDim2.fromScale(0.5, 0.2))
rejoin.Activated:Connect(function()
	local ok, err = pcall(function()
		game:GetService("TeleportService"):Teleport(game.PlaceId, player)
	end)
	if not ok then warn(err) end
end)

-- Credit page
label(pages.Credit, "Owner: Sam The Exploiter", 0.12, 0.13)
label(pages.Credit, "Co-owner and scripter: Claude", 0.42, 0.13)
label(pages.Credit, "Dumb bot: ChatGPT", 0.72, 0.13)

-- Social page
label(pages.Social, "YouTube: Sam_The_Exploiter", 0.12, 0.13)
label(pages.Social, "Discord: samthehacker", 0.42, 0.13)
label(pages.Social, "Roblox: Samisthereal30", 0.72, 0.13)

show("AFK")

--AFK
-- Combined Anti-AFK & Auto-Rejoin Script
local VirtualUser = game:GetService("VirtualUser")
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local GuiService = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer

-- 1. Anti-AFK Kick Prevention
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
	    VirtualUser:ClickButton2(Vector2.new(0, 0))
		    print("Anti-AFK: Reset idle timer.")
			end)

			-- 2. Auto-Rejoin on Disconnect Prompt
			GuiService.ErrorMessageChanged:Connect(function()
			    task.wait(2) -- Brief delay to allow disconnection state to register
				    print("Disconnection detected! Attempting to rejoin...")
					    
						    if #Players:GetPlayers() <= 1 then
							        -- Rejoin the exact same place ID if in a single-player or private instance
									        TeleportService:Teleport(game.PlaceId, LocalPlayer)
											    else
												        -- Rejoin the same instance using JobId
														        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
																    end
																	end)

																	print("Anti-AFK & Auto-Rejoin script initialized.")
