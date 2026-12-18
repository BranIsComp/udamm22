--// MM2 Loader - made by @ud8a on discord
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ContentProvider = game:GetService("ContentProvider")

local CONFIG = {
	Title = "MM2",
	BadgeText = "Undetected",
	Credit = "@ud8a",
	IconAssetId = 128211807577940,
	DiscordLogoId = 76149982146482, -- decal id
	TintLogoBlack = true,
	SpinSpeed = 90, -- degrees per second
	PcMaxScale = 1.15,
	MobileMaxScale = 0.9, -- lower = smaller on phones
	MobileTopSpace = 70, -- room kept free for the Delta button; raise if it still overlaps
	SnowPc = 18,
	SnowMobile = 10,
	ScriptUrl = "https://raw.githubusercontent.com/BranIsComp/udamm22/refs/heads/main/mm2.lua",
}

local THEME = {
	Card = Color3.fromRGB(17, 18, 22),
	Edge = Color3.fromRGB(44, 47, 56),
	Text = Color3.fromRGB(235, 237, 242),
	Muted = Color3.fromRGB(140, 146, 158),
	Track = Color3.fromRGB(36, 39, 47),
	Blue = Color3.fromRGB(64, 170, 255),
	Green = Color3.fromRGB(70, 235, 105),
	Black = Color3.new(0, 0, 0),
}

local CARD_W, CARD_H = 260, 216
local ICON_Y = 82

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("UD8A_IceWingLoader")
if previous then
	previous:Destroy()
end

local function create(className, props, children)
	local instance = Instance.new(className)
	local parent = props.Parent
	props.Parent = nil
	for key, value in pairs(props) do
		instance[key] = value
	end
	for _, child in ipairs(children or {}) do
		child.Parent = instance
	end
	instance.Parent = parent
	return instance
end

local function corner(radius)
	return create("UICorner", { CornerRadius = radius or UDim.new(1, 0) })
end

local function tween(instance, duration, goal)
	local t = TweenService:Create(
		instance,
		TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		goal
	)
	t:Play()
	return t
end

local function label(props)
	props.BackgroundTransparency = 1
	props.BorderSizePixel = 0
	props.Font = props.Font or Enum.Font.GothamMedium
	props.TextColor3 = props.TextColor3 or THEME.Text
	return create("TextLabel", props)
end

local screenGui = create("ScreenGui", {
	Name = "UD8A_IceWingLoader",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Parent = playerGui,
})

local backdrop = create("Frame", {
	Name = "Backdrop",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = THEME.Black,
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Parent = screenGui,
})

local holder = create("Frame", {
	Name = "Holder",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(CARD_W, CARD_H),
	BackgroundTransparency = 1,
	Parent = backdrop,
})
local fitScale = create("UIScale", { Parent = holder })

local card = create("CanvasGroup", {
	Name = "LoaderCard",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = THEME.Card,
	BorderSizePixel = 0,
	GroupTransparency = 1,
	Parent = holder,
}, { corner(UDim.new(0, 12)) })

local cardStroke = create("UIStroke", {
	Color = THEME.Edge,
	Thickness = 1,
	Transparency = 1,
	Parent = card,
})

local snowLayer = create("Frame", {
	Name = "FallingSnow",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 1,
	Parent = card,
})

label({
	Name = "Title",
	Position = UDim2.fromOffset(0, 14),
	Size = UDim2.new(1, 0, 0, 24),
	Font = Enum.Font.GothamBold,
	Text = CONFIG.Title,
	TextSize = 22,
	ZIndex = 3,
	Parent = card,
})

local icon = create("ImageLabel", {
	Name = "IceWingIcon",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0, ICON_Y),
	Size = UDim2.fromOffset(72, 72),
	BackgroundTransparency = 1,
	ScaleType = Enum.ScaleType.Fit,
	Image = "rbxassetid://" .. CONFIG.IconAssetId,
	ZIndex = 3,
	Parent = card,
})

