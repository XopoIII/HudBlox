--!strict
--- A minimal first-frame surface for an early loader: a safe-area ScreenGui, one full-bleed frame and
--- a version slot in the lower-right corner.
---
---     const First = require("./First")
---     const splash = First.mount(playerGui, { name = "Splash", color = Color3.fromRGB(20, 20, 24) })
---     Native.text(splash.frame, "Fish a Little", 40, { align = Enum.TextXAlignment.Center })
---     splash.setVersion("v1")
---
--- It deliberately requires only `SafeArea` (and through it `Layout`/`Measure`): no Host, Theme,
--- Dialog or Native. `SafeArea.screen` makes the safe-area ScreenGui, the host paints its own poster
--- in `frame`, and the kit owns only the version slot. A version is a game string: the host formats
--- it and calls `setVersion`, which hides the slot for an empty string.
const Measure = require("./Measure")
const SafeArea = require("./SafeArea")

const First = {}

export type Options = {
	name: string,
	color: Color3?,
	transparency: number?,
	version: string?,
	versionColor: Color3?,
	versionSize: number?,
}

export type Slot = { read x: number, read y: number, read width: number, read height: number }

export type FirstHandle = {
	gui: ScreenGui,
	frame: Frame,
	version: TextLabel,
	setVersion: (string) -> (),
	destroy: () -> (),
}

First.VERSION_WIDTH = 96
First.VERSION_HEIGHT = 18
First.VERSION_MARGIN = Measure.EDGE

--> The version label's box in gui pixels, anchored to the lower-right corner and never past an edge.
function First.versionSlot(width: number, height: number): Slot
	const x = math.max(0, width - First.VERSION_MARGIN - First.VERSION_WIDTH)
	const y = math.max(0, height - First.VERSION_MARGIN - First.VERSION_HEIGHT)
	return { x = x, y = y, width = First.VERSION_WIDTH, height = First.VERSION_HEIGHT }
end

--> Mounts the surface. The host owns the frame's poster children and destroys the handle when done.
function First.mount(parent: Instance, options: Options): FirstHandle
	const gui = SafeArea.screen(parent, options.name)
	const frame = Instance.new("Frame")
	frame.Name = "Poster"
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundColor3 = options.color or Color3.fromRGB(18, 18, 21)
	frame.BackgroundTransparency = options.transparency or 0
	frame.BorderSizePixel = 0
	frame.ZIndex = 1
	frame.Parent = gui
	const version = Instance.new("TextLabel")
	version.Name = "Version"
	version.BackgroundTransparency = 1
	version.BorderSizePixel = 0
	version.Text = options.version or ""
	version.TextColor3 = options.versionColor or Color3.fromRGB(255, 255, 255)
	version.TextSize = options.versionSize or 12
	version.TextXAlignment = Enum.TextXAlignment.Right
	version.TextYAlignment = Enum.TextYAlignment.Bottom
	version.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium)
	version.Visible = version.Text ~= ""
	version.ZIndex = 2
	version.Parent = gui
	const function place()
		const slot = First.versionSlot(gui.AbsoluteSize.X, gui.AbsoluteSize.Y)
		version.Position = UDim2.fromOffset(slot.x, slot.y)
		version.Size = UDim2.fromOffset(slot.width, slot.height)
	end
	const stop = SafeArea.bind(gui, place)
	const function setVersion(text: string)
		version.Text = text
		version.Visible = text ~= ""
	end
	const function destroy()
		stop()
		gui:Destroy()
	end
	return {
		gui = gui,
		frame = frame,
		version = version,
		setVersion = setVersion,
		destroy = destroy,
	}
end

return First
