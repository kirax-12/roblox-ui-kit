# roblox-ui-kit

Small, dependency-free Luau UI components for Roblox games: a themeable
button, queued toast notifications, and a confirmation modal. Written for
real shipped games (summit/hangout/fishing titles with 150k+ visits), not
as a framework — copy the modules you need into `ReplicatedStorage`.

## Components

| Module | What it does |
| --- | --- |
| `src/Button.lua` | Rounded text button with sensible defaults, overridable per call |
| `src/Toast.lua` | Slide-in toasts, queued so messages never stack on each other |
| `src/Modal.lua` | Dimmed-backdrop confirm/cancel modal with callback |

## Use

```lua
local Button = require(game.ReplicatedStorage.UI.Button)
local Toast = require(game.ReplicatedStorage.UI.Toast)
local Modal = require(game.ReplicatedStorage.UI.Modal)

local gui = player.PlayerGui:WaitForChild("ScreenGui")
local btn = Button.new(gui, { Text = "Play" })
btn.MouseButton1Click:Connect(function()
	Modal.confirm(gui, "Teleport?", "Go to the summit?", function()
		Toast.show(gui, "Teleporting...")
	end)
end)
```

## License

MIT — see [LICENSE](LICENSE).
