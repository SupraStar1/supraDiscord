-- Supra Hub - Discord redirect
-- Shows the Supra Hub Discord invite and copies it to the clipboard.
-- Loadstring: loadstring(game:HttpGet("https://raw.githubusercontent.com/SupraStar1/supraDiscord/refs/heads/main/redirect.lua"))()

local INVITE_URL = "https://discord.gg/2dNHkffzEV"
local GUI_NAME = "SupraDiscordRedirect"

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local okTween, TweenService = pcall(function()
	return game:GetService("TweenService")
end)
if not okTween then
	TweenService = nil
end

-- Carbon palette + Aurora accent (matches the Supra UI).
local C = {
	well = Color3.fromRGB(11, 12, 14),
	panel = Color3.fromRGB(17, 19, 22),
	card = Color3.fromRGB(22, 24, 28),
	cardHi = Color3.fromRGB(31, 35, 43),
	band = Color3.fromRGB(30, 33, 39),
	bandHi = Color3.fromRGB(40, 44, 53),
	line = Color3.fromRGB(44, 49, 58),
	ink = Color3.fromRGB(244, 246, 249),
	dim = Color3.fromRGB(163, 170, 182),
	teal = Color3.fromRGB(18, 201, 172),
	blue = Color3.fromRGB(47, 123, 240),
	white = Color3.fromRGB(255, 255, 255),
}

local FONT_BOLD = Enum.Font.GothamBold
local FONT_MED = Enum.Font.GothamMedium
local FONT_REG = Enum.Font.Gotham

