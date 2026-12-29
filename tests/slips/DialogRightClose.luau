--!strict
--- Mutants for right-closing sheet dialog geometry in src/DialogGeometry.luau.
const MUTANTS: { { file: string, from: string, to: string, breaks: string } } = {
	{
		file = "src/DialogGeometry.luau",
		from = "return math.max(0, Measure.EDGE - math.max(0, side))",
		to = "return Measure.EDGE - math.max(0, side)",
		breaks = "wider side padding never produces a negative right edge offset",
	},
	{
		file = "src/DialogGeometry.luau",
		from = "return math.max(0, Measure.EDGE - math.max(0, side))",
		to = "return math.max(0, Measure.EDGE - side)",
		breaks = "negative side padding clamps before subtracting from Measure.EDGE",
	},
	{
		file = "src/DialogGeometry.luau",
		from = "return math.max(0, hit) + math.max(0, gap) + math.max(0, reserve)",
		to = "return math.max(0, hit) + math.max(0, gap)",
		breaks = "right-closing sheet title trim includes shifted top-bar reserve",
	},
	{
		file = "src/DialogGeometry.luau",
		from = "return math.max(0, hit) + math.max(0, gap) + math.max(0, reserve)",
		to = "return hit + gap + reserve",
		breaks = "negative title trim inputs clamp cleanly to zero",
	},
	{
		file = "src/DialogGeometry.luau",
		from = "return math.max(hit, Measure.HEIGHT) + Measure.GAP",
		to = "return hit + Measure.GAP",
		breaks = "right-close top-bar reserve never shrinks below Measure.HEIGHT",
	},
	{
		file = "src/DialogGeometry.luau",
		from = "return math.max(hit, Measure.HEIGHT) + Measure.GAP",
		to = "return math.max(hit, Measure.HEIGHT)",
		breaks = "right-close top-bar reserve keeps Measure.GAP between capsules and X",
	},
}

return MUTANTS
