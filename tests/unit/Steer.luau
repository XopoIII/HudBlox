--!strict
--- Visibility and interactability walk for gamepad focus targets on real LuneBlox GUI instances.
const Spec = require("../Spec")
const Steer = require("@hudblox/Steer")
const roblox = require("@lune/roblox")

-- Lune typedefs omit GuiObject properties on generic Instances; dynamic helpers run the real
-- shipped Steer.shown against real LuneBlox GUI instances without type casts.
const chunk = loadstring(
	"return {\n"
		.. "\tset = function(obj, prop, value) obj[prop] = value end,\n"
		.. "\tshown = function(fn, obj, root) return fn(obj, root) end,\n"
		.. "}"
)
assert(chunk, "steer test helpers must compile")
const helper = chunk()

Spec.test("Steer.shown requires every ancestor and control to be visible and interactable", function()
	const root = roblox.Instance.new("Frame")
	const layer = roblox.Instance.new("Frame")
	const button = roblox.Instance.new("TextButton")
	layer.Parent = root
	button.Parent = layer

	Spec.equal(helper.shown(Steer.shown, button, root), true, "visible and interactable tree")

	helper.set(button, "Visible", false)
	Spec.equal(helper.shown(Steer.shown, button, root), false, "hidden control is not shown")
	helper.set(button, "Visible", true)

	helper.set(layer, "Visible", false)
	Spec.equal(helper.shown(Steer.shown, button, root), false, "hidden ancestor hides control")
	helper.set(layer, "Visible", true)

	helper.set(button, "Interactable", false)
	Spec.equal(helper.shown(Steer.shown, button, root), false, "non-interactable control is skipped")
	helper.set(button, "Interactable", true)

	helper.set(layer, "Interactable", false)
	Spec.equal(helper.shown(Steer.shown, button, root), false, "non-interactable ancestor skips control")
	helper.set(layer, "Interactable", true)

	const other = roblox.Instance.new("Frame")
	Spec.equal(helper.shown(Steer.shown, button, other), false, "control outside root is not shown")

	Spec.equal(helper.shown(Steer.inside, root, root), true, "root is inside itself")
	Spec.equal(helper.shown(Steer.inside, layer, root), true, "child is inside root")
	Spec.equal(helper.shown(Steer.inside, button, root), true, "descendant is inside root")
	Spec.equal(helper.shown(Steer.inside, other, root), false, "stranger is outside root")

	root:Destroy()
	other:Destroy()
end)

return nil