local function addCorner(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = parent
	return corner
end

local function addStroke(parent, color, thickness, transparency)
	local stroke = Instance.new("UIStroke")
	stroke.Color = color
	stroke.Thickness = thickness or 1
	stroke.Transparency = transparency or 0
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = parent
	return stroke
end

local function addTextLimit(label, maxSize, minSize)
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = maxSize
	limit.MinTextSize = minSize
	limit.Parent = label
	return limit
end

local function makeLabel(parent, props)
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.Font = FONT_MED
	label.TextColor3 = C.ink
	label.TextSize = 14
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Center
	for key, value in pairs(props) do
		label[key] = value
	end
	label.Parent = parent
	return label
end

local function makeButton(parent, props)
	local button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.BorderSizePixel = 0
	button.BackgroundColor3 = C.band
	button.Font = FONT_BOLD
	button.TextColor3 = C.ink
	button.TextSize = 12
	button.Text = ""
	for key, value in pairs(props) do
		button[key] = value
	end
	button.Parent = parent
	return button
end

local function copyInvite()
	if type(setclipboard) == "function" then
		local ok = pcall(setclipboard, INVITE_URL)
		if ok then
			return true
		end
	end
	if type(toclipboard) == "function" then
		local ok = pcall(toclipboard, INVITE_URL)
		if ok then
			return true
		end
	end
	return false
end

local function buildGui()
	local gui = Instance.new("ScreenGui")
	gui.Name = GUI_NAME
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 999
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local overlay = Instance.new("Frame")
	overlay.Name = "Overlay"
	overlay.Size = UDim2.fromScale(1, 1)
	overlay.Position = UDim2.fromScale(0, 0)
	overlay.BackgroundColor3 = C.well
	overlay.BackgroundTransparency = 0.32
	overlay.BorderSizePixel = 0
	overlay.Active = true
	overlay.ZIndex = 1
	overlay.Parent = gui

	local card = Instance.new("Frame")
	card.Name = "Card"
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	card.Size = UDim2.fromOffset(500, 252)
	card.BackgroundColor3 = C.card
	card.BorderSizePixel = 0
	card.Active = true
	card.ZIndex = 2
	card.Parent = overlay
	addCorner(card, 18)
	addStroke(card, C.line, 1, 0.1)

	local wash = Instance.new("UIGradient")
	wash.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, C.cardHi),
		ColorSequenceKeypoint.new(1, C.card),
	})
	wash.Rotation = 90
	wash.Parent = card

	local scale = Instance.new("UIScale")
	scale.Parent = card

	-- Top row: brand on the left, close on the right.
	local topRow = Instance.new("Frame")
	topRow.Name = "TopRow"
	topRow.BackgroundTransparency = 1
	topRow.Position = UDim2.fromOffset(28, 22)
	topRow.Size = UDim2.new(1, -56, 0, 24)
	topRow.Parent = card

	local dot = Instance.new("Frame")
	dot.Name = "Accent"
	dot.Size = UDim2.fromOffset(8, 8)
	dot.Position = UDim2.fromOffset(0, 8)
	dot.BackgroundColor3 = C.teal
	dot.BorderSizePixel = 0
	dot.Parent = topRow
	addCorner(dot, 999)

	makeLabel(topRow, {
		Name = "Brand",
		Text = "SUPRA HUB",
		Position = UDim2.fromOffset(16, 0),
		Size = UDim2.fromOffset(96, 24),
		Font = FONT_BOLD,
		TextSize = 12,
		TextColor3 = C.ink,
	})

	local tag = makeLabel(topRow, {
		Name = "Tag",
		Text = "DISCORD",
		Position = UDim2.fromOffset(114, 2),
		Size = UDim2.fromOffset(66, 20),
		BackgroundTransparency = 0,
		BackgroundColor3 = C.band,
		Font = FONT_BOLD,
		TextSize = 9,
		TextColor3 = C.dim,
		TextXAlignment = Enum.TextXAlignment.Center,
	})
	addCorner(tag, 999)

	local closeBtn = makeButton(topRow, {
		Name = "Close",
		Text = "CLOSE",
		Position = UDim2.new(1, -58, 0, 0),
		Size = UDim2.fromOffset(58, 24),
		BackgroundColor3 = C.band,
		TextColor3 = C.dim,
		TextSize = 9,
	})
	addCorner(closeBtn, 8)
	closeBtn.MouseEnter:Connect(function()
		closeBtn.BackgroundColor3 = C.bandHi
		closeBtn.TextColor3 = C.ink
	end)
	closeBtn.MouseLeave:Connect(function()
		closeBtn.BackgroundColor3 = C.band
		closeBtn.TextColor3 = C.dim
	end)
	closeBtn.MouseButton1Click:Connect(function()
		pcall(function()
			gui:Destroy()
		end)
	end)

	local title = makeLabel(card, {
		Name = "Title",
		Text = "Keyless scripts are in our Discord",
		Position = UDim2.fromOffset(28, 56),
		Size = UDim2.new(1, -56, 0, 34),
		Font = FONT_BOLD,
		TextSize = 24,
		TextColor3 = C.ink,
		TextScaled = true,
	})
	addTextLimit(title, 24, 15)

	local subtitle = makeLabel(card, {
		Name = "Subtitle",
		Text = "Join the Supra Discord to grab the keyless scripts and updates.",
		Position = UDim2.fromOffset(28, 93),
		Size = UDim2.new(1, -56, 0, 22),
		Font = FONT_REG,
		TextSize = 14,
		TextColor3 = C.dim,
		TextScaled = true,
	})
	addTextLimit(subtitle, 14, 10)

	-- Invite row: selectable URL plus a bright gradient copy button.
	local inviteRow = Instance.new("Frame")
	inviteRow.Name = "InviteRow"
	inviteRow.Position = UDim2.fromOffset(28, 132)
	inviteRow.Size = UDim2.new(1, -56, 0, 58)
	inviteRow.BackgroundColor3 = C.well
	inviteRow.BorderSizePixel = 0
	inviteRow.Parent = card
	addCorner(inviteRow, 13)
	addStroke(inviteRow, C.line, 1, 0.2)

	local inviteBox = Instance.new("TextBox")
	inviteBox.Name = "Invite"
	inviteBox.BackgroundTransparency = 1
	inviteBox.BorderSizePixel = 0
	inviteBox.Position = UDim2.fromOffset(16, 0)
	inviteBox.Size = UDim2.new(1, -146, 1, 0)
	inviteBox.Font = FONT_BOLD
	inviteBox.TextSize = 16
	inviteBox.TextColor3 = C.ink
	inviteBox.TextXAlignment = Enum.TextXAlignment.Left
	inviteBox.TextYAlignment = Enum.TextYAlignment.Center
	inviteBox.Text = INVITE_URL
	inviteBox.TextEditable = false
	inviteBox.ClearTextOnFocus = false
	inviteBox.PlaceholderText = ""
	inviteBox.Parent = inviteRow
	inviteBox.Focused:Connect(function()
		inviteBox.SelectionStart = 1
		inviteBox.CursorPosition = #INVITE_URL + 1
	end)

	local copyBtn = makeButton(inviteRow, {
		Name = "Copy",
		Text = "COPY INVITE",
		Position = UDim2.new(1, -124, 0, 11),
		Size = UDim2.fromOffset(110, 36),
		Font = FONT_BOLD,
		TextSize = 11,
		TextColor3 = C.well,
	})
	addCorner(copyBtn, 9)
	local copyFill = Instance.new("UIGradient")
	copyFill.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, C.teal),
		ColorSequenceKeypoint.new(1, C.blue),
	})
	copyFill.Rotation = 0
	copyFill.Parent = copyBtn

	local status = makeLabel(card, {
		Name = "Status",
		Text = "",
		Position = UDim2.fromOffset(28, 203),
		Size = UDim2.new(1, -56, 0, 20),
		Font = FONT_MED,
		TextSize = 13,
		TextColor3 = C.dim,
		TextScaled = true,
	})
	addTextLimit(status, 13, 9)

	local function resetCopyLabelSoon()
		task.delay(1.4, function()
			if copyBtn.Parent then
				copyBtn.Text = "COPY INVITE"
			end
		end)
	end

	local function announceCopied(copied, manual)
		if copied then
			status.Text = manual and "Copied again. Paste it in Discord or your browser."
				or "Invite copied. Paste it in Discord or your browser."
			status.TextColor3 = C.teal
			if manual then
				copyBtn.Text = "COPIED"
				resetCopyLabelSoon()
			end
		else
			status.Text = "Clipboard unavailable - select the invite above and press Ctrl+C."
			status.TextColor3 = C.dim
		end
	end

	copyBtn.MouseButton1Click:Connect(function()
		announceCopied(copyInvite(), true)
	end)

	local function applyScale()
		local viewport = Vector2.new(1280, 720)
		pcall(function()
			viewport = workspace.CurrentCamera.ViewportSize
		end)
		local factor = math.clamp(math.min(viewport.X / 900, viewport.Y / 600), 0.62, 1.08)
		scale.Scale = factor
	end
	applyScale()
	pcall(function()
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			if scale.Parent then
				applyScale()
			end
		end)
	end)

	return gui, overlay, card, function()
		-- Copy immediately once the card is actually attached to a parent.
		announceCopied(copyInvite(), false)
	end
