--!strict
--- Roblox's own look for what a game draws as a menu: the Escape menu's see-through panel, its tall
--- buttons with the blue primary, its tiles, and the top bar's capsule.
---
--- The numbers were read off CoreGui (the alert of `PurchasePromptApp`, the top bar) and sampled
--- from a screenshot of the Escape menu on 2026-09-22. Where the alert and the menu disagree the
--- menu wins, because it is what a player opens every session. Nothing here picks a colour of its
--- own: a screen that needs an accent brings it.
const Host = require("./Host")
const Ring = require("./Ring")

const Native = {}

Native.FONT_FAMILY = "rbxasset://fonts/families/BuilderSans.json"
--- Roblox's icon font; a glyph is named, such as "x" or "three-bars-horizontal".
Native.ICON_FAMILY = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"

--- The Escape menu's panel: black, the world showing through it.
Native.SURFACE = Color3.new(0, 0, 0)
Native.SURFACE_T = 0.3
Native.TILE = Color3.fromRGB(25, 26, 31)
Native.PRIMARY = Color3.fromRGB(34, 51, 104)
Native.CAPSULE = Color3.fromRGB(18, 18, 21)
Native.CAPSULE_T = 0.08
Native.TEXT = Color3.fromRGB(247, 247, 248)
Native.BODY = Color3.fromRGB(213, 215, 221)
Native.DIVIDER = Color3.fromRGB(208, 217, 251)
Native.DIVIDER_T = 0.84
--- A dialog dims the world behind it, and its own panel is nearly solid. The Escape menu itself
--- leaves the world undimmed behind a panel at `SURFACE_T`, and a dialog built that way was played
--- for two weeks in the first game: the world showed through so far that the text swam. A strip
--- with no text to read on it (a bar over the world) keeps `SURFACE_T`.
Native.BACKDROP_T = 0.5
Native.MODAL_T = 0.06

Native.CORNER = 10
Native.BUTTON_CORNER = 8
Native.PAD = 24
Native.GAP = 24
Native.BUTTON_H = 48
Native.ICON_BUTTON = 36
Native.TITLE_SIZE = 25
Native.BODY_SIZE = 20

export type Kind = "primary" | "secondary"

export type TextOptions = {
	--- Regular when left out; Bold for a title.
	weight: Enum.FontWeight?,
	--- `Native.TEXT` when left out.
	color: Color3?,
	--- The side a line starts on. Where the game's reader starts when left out (`Host`): left,
	--- or right in a right-to-left locale.
	align: Enum.TextXAlignment?,
}

const function corner(parent: Instance, radius: UDim)
	const round = Instance.new("UICorner")
	round.CornerRadius = radius
	round.Parent = parent
end

--> Builder Sans at `weight`, Regular when left out.
function Native.font(weight: Enum.FontWeight?): Font
	return Font.new(Native.FONT_FAMILY, weight or Enum.FontWeight.Regular)
end

--> A line of text in the native type, as wide as its parent.
function Native.text(parent: Instance, text: string, size: number, options: TextOptions?): TextLabel
	const label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.FontFace = Native.font(options and options.weight)
	label.TextSize = size
	label.TextColor3 = (options and options.color) or Native.TEXT
	label.TextXAlignment = (options and options.align) or Host.rtl().start()
	label.TextWrapped = true
	label.Text = text
	label.Size = UDim2.new(1, 0, 0, size + 6)
	label.Parent = parent
	return label
end

--> The menu's button, as wide as its parent: primary is Resume's blue, secondary Leave's faint
--> white. Primary when `kind` is left out.
function Native.button(parent: Instance, text: string, kind: Kind?): TextButton
	const primary = kind ~= "secondary"
	const button = Instance.new("TextButton")
	button.AutoButtonColor = true
	button.BackgroundColor3 = if primary then Native.PRIMARY else Native.TEXT
	button.BackgroundTransparency = if primary then 0 else 0.9
	button.BorderSizePixel = 0
	button.FontFace = Native.font(Enum.FontWeight.Bold)
	button.TextSize = 20
	button.TextColor3 = Native.TEXT
	button.Text = text
	button.Size = UDim2.new(1, 0, 0, Native.BUTTON_H)
	corner(button, UDim.new(0, Native.BUTTON_CORNER))
	button.Parent = parent
	return button
end

--> A small round button in the top bar's capsule look, showing a BuilderIcons glyph: a dialog's
--> close button. `ring` is what it wears while a gamepad has it in focus (its
--> `SelectionImageObject`); the kit's round white ring (`Ring.round`) when left out.
function Native.iconButton(parent: Instance, glyph: string, ring: GuiObject?): TextButton
	const button = Instance.new("TextButton")
	button.AutoButtonColor = true
	button.BackgroundColor3 = Native.CAPSULE
	button.BackgroundTransparency = Native.CAPSULE_T
	button.BorderSizePixel = 0
	button.FontFace = Font.new(Native.ICON_FAMILY)
	button.TextSize = 24
	button.TextColor3 = Native.TEXT
	button.Text = glyph
	button.Size = UDim2.fromOffset(Native.ICON_BUTTON, Native.ICON_BUTTON)
	button.SelectionImageObject = ring or Ring.round()
	-- Half the shorter side, as a scale: a dialog grows the plate to its 44 px hit target, and the
	-- corner follows the plate instead of keeping the 36 px plate's fixed 18 px radius.
	corner(button, UDim.new(0.5, 0))
	button.Parent = parent
	return button
end

--- Eligibility and native selected/disabled appearance; never a substitute for host state checks.
function Native.state(button: GuiButton, enabled: boolean, selected: boolean?)
	button.Interactable = enabled
	button.AutoButtonColor = enabled
	button.Selectable = enabled
	if selected ~= nil then
		button.BackgroundColor3 = if selected then Native.PRIMARY else Native.TEXT
	end
	button.BackgroundTransparency = if not enabled then 0.8 elseif selected == false then 0.9 else 0
	if button:IsA("TextButton") then
		button.TextTransparency = if enabled then 0 else 0.45
	end
end
return Native
