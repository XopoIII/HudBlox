--!strict
--- The first-frame surface's one arithmetic rule: the version slot ends at the lower-right safe edge
--- and never crosses it. The measured margins are Roblox's own edge margin (16) and a 96 x 18 label.
const First = require("@hudblox/First")
const Spec = require("../Spec")

Spec.test("the version slot sits at the lower-right edge on a desktop screen", function()
	Spec.equal(First.versionSlot(1280, 720), { x = 1168, y = 686, width = 96, height = 18 }, "desktop")
end)

Spec.test("the version slot sits at the lower-right edge on a short landscape phone", function()
	Spec.equal(First.versionSlot(666, 374), { x = 554, y = 340, width = 96, height = 18 }, "iPhone 7")
	Spec.equal(First.versionSlot(750, 381), { x = 638, y = 347, width = 96, height = 18 }, "wide phone")
end)

Spec.test("a screen exactly the label and margin wide starts at zero", function()
	Spec.equal(First.versionSlot(96 + 16, 18 + 16), { x = 0, y = 0, width = 96, height = 18 }, "exact fit")
end)

Spec.test("a screen smaller than the label clamps at the edge instead of going negative", function()
	Spec.equal(First.versionSlot(96, 18), { x = 0, y = 0, width = 96, height = 18 }, "small")
	Spec.equal(First.versionSlot(0, 0), { x = 0, y = 0, width = 96, height = 18 }, "empty")
	Spec.equal(First.versionSlot(-10, -10), { x = 0, y = 0, width = 96, height = 18 }, "negative")
end)

return nil
