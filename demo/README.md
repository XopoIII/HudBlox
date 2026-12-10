# The demo place

A place to look at the kit in, on a device or in Studio's device emulator, before installing
anything: the README's top line with a wallet that ticks, a reward flying into it, a dialog with
tabs behind a button that wears a count, and a clock in the corner. It needs no assets: every icon
is the icon resolver's tinted disc.

`default.project.json` maps the kit's `src/` to `ReplicatedStorage.HudBlox`, as a game has it after
installing the package, and [`Demo.client.luau`](Demo.client.luau) to `StarterPlayerScripts`. The
script is example code: it is formatted, linted and type-checked against the kit under both type
solvers on every push, and the place is built and read back
([`tests/DemoPlace.luau`](../tests/DemoPlace.luau)). None of that runs it: what it looks like is
seen only in Roblox.

The demo is the repository's and is not published: the pesde package holds `src/` only
(`scripts/check-package.sh` fails if anything else gets in).

## Open it

`rokit install` in the repository's root installs the pinned rojo with the rest of the toolchain.
Then either:

- **Build the place and open it.** `sh scripts/build-demo.sh` writes `build/demo.rbxl` (git
  ignores it). Open it in Studio and press Play.
- **Serve it into an open place.** `rojo serve demo`, then in Studio open an empty baseplate,
  connect the Rojo plugin and press Play. An edit to `src/` or to the script is in the place on
  the next Play.

For a phone or a tablet, use Studio's device emulator, or publish the built place to a test
experience and join it from the device.

## Check the resized close

`Native.iconButton` builds a 36 × 36 plate and `DialogHeader` resizes it to the 44 px hit target.
Its corner is a `UICorner` scale, so it is a circle at both sizes. After `sh scripts/build-demo.sh`,
open `build/demo.rbxl`, press Play, open the Bag dialog and run this in the Command Bar with its
context set to Client:

```lua
local Players = game:GetService("Players")
local HudBlox = require(game:GetService("ReplicatedStorage").HudBlox)
local half = UDim.new(0.5, 0)

local close = Players.LocalPlayer.PlayerGui.Bag.Panel.Header.Close
assert(close.Size == UDim2.fromOffset(44, 44), "expected a 44 × 44 close")
assert(close.UICorner.CornerRadius == half, "the resized close must use a relative half radius")

local host = Instance.new("Frame")
host.BackgroundTransparency = 1
host.Size = UDim2.fromOffset(36, 36)
host.Parent = Players.LocalPlayer.PlayerGui
local default = HudBlox.Native.iconButton(host, "x")
assert(default.Size == UDim2.fromOffset(36, 36), "expected a 36 × 36 default icon")
assert(default.UICorner.CornerRadius == half, "the default icon must use a relative half radius")
host:Destroy()
print("round icons: dialog close 44 × 44 and default 36 × 36, UICorner scale 0.5")
```

Both plates are circles: a 22 px radius at 44 and an 18 px radius at 36. This is the drawn check
the specs cannot take: they do not render an Instance.

## What it shows

| Look at | By | The kit's part |
| --- | --- | --- |
| The row shares the line of Roblox's own buttons and stays out of a notch; it fits itself again when the window is resized or the device turned | resizing, the emulator's devices | `SafeArea`, `TopBar` |
| The wallet earns once a second and the row does not move as the number changes | watching it | `Pill` (pinned widths) |
| Eight coins burst from the shop button and fly into the wallet; the number counts each as it lands and the capsule pulses | the green button | `Flight`, `FlightPath` |
| The round buttons squash on a press | any of them | `Button` |
| The left button stands just past Roblox's own and wears a "3" until the dialog has been opened once | the purple button | `TopBar`, `Badge` |
| The dialog: backdrop, pop-in, tabs, a footer button; it closes by its X, a tap outside, the footer's button, a gamepad's B | the purple button | `Dialog`, `Tabs`, `Native` |
| Character movement stops on every input while the dialog is open; close releases only the demo token | opening/closing the dialog on keyboard, touch or gamepad | `TouchControls.hold`, independent of Dialog's legacy set bit |
| The clock in the bottom right corner stands above the jump button on a phone and steps aside while the dialog is up | opening the dialog | `Indicator`, `TouchClearance` |
| On a gamepad: D-pad down puts a ring on the shop button, D-pad right opens the dialog, the ring stays inside the dialog while it is up, and the output prints each act | a gamepad, or `Workspace:SetAttribute("PadCheck", true)` in Studio | `PadMenu`, `Focus`, `Ring`, `PadGlyph`, `Host` |

If the row ever wraps to a second line, the kit warns in the output: look there on the narrowest
device you try.

## What it does not show

- `Backpack` and `HotbarCover`: they draw a game's own Tools, and the demo has none.
- `Rtl`: the demo reads left to right.
- `Band`: nothing stands at the bottom of the demo's screen for a read-out to clear.
- A one-line facade (`icon("shop"):setLabel("Shop")`). The kit's shape is the point: the ids, the
  text and the theme are the game's, and the README's top line is already a table of icons and one
  connection per thing that opens; a wrapper here would teach the opposite of what the package is.
  A game that wants one writes it in a dozen lines over the public API.
