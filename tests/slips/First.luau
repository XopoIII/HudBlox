--!strict
--- The first-frame surface's slips: the version slot's edge margin and its two clamps.
const MUTANTS = {
	{
		file = "src/First.luau",
		from = "First.VERSION_MARGIN = Measure.EDGE",
		to = "First.VERSION_MARGIN = Measure.EDGE + 1",
		breaks = "the first-frame version slot uses Roblox's edge margin",
	},
	{
		file = "src/First.luau",
		from = "const x = math.max(0, width - First.VERSION_MARGIN - First.VERSION_WIDTH)",
		to = "const x = width - First.VERSION_MARGIN - First.VERSION_WIDTH",
		breaks = "a small screen clamps the version slot at the left edge",
	},
	{
		file = "src/First.luau",
		from = "const y = math.max(0, height - First.VERSION_MARGIN - First.VERSION_HEIGHT)",
		to = "const y = height - First.VERSION_MARGIN - First.VERSION_HEIGHT",
		breaks = "a short screen clamps the version slot at the top edge",
	},
}

return MUTANTS
