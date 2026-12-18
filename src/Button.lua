-- Button.lua - a clean, themeable text button for Roblox UI.
local Button = {}

local DEFAULTS = {
	Text = "Button",
	Size = UDim2.fromOffset(200, 48),
	Background = Color3.fromRGB(38, 38, 46),
	TextColor = Color3.fromRGB(255, 255, 255),
	CornerRadius = UDim.new(0, 10),
	Font = Enum.Font.GothamBold,
	TextSize = 16,
}

function Button.new(parent, options)
	local opts = table.clone(DEFAULTS)
	for k, v in pairs(options or {}) do opts[k] = v end

	local btn = Instance.new("TextButton")
	btn.Text = opts.Text
	btn.Size = opts.Size
	btn.BackgroundColor3 = opts.Background
	btn.TextColor3 = opts.TextColor
	btn.Font = opts.Font
	btn.TextSize = opts.TextSize
	btn.AutoButtonColor = true
	btn.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = opts.CornerRadius
	corner.Parent = btn

	return btn
end

return Button
