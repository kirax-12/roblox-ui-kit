-- Toast.lua - slide-in toast notifications, queued so they never overlap.
local TweenService = game:GetService("TweenService")

local Toast = {}
local queue = {}
local showing = false

local function showNext(gui)
	if showing or #queue == 0 then return end
	showing = true
	local message = table.remove(queue, 1)

	local label = Instance.new("TextLabel")
	label.Text = message
	label.Font = Enum.Font.GothamBold
	label.TextSize = 16
	label.TextColor3 = Color3.new(1, 1, 1)
	label.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
	label.BackgroundTransparency = 0.1
	label.Size = UDim2.fromOffset(320, 44)
	label.Position = UDim2.new(0.5, -160, 0, -60)
	label.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = label

	local slideIn = TweenService:Create(label, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Position = UDim2.new(0.5, -160, 0, 24) })
	slideIn:Play()
	slideIn.Completed:Wait()
	task.wait(2.2)
	local slideOut = TweenService:Create(label, TweenInfo.new(0.3),
		{ Position = UDim2.new(0.5, -160, 0, -60) })
	slideOut:Play()
	slideOut.Completed:Wait()
	label:Destroy()
	showing = false
	showNext(gui)
end

function Toast.show(gui, message)
	table.insert(queue, message)
	task.spawn(showNext, gui)
end

return Toast
