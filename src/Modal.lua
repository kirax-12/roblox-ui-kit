-- Modal.lua - dimmed-backdrop confirmation modal with confirm/cancel.
local Modal = {}

function Modal.confirm(gui, title, body, onConfirm)
	local backdrop = Instance.new("Frame")
	backdrop.Size = UDim2.fromScale(1, 1)
	backdrop.BackgroundColor3 = Color3.new(0, 0, 0)
	backdrop.BackgroundTransparency = 0.45
	backdrop.BorderSizePixel = 0
	backdrop.Parent = gui

	local panel = Instance.new("Frame")
	panel.Size = UDim2.fromOffset(360, 200)
	panel.Position = UDim2.new(0.5, -180, 0.5, -100)
	panel.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
	panel.Parent = backdrop
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 14)
	corner.Parent = panel

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Text = title
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 20
	titleLabel.TextColor3 = Color3.new(1, 1, 1)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Size = UDim2.new(1, -32, 0, 32)
	titleLabel.Position = UDim2.fromOffset(16, 16)
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Parent = panel

	local bodyLabel = Instance.new("TextLabel")
	bodyLabel.Text = body
	bodyLabel.Font = Enum.Font.Gotham
	bodyLabel.TextSize = 15
	bodyLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
	bodyLabel.BackgroundTransparency = 1
	bodyLabel.TextWrapped = true
	bodyLabel.Size = UDim2.new(1, -32, 0, 72)
	bodyLabel.Position = UDim2.fromOffset(16, 54)
	bodyLabel.TextXAlignment = Enum.TextXAlignment.Left
	bodyLabel.TextYAlignment = Enum.TextYAlignment.Top
	bodyLabel.Parent = panel

	local function makeButton(text, x, color, callback)
		local btn = Instance.new("TextButton")
		btn.Text = text
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 15
		btn.TextColor3 = Color3.new(1, 1, 1)
		btn.BackgroundColor3 = color
		btn.Size = UDim2.fromOffset(152, 40)
		btn.Position = UDim2.fromOffset(x, 144)
		btn.Parent = panel
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 10)
		c.Parent = btn
		btn.MouseButton1Click:Connect(function()
			backdrop:Destroy()
			if callback then callback() end
		end)
	end

	makeButton("Cancel", 16, Color3.fromRGB(70, 70, 82), nil)
	makeButton("Confirm", 192, Color3.fromRGB(90, 140, 255), onConfirm)
	return backdrop
end

return Modal
