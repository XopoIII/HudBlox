--!strict
--- Where a dialog's panel sits and how big it is, for a given screen. Pure arithmetic, so every rule
--- is a spec (`tests/unit/DialogGeometry.luau`); `Dialog` reads the numbers off the engine.
---
--- - **Framed** (a screen with room): the panel is capped by the caller's width and height and
---   centred on the device, with equal air above and below (`MARGIN_TOP_F` of the usable height, at
---   least `MARGIN_TOP_MIN`).
--- - **Under the strip** (too short to frame, tall enough to spare Roblox's top bar): the panel
---   starts below the platform's buttons, the same air under it.
--- - **Full height** (a landscape phone): the margins would eat the panel, so it takes the device
---   less `TIGHT_MARGIN` top and bottom.
---
--- **Never over the top row.** Whatever the mode, a panel starts below Roblox's strip and below the
--- kit's own row of buttons beside it (`TOP_ROW_BOTTOM`), and gives up that much height rather than
--- overlap: on a phone a dialog that shared that band covered the buttons at the top.
---
--- The switch is the screen's measured height, never whether it has touch, so a device emulator
--- shows exactly what a phone gets.
---
--- **The bottom band** is whatever a game keeps at the bottom of the screen (a hotbar). Where the
--- screen has room the panel keeps above it. Where it has not (a landscape phone) the panel takes
--- the height it needs and says so (`clearsBottom` false), and the game hides the band while the
--- dialog is up.
const Measure = require("./Measure")

const DialogGeometry = {}

DialogGeometry.MARGIN_TOP_F = 0.045
DialogGeometry.MARGIN_SIDE_F = 0.10
DialogGeometry.MARGIN_TOP_MIN = 12
DialogGeometry.MARGIN_SIDE_MIN = 16
--- Below these the rows of a dialog stop fitting at all.
DialogGeometry.CARD_W_MIN = 280
DialogGeometry.CARD_H_MIN = 240
DialogGeometry.TIGHT_MARGIN = 12
--- A screen this tall below Roblox's strip can give the strip away and still hold a real panel
--- (measured on an 835 x 679 desktop window).
DialogGeometry.STRIP_CLEAR_MIN = 440
--- Where the kit's own top row ends: `Measure.TOP` and a capsule's height.
DialogGeometry.TOP_ROW_BOTTOM = Measure.TOP + Measure.HEIGHT
--- Air between that row and a panel.
DialogGeometry.ROW_GAP = 8
--- Air between a sheet's top-line controls and its divider.
DialogGeometry.SHEET_DIVIDER_GAP = 4

--- What a game keeps at the bottom of the screen.
export type Bottom = {
	--- The height it takes, a gap included.
	band: number,
	--- The least a panel must keep above it for the band to stay shown.
	room: number,
}

export type Frame = {
	--- The panel's size in pixels.
	width: number,
	height: number,
	--- The panel's top edge. It is centred sideways.
	top: number,
	--- Whether the panel ends above the bottom band; if not, it covers it.
	clearsBottom: boolean,
	--- Whether the panel is laid flush, with only the tight margins a screen too short to frame a
	--- dialog can spare, rather than framed with air round it. A dialog asked for a sheet fills the
	--- whole screen exactly here (`Dialog`'s `sheet`).
	tight: boolean,
}

--> The panel on a screen `width` by `height` (an edge-to-edge ScreenGui that ignores the gui inset)
--> under a platform strip `strip` tall; no wider than `maxW` and no taller than `maxH`. `bottom` is
--> the game's bottom band, if it has one.
-->
--> The panel always starts below the strip, so its header never shares a line with Roblox's own
--> buttons and needs no step aside.
function DialogGeometry.layout(
	width: number,
	height: number,
	strip: number,
	maxW: number,
	maxH: number,
	bottom: Bottom?
): Frame
	-- The panel never starts above this: the strip, and the kit's row beside it.
	const clear = math.max(strip, DialogGeometry.TOP_ROW_BOTTOM) + DialogGeometry.ROW_GAP
	-- Everything below works in the screen above the bottom band, when it keeps room.
	local clearsBottom = true
	local band = 0
	if bottom then
		const room = height - strip - bottom.band - DialogGeometry.MARGIN_TOP_MIN * 2
		clearsBottom = room >= bottom.room
		band = if clearsBottom then bottom.band else 0
	end
	const viewH = height - band
	const usableH = height - strip - band
	const side = math.max(DialogGeometry.MARGIN_SIDE_MIN, width * DialogGeometry.MARGIN_SIDE_F, (width - maxW) * 0.5)
	const w = math.max(width - side * 2, DialogGeometry.CARD_W_MIN)

	const margin = math.max(DialogGeometry.MARGIN_TOP_MIN, usableH * DialogGeometry.MARGIN_TOP_F)
	local h: number
	local top: number
	-- Whether this screen is too short to frame the panel: it is laid flush instead. A sheet asks
	-- exactly this.
	local flush = false
	if usableH - margin * 2 < maxH then
		const below = viewH - strip - margin * 2
		if below >= DialogGeometry.STRIP_CLEAR_MIN then
			h = math.min(math.max(below, DialogGeometry.CARD_H_MIN), maxH)
			top = strip + (viewH - strip - h) * 0.5
		else
			const tight = DialogGeometry.TIGHT_MARGIN
			h = math.min(math.max(viewH - tight * 2, 0), maxH)
			top = tight
			flush = true
		end
	else
		-- Centred on the device, not on the area under the strip: the strip is at the top only, and
		-- centring below it left twice the air above.
		h = math.min(math.max(usableH - margin * 2, DialogGeometry.CARD_H_MIN), maxH)
		top = (viewH - h) * 0.5
	end

	-- Below the strip and the row: the bottom edge stays where it was.
	if top < clear then
		h = math.max(h - (clear - top), 0)
		top = clear
	end

	return {
		width = math.floor(w),
		height = math.floor(h),
		top = math.floor(top),
		clearsBottom = clearsBottom,
		tight = flush,
	}
end

--> `layout` at Roblox's scale `scale` of its bar (`SafeArea.chromeScale`), the screen, the strip and
--> the band in pixels: the panel laid out in points `scale` pixels each, so drawn at that scale it
--> is as much larger as Roblox's own bar and still fits. Its size in points, its top in pixels. A
--> scale that is not above 0 is 1.
function DialogGeometry.scaled(
	width: number,
	height: number,
	strip: number,
	maxW: number,
	maxH: number,
	bottom: Bottom?,
	scale: number
): Frame
	const s = if scale > 0 then scale else 1
	const band: Bottom? = if bottom then { band = bottom.band / s, room = bottom.room / s } else nil
	const frame = DialogGeometry.layout(width / s, height / s, strip / s, maxW, maxH, band)
	return {
		width = frame.width,
		height = frame.height,
		top = math.floor(frame.top * s),
		clearsBottom = frame.clearsBottom,
		tight = frame.tight,
	}
end

--> A page's panel: the whole of a screen `width` by `height`, less nothing, at `scale` — it begins
--> at the device's own top edge and shares the line of Roblox's buttons, which is what a page is for.
--> The game's own line keeps clear of the capsules it does not own (`SafeArea.insetMinX`). A sheet's
--> panel is the same rectangle: what it draws on the line is `Dialog`'s, not the arithmetic's.
function DialogGeometry.page(width: number, height: number, scale: number): Frame
	const divisor = if scale > 0 then scale else 1
	return {
		width = math.floor(width / divisor),
		height = math.floor(height / divisor),
		top = 0,
		clearsBottom = true,
		tight = true,
	}
end

--> Where a sheet's header ink begins inside the panel's side padding: `Measure.GAP` past Roblox's own
--> capsules whenever any share the line, matching `Layout.leftStart`, and flush with the panel's
--> side padding when none do.
function DialogGeometry.sheetHeaderLeft(free: number, side: number): number
	if free <= 0 then
		return 0
	end
	return math.max(0, free + Measure.GAP - side)
end

--> Where a sheet's horizontal divider sits, in the panel's points: below the top-line capsules with
--> `SHEET_DIVIDER_GAP` of clearance so the rule never cuts across their bottom edges.
function DialogGeometry.sheetDividerY(): number
	return DialogGeometry.TOP_ROW_BOTTOM + DialogGeometry.SHEET_DIVIDER_GAP
end

--> Where a sheet's body begins, in the panel's points: `ROW_GAP` below its divider so content never
--> leans on the rule, matching framed dialogs.
function DialogGeometry.sheetBodyTop(): number
	return DialogGeometry.sheetDividerY() + 1 + DialogGeometry.ROW_GAP
end

--> Extra inset inside `side` so a right-anchored sheet close button sits flush at `Measure.EDGE`.
function DialogGeometry.sheetHeaderRight(side: number): number
	return math.max(0, Measure.EDGE - math.max(0, side))
end

--> Width a right-anchored close button plus any shifted top-bar capsules take from the title row.
function DialogGeometry.rightCloseTitleTrim(hit: number, gap: number, reserve: number): number
	return math.max(0, hit) + math.max(0, gap) + math.max(0, reserve)
end

--> TopBar `rightReserve` width needed to shift top-right capsules clear of a rightmost close button.
function DialogGeometry.rightCloseReserve(hit: number): number
	return math.max(hit, Measure.HEIGHT) + Measure.GAP
end

return DialogGeometry
