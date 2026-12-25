--!strict
--- A game's use of the whole public API, as the README shows it, with `Bag.luau` beside it for the
--- backpack. Both are checked by the type gate under both solvers (`scripts/type-check.sh`) and are
--- NOT run: they need a Roblox client.
---
--- When the API changes, this file changes with it, and the README's example after it.
const HudBlox = require("@hudblox")
const Players = game:GetService("Players")

-- The game's own icon ids stay in the game.
const ICONS = {
	coin = "rbxassetid://1",
	power = "rbxassetid://2",
	shop = "rbxassetid://3",
	leaders = "rbxassetid://4",
	bag = "rbxassetid://5",
}

const theme: HudBlox.Theme = {
	icon = HudBlox.Icons.resolver({ ids = ICONS, pixelated = true, smooth = { shop = true } }),
	press = function() end,
}

const playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
const gui = HudBlox.SafeArea.screen(playerGui, "Hud")

-- The top line: one capsule with two numbers, two round buttons beside it, one on the left.
const barOptions: HudBlox.TopBarOptions = { rightReserve = 0 }
const row: HudBlox.Row = HudBlox.TopBar.mount(gui, theme, barOptions)
const shop = row.addButton("shop")
-- A game that shows Roblox's own health bar keeps room for it; this demo shows none.
row.rightReserve(0)
const leaders = row.addButton("leaders")
const wallet, pulse = row.addPill({
	{ lead = "coin", pin = { "999.9K", "888.8M" } },
	{ lead = "power", pin = { "9999" } },
})
const bag = row.addLeftButton("bag")
wallet.segments[1].value.Text = "120"
wallet.segments[2].value.Text = "7"
pulse.Scale = 1.1
shop.Activated:Connect(function() end)
leaders.Activated:Connect(function() end)
bag.Activated:Connect(function() end)

-- The same pieces on their own, and an icon by function.
const byFunction: HudBlox.Theme = {
	icon = HudBlox.Icons.resolver({
		ids = function(name: string): string?
			return ICONS[name]
		end,
		tints = { coin = Color3.new(1, 1, 0) },
		color = Color3.new(1, 1, 1),
	}),
	plate = Color3.new(0, 0, 0),
	plateTransparency = 0.2,
	font = Font.fromEnum(Enum.Font.GothamBold),
	text = Color3.new(1, 1, 1),
}
const lone: HudBlox.Capsule = HudBlox.Pill.build(gui, byFunction, { { lead = "km", emoji = true }, {} }, true)
const extra: HudBlox.Segment = HudBlox.Pill.segment(lone.plate, byFunction, 3, { lead = "coin" })
HudBlox.Pill.pinWidth(extra.value, { "00:00" })
HudBlox.Pill.measure(HudBlox.Theme.font(byFunction), HudBlox.Measure.TEXT, { "0" }, function(_widest: number) end)
const rail = HudBlox.Button.round(gui, theme, "shop", { name = "Rail", size = 56, iconFraction = 0.74 })
rail.Position = UDim2.new(0, HudBlox.Measure.EDGE, HudBlox.SafeArea.y(gui, 0.5).Scale, 0)
const waiting: HudBlox.BadgeHandle = HudBlox.Badge.pin(rail, theme, { colour = Color3.fromRGB(0, 120, 255) })
waiting.set(3)
waiting.set(nil)
const mirrored: HudBlox.BadgeOptions = { colour = Color3.new(1, 0, 0), leading = true, most = 99 }
HudBlox.Badge.pin(rail, theme, mirrored).frame.Visible = HudBlox.Badge.text(12, 99) == "12"