task.spawn(function()
	pcall(function()
		ContentProvider:PreloadAsync({ icon })
	end)
	if not icon.IsLoaded then
		icon.Image = "rbxthumb://type=Asset&id=" .. CONFIG.IconAssetId .. "&w=420&h=420"
	end
end)

local statusLabel = label({
	Name = "Status",
	Position = UDim2.fromOffset(20, 128),
	Size = UDim2.new(1, -90, 0, 16),
	Text = "Starting",
	TextColor3 = THEME.Muted,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 3,
	Parent = card,
})

local percentLabel = label({
	Name = "Percent",
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -20, 0, 128),
	Size = UDim2.fromOffset(44, 16),
	Text = "0%",
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Right,
	ZIndex = 3,
	Parent = card,
})

local barTrack = create("Frame", {
	Name = "BarTrack",
	Position = UDim2.fromOffset(20, 150),
	Size = UDim2.new(1, -40, 0, 6),
	BackgroundColor3 = THEME.Track,
	BorderSizePixel = 0,
	ZIndex = 3,
	Parent = card,
}, { corner() })

local barFill = create("Frame", {
	Name = "BarFill",
	Size = UDim2.fromScale(0, 1),
	BackgroundColor3 = THEME.Blue,
	BorderSizePixel = 0,
	ZIndex = 4,
	Parent = barTrack,
}, { corner() })

-- Pills: [check] Undetected   [discord] @ud8a
local pillRow = create("Frame", {
	Name = "PillRow",
	Position = UDim2.fromOffset(0, 174),
	Size = UDim2.new(1, 0, 0, 26),
	BackgroundTransparency = 1,
	ZIndex = 3,
	Parent = card,
}, {
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
	}),
})

local function pill(name, order, color)
	return create("Frame", {
		Name = name,
		LayoutOrder = order,
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = pillRow,
	}, {
		corner(),
		create("UIPadding", {
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 12),
		}),
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 5),
		}),
	})
end

local function pillText(parent, text)
	label({
		Name = "Text",
		LayoutOrder = 2,
		Size = UDim2.fromOffset(0, 16),
		AutomaticSize = Enum.AutomaticSize.X,
		Font = Enum.Font.GothamBold,
		Text = text,
		TextColor3 = THEME.Black,
		TextSize = 12,
		ZIndex = 4,
		Parent = parent,
	})
end

local badgePill = pill("BadgePill", 1, THEME.Green)

-- checkmark drawn from two bars so it doesn't depend on font glyphs
local check = create("Frame", {
	Name = "Check",
	LayoutOrder = 1,
	Size = UDim2.fromOffset(14, 14),
	BackgroundTransparency = 1,
	ZIndex = 4,
	Parent = badgePill,
})

local function checkBar(x, y, length, angle)
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(length, 2),
		Rotation = angle,
		BackgroundColor3 = THEME.Black,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = check,
	}, { corner() })
end

checkBar(4, 9, 7, 45)
checkBar(9, 7, 11, -53)
pillText(badgePill, CONFIG.BadgeText)

local discordPill = pill("CreditPill", 2, THEME.Blue)

create("ImageLabel", {
	Name = "DiscordLogo",
	LayoutOrder = 1,
	Size = UDim2.fromOffset(16, 16),
	BackgroundTransparency = 1,
	ScaleType = Enum.ScaleType.Fit,
	Image = "rbxthumb://type=Asset&id=" .. CONFIG.DiscordLogoId .. "&w=150&h=150",
	ImageColor3 = CONFIG.TintLogoBlack and THEME.Black or Color3.new(1, 1, 1),
	ZIndex = 4,
	Parent = discordPill,
})
pillText(discordPill, CONFIG.Credit)

-- Fit to screen and keep clear of the executor button on phones
local isTouch = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

local function updateScale()
	local view = screenGui.AbsoluteSize
	if view.X <= 0 or view.Y <= 0 then
		return
	end
	local topSpace = isTouch and CONFIG.MobileTopSpace or 0
	local fit = math.min((view.X - 24) / CARD_W, (view.Y - topSpace - 12) / CARD_H)
	fitScale.Scale = math.clamp(fit, 0.5, isTouch and CONFIG.MobileMaxScale or CONFIG.PcMaxScale)
	holder.Position = UDim2.new(0.5, 0, 0.5, topSpace / 2)
