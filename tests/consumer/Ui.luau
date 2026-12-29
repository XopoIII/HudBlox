--!strict
--- Complete additive public UI API consumer; checked under both solvers, not engine execution.
const Hud = require("@hudblox")
const function mount(parent: Instance)
	const first: Hud.FirstHandle = Hud.First.mount(parent, {
		name = "Splash",
		color = Color3.fromRGB(20, 20, 24),
		version = "v1",
	})
	Hud.Native.text(first.frame, "Fish a Little", 40, { align = Enum.TextXAlignment.Center })
	first.setVersion("v2")
	first.destroy()
	const side: Hud.DialogCloseSide = "right"
	const dialog: Hud.DialogHandle = Hud.Dialog.new(
		parent,
		"Slots",
		"",
		620,
		600,
		{ minimumHit = 44, scale = 1, closeSide = side, onClose = function() end }
	)
	const _sheetAttr: string = Hud.Dialog.SHEET_ATTRIBUTE
	const _reserve: number = Hud.DialogGeometry.rightCloseReserve(44)
	const column = Hud.DialogColumn.mount(dialog.body)
	const surface = Hud.Surface.mount(column, { kind = "panel", size = UDim2.new(1, 0, 0, 160), padding = 12 })
	const row = Hud.Surface.row(surface, { height = 48, gap = 8 })
	const button = Hud.Native.button(row, "", "secondary")
	Hud.Native.state(button, true, true)
	-- A press and a tap are different questions, so they get different buttons: a hold reports the
	-- finger, a tap reports the activation. One button with both would run an action twice.
	const tapped = Hud.Native.button(row, "", "secondary")
	-- A board painted in the world, and the round mark a game hangs over its own thing.
	const board = Instance.new("Part")
	const painted: SurfaceGui = Hud.World.surface(board, { face = Enum.NormalId.Front, pixelsPerStud = 64 })
	Hud.Native.text(painted, "Berth 3", 40, { weight = Enum.FontWeight.Bold, align = Enum.TextXAlignment.Center })
	const medallion: Hud.WorldPortrait = Hud.World.portrait(parent, { size = UDim2.fromOffset(56, 56) })
	medallion.set("rbxthumb://type=AvatarHeadShot&id=1&w=150&h=150")
	const plate: Hud.WorldPlate = Hud.World.mount(board, { size = Vector2.new(200, 60), kind = "tile" })
	plate.destroy()
	const progress: Hud.ProgressHandle = Hud.Progress.mount(surface, { height = 8, color = Hud.Native.PRIMARY })
	progress.set(0.5)
	const viewport = Hud.Viewport.mount(surface)
	const drag: Hud.PointerHandle = Hud.Pointer.drag(viewport, {
		moved = function(dx: number, dy: number)
			print(dx, dy)
		end,
		ended = function() end,
	})
	const hold = Hud.Pointer.hold(button, {
		began = function(input: InputObject)
			print(input.UserInputType)
		end,
		ended = function(input: InputObject)
			print(input.UserInputType)
		end,
	})
	const stopClick = Hud.Pointer.activate(tapped, dialog.toggle)
	const stop = dialog.observe(function(open: boolean)
		print(open)
	end)
	dialog.primary(button)
	dialog.setOpen(true)
	print(dialog.isOpen())
	return function()
		stop()
		stopClick()
		hold.cancel()
		hold.destroy()
		drag.cancel()
		drag.destroy()
		progress.destroy()
		dialog.destroy()
		dialog.destroy()
	end
end
return mount
