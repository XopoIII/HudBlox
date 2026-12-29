--!strict
--- A dialog's title row: the close button on the left as in the Escape menu, the title beside it,
--- and the divider under them. The row is where a framed dialog keeps it, or on the platform's own
--- line when the dialog is a sheet and its panel begins at the device's top edge.
const DialogGeometry = require("./DialogGeometry")
const Native = require("./Native")
const PadGlyph = require("./PadGlyph")
const Rtl = require("./Rtl")
const UiRules = require("./UiRules")

const DialogHeader = {}

--- The height of a framed dialog's header, and the size of a pad's picture on its X.
const Dialog = { HEAD_H = 48, CAP = 20 }

--- Which side of the header holds the close button. Left is the Roblox Escape-menu default.
export type CloseSide = "left" | "right"

--- Where a sheet's header goes, in the panel's own units: the platform's line, and the room kept at
--- each end for what the game does not own.
export type Line = {
	--- The header's top edge, from the panel's top.
	top: number,
	--- The header's height.
	height: number,
	--- The room kept at its left for the platform's own capsules: the header's ink begins there.
	left: number,
	--- The room kept at its right for the game's own corner (shifted capsules when close is right).
	right: number,
	--- Optional right-edge alignment offset inside the panel's side padding (for right close).
	rightEdge: number?,
	--- Optional air between the sheet's header row and its divider.
	dividerGap: number?,
}

export type Header = {
	title: TextLabel,
	close: TextButton,
	--- Puts the header and its divider on `line`, or back where a framed dialog keeps them for nil.
	--- `room` is the panel's own side padding, which the divider spans across.
	fit: (line: Line?) -> (),
}

--> Mounts the header in `panel`, whose side padding is `room`; `minimumHit` is the X's least side.
function DialogHeader.mount(
	panel: Frame,
	title: string,
	minimumHit: number?,
	room: number?,
	headerHeight: number?,
	titleSize: number?,
	headerGap: number?,
	closeSide: CloseSide?
): Header
	const air = room or 0
	const framedH = headerHeight or Dialog.HEAD_H
	const framedGap = headerGap or 0
	const rightClose = closeSide == "right"
	const header = Instance.new("Frame")
	header.Name = "Header"
	header.BackgroundTransparency = 1
	header.Size = UDim2.new(1, 0, 0, framedH)
	header.Parent = panel

	const head = Native.text(header, title, titleSize or Native.TITLE_SIZE, { weight = Enum.FontWeight.Bold })
	head.Name = "Title"
	head.TextWrapped = false
	head.TextTruncate = Enum.TextTruncate.AtEnd
	const hit = math.min(UiRules.hit(minimumHit), framedH)
	head.Size = UDim2.new(1, -hit - 8, 0, framedH)

	const close = Native.iconButton(header, "x")
	close.Name = "Close"
	close.Size = UDim2.fromOffset(hit, hit)
	close.AnchorPoint = Vector2.new(1, 0)
	const framedTop = math.max(0, (framedH - hit) // 2)
	close.Position = UDim2.new(1, 0, 0, framedTop)
	-- The last place a gamepad's focus starts (`Pick`).
	close.SelectionOrder = 1000
	-- Built with the close button at the right and mirrored once when left-closing, whatever the
	-- locale: the X stands on the left as the Escape menu's does unless `closeSide == "right"`.
	if not rightClose then
		Rtl.mirror(header)
	end
	PadGlyph.corner(close, Enum.KeyCode.ButtonB, Dialog.CAP)

	const divider = Instance.new("Frame")
	divider.Name = "Divider"
	divider.BackgroundColor3 = Native.DIVIDER
	divider.BackgroundTransparency = Native.DIVIDER_T
	divider.BorderSizePixel = 0
	divider.Position = UDim2.fromOffset(0, framedH)
	divider.Size = UDim2.new(1, 0, 0, 1)
	divider.Parent = panel

	const function fit(line: Line?)
		const top = if line then line.top else 0
		const height = if line then line.height else framedH
		const left = if line then line.left else 0
		const right = if line then line.right else 0
		const edge = if line and line.rightEdge then line.rightEdge else 0
		header.Position = UDim2.fromOffset(left, top)
		if rightClose then
			header.Size = UDim2.new(1, -(left + edge), 0, height)
			const trim = DialogGeometry.rightCloseTitleTrim(hit, 8, if line then right else 0)
			head.Size = UDim2.new(1, -trim, 0, height)
		else
			header.Size = UDim2.new(1, -(left + right), 0, height)
			head.Size = UDim2.new(1, -hit - 8, 0, height)
		end
		-- Only the X's line moves: its side was fixed at mount. A sheet's X shares the platform's
		-- line; a framed dialog keeps it centred in its own header.
		const place = close.Position
		const y = if line then math.max(0, (height - hit) // 2) else framedTop
		close.Position = UDim2.new(place.X.Scale, place.X.Offset, 0, y)
		-- A sheet's line shares the platform's row; an optional dividerGap keeps the rule clear of the
		-- top-line capsules. A framed header uses framedGap between its content and the divider.
		divider.Position = UDim2.fromOffset(-air, top + height + if line then (line.dividerGap or 0) else framedGap)
		divider.Size = UDim2.new(1, air * 2, 0, 1)
	end

	return { title = head, close = close, fit = fit }
end

return DialogHeader