end

local scaleConn = screenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateScale)
updateScale()

-- Snow
local rng = Random.new()
local flakes = {}

for i = 1, (isTouch and CONFIG.SnowMobile or CONFIG.SnowPc) do
	local size = rng:NextInteger(2, 3)
	local frame = create("Frame", {
		Size = UDim2.fromOffset(size, size),
		Position = UDim2.fromScale(0, -0.1),
		BackgroundColor3 = Color3.fromRGB(220, 240, 255),
		BackgroundTransparency = rng:NextNumber(0.55, 0.8),
		BorderSizePixel = 0,
		Parent = snowLayer,
	}, { corner() })

	flakes[i] = {
		frame = frame,
		x = rng:NextNumber(0.02, 0.98),
		y = rng:NextNumber(-1, 1),
		speed = rng:NextNumber(0.08, 0.18),
	}
end

local renderConn

local function stopAnimation()
	if renderConn then
		renderConn:Disconnect()
		renderConn = nil
	end
	scaleConn:Disconnect()
end

renderConn = RunService.RenderStepped:Connect(function(dt)
	if not screenGui.Parent then
		stopAnimation()
		return
	end

	icon.Rotation = (icon.Rotation + dt * CONFIG.SpinSpeed) % 360
	percentLabel.Text = math.floor(barFill.Size.X.Scale * 100 + 0.5) .. "%"

	for _, flake in ipairs(flakes) do
		flake.y += flake.speed * dt
		if flake.y > 1.04 then
			flake.y = -0.04
			flake.x = rng:NextNumber(0.02, 0.98)
		end
		flake.frame.Position = UDim2.fromScale(flake.x, flake.y)
	end
end)

tween(backdrop, 0.3, { BackgroundTransparency = 0.45 })
tween(card, 0.25, { GroupTransparency = 0 })
tween(cardStroke, 0.25, { Transparency = 0 })

local function closeLoader()
	tween(card, 0.25, { GroupTransparency = 1 })
	tween(cardStroke, 0.25, { Transparency = 1 })
	tween(backdrop, 0.3, { BackgroundTransparency = 1 })
	task.wait(0.31)
	stopAnimation()
	screenGui:Destroy()
end

--// RUN YOUR SCRIPT AFTER LOADER
local fetched = { done = false }

task.spawn(function()
	local ok, body = pcall(function()
		return game:HttpGet(CONFIG.ScriptUrl, true)
	end)
	fetched.ok = ok and type(body) == "string" and #body > 0
	fetched.body = body
	fetched.done = true
end)

task.spawn(function()
	local steps = {
		{ 0.22, "Downloading interface", 1.1 },
		{ 0.48, "Downloading assets", 1.1 },
		{ 0.75, "Syncing", 1.0 },
		{ 0.92, "Loading", 0.85 },
		{ 1.00, "Complete", 0.6 },
	}

	for _, step in ipairs(steps) do
		if not screenGui.Parent then
			return
		end
		statusLabel.Text = step[2]
		tween(barFill, 0.45, { Size = UDim2.fromScale(step[1], 1) })
		task.wait(step[3])
	end

	if not fetched.done then
		statusLabel.Text = "Downloading script"
		local started = os.clock()
		while not fetched.done and screenGui.Parent and os.clock() - started < 20 do
			task.wait(0.1)
		end
	end

	if not screenGui.Parent then
		return
	end

	if not fetched.ok then
		statusLabel.Text = "Download failed"
		warn("[UD8A Loader] Download failed:", fetched.done and tostring(fetched.body) or "timed out")
		task.wait(2.5)
		closeLoader()
		return
	end

	closeLoader()

	local chunk, compileErr = loadstring(fetched.body, "=uda")
	if not chunk then
		warn("[UD8A Loader] Script failed to compile:", compileErr)
		return
	end

	local ok, err = pcall(chunk)
	if not ok then
		warn("[UD8A Loader] Script error:", err)
	end
end)
