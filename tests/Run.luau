--!strict
--- The suite: every spec file, in order. A spec file runs its specs as it loads.
---
--- Only what needs no Roblox runs here: the arithmetic (`Layout`, `Clearance`, `Band`,
--- `DialogGeometry`, `DialogSkin`, `Pick`, `Stack`), what a player's motion setting means (`Host`), when the world's prompts are held off (`PromptHold`), a badge's count, the backpack's order, taps, presses and a gamepad's "in the hands" button, the hotbar's cover, and when the top row's wrap is reported.
--- Most modules that build Instances are type-checked against the Roblox API
--- (`tests/consumer/` uses all of them) and are not run by this suite. Real UICorner instances are
--- an exception: LuneBlox's Roblox library checks legacy property migration and model round-trips.
--- Real TextButtons also hold extracted tab text configuration, without pretending to render it.
---
--- Run from the repository root: `luneblox run tests/Run --yes` (or `sh scripts/run-tests.sh`).
const Runtime = require("./Runtime")
const Spec = require("./Spec")

Runtime.notice()

require("./unit/Layout")
require("./unit/First")
require("./unit/Host")
require("./unit/Clearance")
require("./unit/Band")
require("./unit/DialogGeometry")
require("./unit/DialogSkin")
require("./unit/Pick")
require("./unit/Steer")
require("./unit/Stack")
require("./unit/PromptHold")
require("./unit/BackpackOrder")
require("./unit/BackpackMoves")
require("./unit/BackpackHands")
require("./unit/BackpackRest")
require("./unit/HotbarCover")
require("./unit/Badge")
require("./unit/Tabs")
require("./unit/TabText")
require("./unit/PadChord")
require("./unit/PadGlyph")
require("./unit/PadScroll")
require("./unit/Flight")
require("./unit/FlightBook")
require("./unit/TextMemo")
require("./unit/Wrap")
require("./unit/ControlHolds")
require("./unit/ControlSession")
require("./unit/ControlRunner")
require("./unit/ControlEffects")
require("./unit/InstanceMigrations")

require("./unit/UiOwnership")

Spec.finish()