end

local function playIntro(overlay, card)
	if not TweenService then
		return
	end
	pcall(function()
		overlay.BackgroundTransparency = 1
		card.Position = UDim2.fromScale(0.5, 0.535)
		TweenService:Create(
			overlay,
			TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ BackgroundTransparency = 0.32 }
		):Play()
		TweenService:Create(
			card,
			TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			{ Position = UDim2.fromScale(0.5, 0.5) }
		):Play()
	end)
end

local function mount(parent)
	local existing = nil
	pcall(function()
		existing = parent:FindFirstChild(GUI_NAME)
	end)
	local ok, gui, overlay, card, autoCopy = pcall(buildGui)
	if not ok or not gui then
		return false
	end
	local linked = pcall(function()
		gui.Parent = parent
	end)
	if not linked then
		pcall(function()
			gui:Destroy()
		end)
		return false
	end
	if existing and existing ~= gui then
		pcall(function()
			existing:Destroy()
		end)
	end
	if autoCopy then
		autoCopy()
	end
	playIntro(overlay, card)
	return true
end

local function collectParents()
	local parents = {}
	local seen = {}
	local function add(parent)
		if parent and not seen[parent] then
			seen[parent] = true
			table.insert(parents, parent)
		end
	end

	if type(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok then
			add(hui)
		end
	end

	local okCore, coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	if okCore then
		add(coreGui)
	end

	if localPlayer then
		local okPlayerGui, playerGui = pcall(function()
			return localPlayer:WaitForChild("PlayerGui", 10)
		end)
		if okPlayerGui then
			add(playerGui)
		end
	end

	return parents
end

for _, parent in ipairs(collectParents()) do
	if mount(parent) then
		break
	end
end