-- A strip of tabs, and a count on one of them.
const tabEntries: { HudBlox.TabsEntry } = { { key = "pets", label = "Pets" }, { key = "eggs", label = "Eggs" } }
const tabOptions: HudBlox.TabsOptions = {
	picked = function(_key: string) end,
	first = "eggs",
	name = "Kinds",
	height = HudBlox.TabFit.height(252, 2, HudBlox.TabFit.GAP, HudBlox.TabFit.HEIGHT),
	width = HudBlox.TabFit.width(712, 2, HudBlox.TabFit.GAP, HudBlox.TabFit.WIDTH),
	gap = HudBlox.TabFit.GAP,
	text = HudBlox.TabFit.TEXT,
	bumpers = true,
	vertical = false,
	page = gui,
}
const _railSplit: HudBlox.TabRailSplit = HudBlox.TabFit.rail(420, HudBlox.TabFit.RAIL_WIDTH, HudBlox.TabFit.GAP, false)
const _shortestTab: number = HudBlox.TabFit.SHORTEST
const _next: number = HudBlox.TabFit.step(#tabEntries, 1, 1)
const _tabsCap: number = HudBlox.Tabs.CAP
const tabs: HudBlox.TabsHandle = HudBlox.Tabs.mount(gui, tabEntries, tabOptions)
tabs.frame.Position = UDim2.fromOffset(0, HudBlox.TabFit.NARROWEST)
if tabs.pick("pets") and tabs.on() == "pets" then
	HudBlox.Badge.pin(tabs.buttons.pets, theme, { colour = Color3.new(0, 0, 1) }).set(2)
end

-- A reward flying into the capsule that counts it.
const flightLayer: ScreenGui = HudBlox.Flight.layer(playerGui, "Rewards")
const coinLead = wallet.segments[1].lead
if coinLead then
	const flight: HudBlox.FlightOptions = {
		from = HudBlox.Flight.centre(rail),
		to = coinLead,
		count = 8,
		draw = function(frame: Frame, _index: number)
			theme.icon("coin", frame).Size = UDim2.fromScale(1, 1)
		end,
		landed = function(_index: number, _count: number)
			HudBlox.Flight.pulse(pulse, 1.2)
		end,
		size = HudBlox.FlightPath.SIZE,
		radius = HudBlox.FlightPath.RADIUS,
	}
	const flying: number, _cancel: () -> () = HudBlox.Flight.send(flightLayer, flight)
	const _x, _y, _scale, phase = HudBlox.FlightPath.place(0.1, 1, flying, 0, 0, 100, 100, 46)
	const landed: HudBlox.FlightPhase = "done"
	if phase == landed or HudBlox.FlightPath.lasts(flying) < HudBlox.FlightPath.leaves(2) then
		const x, y = HudBlox.FlightPath.ring(1, HudBlox.FlightPath.count(8), 46)
		rail.Position = UDim2.fromOffset(x, y)
	end
end

-- The screen, read and as arithmetic.
const screen: HudBlox.Screen = HudBlox.SafeArea.measure(gui)
const top: HudBlox.Top = HudBlox.Layout.top(screen, HudBlox.SafeArea.insetMinX(), 1)
-- Roblox's own scale of its bar, for what stands beside it
const chromeScale: number = HudBlox.SafeArea.chromeScale()
const _scaled: number = HudBlox.Layout.scale(HudBlox.Measure.STRIP) * chromeScale
const _fitsScaled: boolean =
	HudBlox.Layout.fits(HudBlox.Layout.top(screen, 208, 1, { scale = chromeScale }), 300, chromeScale)
const needs = HudBlox.Layout.rowNeeds({
	HudBlox.Layout.pillWidth({ { ink = 60, lead = true }, { ink = 44, lead = true } }),
	HudBlox.Measure.HEIGHT,
	HudBlox.Measure.HEIGHT,
})
if not HudBlox.Layout.fits(top, needs) then
	warn("the top row does not fit this screen")
end
const _strip: number = HudBlox.SafeArea.topStrip(gui) + HudBlox.SafeArea.usableHeight(gui)
const _free: number = HudBlox.SafeArea.topbarFreeX(gui) + HudBlox.SafeArea.chromeFreeX(gui, HudBlox.Measure.TOP)

-- A read-out in the bottom right corner, above the jump button and the game's own hotbar.
const MARGIN = 12
const card = HudBlox.Indicator.capsule(gui, "Clock", Vector2.new(1, 1), theme)
const clock = HudBlox.Native.text(card, "12:00", HudBlox.Indicator.TEXT_SIZE, { weight = Enum.FontWeight.Bold })
clock.AutomaticSize = Enum.AutomaticSize.X
clock.Size = UDim2.fromOffset(0, HudBlox.Indicator.HEIGHT)
local dialogs = 0
const refresh, stopFollowing = HudBlox.Indicator.follow({
	gui = gui,
	frames = { card },
	bottom = function(): number
		return HudBlox.TouchClearance.base(MARGIN)
	end,
	place = function()
		card.Position = UDim2.new(1, -MARGIN, 1, -HudBlox.TouchClearance.base(MARGIN))
	end,
	busy = function(): boolean
		return dialogs > 0
	end,
})
dialogs += 1
refresh()
HudBlox.Band.set("hotbar", { left = 100, right = 300, top = 60 })
const stopBand = HudBlox.Band.onChange(refresh)
const _lift: number = HudBlox.Band.lift(0, 120, MARGIN)
const _has: boolean = HudBlox.Band.has("hotbar")
const _height: number = HudBlox.Clearance.height(392, { { top = 250, visible = true } })
const stopTouch = HudBlox.TouchClearance.follow(refresh)

-- The menu look, and the mirror for a right-to-left locale.
const rtl: HudBlox.RtlReader = HudBlox.Rtl.reader(function(): boolean
	return false
end)
const panel = Instance.new("Frame")
panel.BackgroundColor3 = HudBlox.Native.SURFACE
panel.BackgroundTransparency = HudBlox.Native.MODAL_T
const dim = Instance.new("Frame")
dim.BackgroundColor3 = HudBlox.Native.SURFACE
dim.BackgroundTransparency = HudBlox.Native.BACKDROP_T
const strip = Instance.new("Frame")
strip.BackgroundTransparency = HudBlox.Native.SURFACE_T
const _title = HudBlox.Native.text(panel, "Shop", HudBlox.Native.TITLE_SIZE, { align = rtl.start() })
const buy = HudBlox.Native.button(panel, "Buy", "primary")
const leave = HudBlox.Native.button(panel, "Close", "secondary")
buy.LayoutOrder = rtl.slot(1)
leave.LayoutOrder = rtl.slot(2)
const ring = Instance.new("Frame")
const close = HudBlox.Native.iconButton(panel, "x", ring)
rtl.flipEdge(close)
rtl.apply(panel)
panel.Parent = gui
-- What there is one of for the whole client is said once.
const hooks: HudBlox.HostHooks = {
	rtl = rtl,
	padUsed = function(_act: HudBlox.PadAct) end,
	backPriority = 2200,
	motion = "Reduced",
}
HudBlox.Host.set(hooks)
const _reader: HudBlox.RtlReader, _backPriority: number? = HudBlox.Host.rtl(), HudBlox.Host.backPriority()
const _motion: HudBlox.Motion = HudBlox.Host.motion()
HudBlox.Host.padUsed("Panel")
HudBlox.Host.padUsed("Equip")

-- A whole dialog, over the game's own hotbar.
const bar: HudBlox.DialogBottom = { band = 82, room = 360 }
const dialogOptions: HudBlox.DialogOptions = {
	bottom = bar,
	cover = function(_covered: boolean) end,
}
const shopDialog: HudBlox.DialogHandle = HudBlox.Dialog.new(playerGui, "Shop", "Shop", 620, 600, dialogOptions)
const plain: HudBlox.DialogHandle = HudBlox.Dialog.new(playerGui, "Help", "Help", 460, 330)
const buyButton = HudBlox.Native.button(shopDialog.footer, "Buy")
buyButton.Activated:Connect(function()
	shopDialog.toggle()
end)
-- A accepts with Buy on a pad, and the pad's focus starts there
shopDialog.primary(buyButton)
plain.primary(nil)
const _inShop: boolean, _inset: number = HudBlox.Focus.within(buyButton), HudBlox.PadGlyph.INSET
const _corner: Frame = HudBlox.PadGlyph.corner(buyButton, Enum.KeyCode.ButtonA, HudBlox.Dialog.CAP)
const _shape: HudBlox.PadGlyphShape = HudBlox.PadGlyph.shape("ButtonA")
const _capW: number, _capH: number = HudBlox.PadGlyph.dimensions("ButtonL1", 20)
shopDialog.changed.Event:Connect(function(_open: boolean) end)
shopDialog.setOpen(true)
plain.setOpen(false)
const _parts: { Instance } = { shopDialog.gui, shopDialog.panel, shopDialog.title, shopDialog.body }
const frame: HudBlox.DialogFrame = HudBlox.DialogGeometry.layout(801, 392, 58, 620, 600, bar)
const _covers: boolean = not frame.clearsBottom
const _box: { number } = { frame.width, frame.height, frame.top, HudBlox.DialogGeometry.TOP_ROW_BOTTOM }
const _attribute: string = HudBlox.Dialog.OPEN_ATTRIBUTE

-- A gamepad's selection: a panel of the game's own, the ring, and the pure parts.
HudBlox.Focus.start()
const focusOptions: HudBlox.FocusOptions = {
	back = function() end,
	first = function(): GuiObject?
		return buy
	end,
}
HudBlox.Focus.push("panel", panel, focusOptions)
const _held: boolean = HudBlox.Focus.open() and HudBlox.Focus.holds("panel")
HudBlox.Focus.pop("panel")
buy.SelectionImageObject = HudBlox.Ring.square()
close.SelectionImageObject = HudBlox.Ring.round()
const targets: { HudBlox.PickTarget } = { { x = 10, y = 10, order = 0, shown = true, selectable = true } }
const _first: number? = HudBlox.Pick.first(targets, false)
const _nearest: number? = HudBlox.Pick.nearest(targets, 0, 0, rtl.active())
const scopes: { entries: { { name: string, value: number } } } = { entries = {} }
const _replaced: number? = HudBlox.Stack.push(scopes, "a", 1)
const _size: number = HudBlox.Stack.size(scopes)
const _onTop: boolean = HudBlox.Stack.onTop(scopes, "a")

-- The pad itself, and the touch controls.
const _onPad: boolean = HudBlox.PadInput.active()
const stopPad = HudBlox.PadInput.onChange(function(_active: boolean) end)
const _cap: Frame = HudBlox.PadGlyph.cap(buy, Enum.KeyCode.ButtonA, 18)
const menu: HudBlox.PadMenuConfig = {
	gui = gui,
	buttons = { buy, leave },
	first = buy,
	bag = leave,
	toggleBag = shopDialog.toggle,
}
HudBlox.PadMenu.bind(menu)
const releaseControls: HudBlox.ControlRelease = HudBlox.TouchControls.hold("help")
const releaseOther = HudBlox.TouchControls.hold("help")
releaseOther()
releaseControls()
releaseControls()
HudBlox.TouchControls.set("help", true)
HudBlox.TouchControls.set("help", false)
stopPad()

-- A plate in the world: a sign over a part, its face filled by the kit's own rows and images.
const signPart = Instance.new("Part")
const plate: HudBlox.WorldPlate = HudBlox.World.mount(signPart, {
	size = Vector2.new(220, 96),
	maxDistance = 120,
	kind = "tile",
	padding = 8,
})
const signText: TextLabel = HudBlox.Native.text(plate.frame, "Berth 3", 20, { weight = Enum.FontWeight.Bold })
const portrait = HudBlox.World.image(plate.frame, "rbxthumb://type=AvatarHeadShot&id=1&w=150&h=150", {
	size = UDim2.fromOffset(48, 48),
})
signText.Text = "Berth 3"
portrait.ImageTransparency = 0
plate.destroy()
plate.destroy()

-- The backpack and the hotbar's cover are in `tests/consumer/Bag.luau`.

-- A surface that can be unmounted stops everything it started.
const unbind = HudBlox.SafeArea.bind(gui, row.fit)
unbind()
stopTouch()
stopBand()
stopFollowing()
row.destroy()
