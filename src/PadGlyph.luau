--!strict
--- The picture of a gamepad's button, as the player's own pad draws it (the engine's
--- `GetImageForKeyCode`: an Xbox pad's B, a PlayStation pad's circle), so no hint ever names a
--- button in words.
---
--- Every cap mounts on an opaque dark plate with a crisp border and `ScaleType.Fit`, so neither
--- cut-out face discs nor outline bumper/trigger glyphs bleed through onto light or dark surfaces.
--- Bumpers and triggers widen to a rounded pill (`BUMPER_ASPECT`) so two-letter labels stay clear.
--- A D-pad's way is an opaque disc with a crisp directional arrow rather than the engine's cross.
---
--- A cap is a small picture pinned to a control, there only while the player is on a gamepad
--- (`PadInput`). What shape and dimensions a key's cap has are `PadGlyph.shape` and
--- `PadGlyph.dimensions`, plain data, so they are specs.
const PadInput = require("./PadInput")

const PadGlyph = {}

--- The opaque plate behind every glyph, and the crisp rim round it, as red, green and blue of 255.
PadGlyph.PLATE = { 22, 24, 30 }
PadGlyph.EDGE = { 220, 224, 232 }
--- Width-to-height ratio of a bumper or trigger pill cap.
PadGlyph.BUMPER_ASPECT = 1.4
--- The arrow on a D-pad's way.
PadGlyph.ARROWS = { DPadUp = "\u{25B2}", DPadDown = "\u{25BC}", DPadLeft = "\u{25C0}", DPadRight = "\u{25B6}" }

export type Shape = "face" | "bumper" | "way"

--> The shape of the cap of the key named `name`: "way" for a D-pad's way, "bumper" for a bumper or
--> a trigger (the engine draws a bar), "face" for the rest (a disc).
function PadGlyph.shape(name: string): Shape
	if PadGlyph.ARROWS[name] then
		return "way"
	end
	const bar = { ButtonL1 = true, ButtonR1 = true, ButtonL2 = true, ButtonR2 = true }
	return if bar[name] then "bumper" else "face"
end

--> The width and height in pixels of a cap of `name` at height `size`.
function PadGlyph.dimensions(name: string, size: number): (number, number)
	if PadGlyph.shape(name) == "bumper" then
		return math.round(size * PadGlyph.BUMPER_ASPECT), size
	end
	return size, size
end

-- A frame of `size` share of the cap at `centre`, rounded by `round`, under the picture or over it.
const function part(cap: Frame, name: string, size: Vector2, centre: Vector2, round: UDim, z: number): Frame
	const frame = Instance.new("Frame")
	frame.Name = name
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromScale(centre.X, centre.Y)
	frame.Size = UDim2.fromScale(size.X, size.Y)
	frame.BorderSizePixel = 0
	frame.ZIndex = z
	const corner = Instance.new("UICorner")
	corner.CornerRadius = round
	corner.Parent = frame
	frame.Parent = cap
	return frame
end

-- Crisp border framing the opaque plate against both dark and light UI surfaces.
const function edge(frame: Frame, size: number)
	const stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(PadGlyph.EDGE[1], PadGlyph.EDGE[2], PadGlyph.EDGE[3])
	stroke.Thickness = math.max(1, size / 16)
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = frame
end

--> A `size`-pixel-tall picture of `code` inside `parent`, named "PadCap" and placed by the caller.
function PadGlyph.cap(parent: GuiObject, code: Enum.KeyCode, size: number): Frame
	const cap = Instance.new("Frame")
	cap.Name = "PadCap"
	-- the key it says, by name: what the ring reads to draw it again over its outline (`Ring.say`)
	cap:SetAttribute("PadKey", code.Name)
	cap.BackgroundTransparency = 1
	const width, height = PadGlyph.dimensions(code.Name, size)
	cap.Size = UDim2.fromOffset(width, height)
	const z = parent.ZIndex + 10
	cap.ZIndex = z
	const shape = PadGlyph.shape(code.Name)
	const middle = Vector2.new(0.5, 0.5)
	const bar = shape == "bumper"
	const plate = part(cap, "Plate", Vector2.one, middle, UDim.new(if bar then 0.3 else 0.5, 0), z)
	plate.BackgroundColor3 = Color3.fromRGB(PadGlyph.PLATE[1], PadGlyph.PLATE[2], PadGlyph.PLATE[3])
	plate.BackgroundTransparency = 0
	edge(plate, size)
	local picture: ImageLabel? = nil
	if shape == "way" then
		const arrow = Instance.new("TextLabel")
		arrow.Name = "Arrow"
		arrow.BackgroundTransparency = 1
		arrow.AnchorPoint = middle
		arrow.Position = UDim2.fromScale(0.5, 0.5)
		arrow.Size = UDim2.fromScale(0.7, 0.7)
		arrow.Text = PadGlyph.ARROWS[code.Name]
		arrow.TextColor3 = Color3.new(1, 1, 1)
		arrow.TextScaled = true
		arrow.Font = Enum.Font.GothamBold
		arrow.ZIndex = z + 1
		arrow.Parent = plate
	else
		const image = Instance.new("ImageLabel")
		image.Name = "Picture"
		image.BackgroundTransparency = 1
		image.AnchorPoint = middle
		image.Position = UDim2.fromScale(0.5, 0.5)
		image.Size = if bar then UDim2.fromScale(0.92, 0.88) else UDim2.fromScale(0.86, 0.86)
		image.ScaleType = Enum.ScaleType.Fit
		image.ImageColor3 = Color3.new(1, 1, 1)
		image.ZIndex = z + 1
		image.Parent = cap
		picture = image
	end
	const function show()
		const on = PadInput.active()
		cap.Visible = on
		if on and picture then
			picture.Image = game:GetService("UserInputService"):GetImageForKeyCode(code)
		end
	end
	show()
	const stop = PadInput.onChange(show)
	cap.Destroying:Connect(stop)
	cap.Parent = parent
	return cap
end

--- How far a corner's picture stands in from the control's corner, in pixels.
PadGlyph.INSET = 4

--> A cap pinned on the lower right corner of `parent`, its middle `PadGlyph.INSET` in from it: the
--> key that presses that control.
function PadGlyph.corner(parent: GuiObject, code: Enum.KeyCode, size: number): Frame
	const cap = PadGlyph.cap(parent, code, size)
	cap.AnchorPoint = Vector2.new(0.5, 0.5)
	cap.Position = UDim2.new(1, -PadGlyph.INSET, 1, -PadGlyph.INSET)
	return cap
end

return PadGlyph
