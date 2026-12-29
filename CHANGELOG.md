# Changelog

Every release is listed here, newest first. The format follows Keep a Changelog, and versions follow
semantic versioning.

## 0.25.0 - 2026-12-29

`Dialog` supports right-aligned close buttons (`closeSide = "right"`) on both framed desktop dialogs
and full-screen mobile sheets, keeping the X rightmost on Roblox's top bar while tracking open
right-closing sheets in `Dialog.SHEET_ATTRIBUTE` (`"SheetsOpen"`) so hosts can shift `TopBar`
capsules left via `row.rightReserve`.

### Added

- **`Dialog.Options.closeSide` (`"left" | "right"?`)** and **`Dialog.SHEET_ATTRIBUTE` (`"SheetsOpen"`)**:
  keeps `"left"` (Escape-menu default) when omitted; places X on the right edge when `"right"` and
  tracks open right-closing sheet count on `PlayerGui` across open, close, resize and teardown.
- **`DialogGeometry.sheetHeaderRight(side)`**, **`DialogGeometry.rightCloseTitleTrim(hit, gap, reserve)`**,
  and **`DialogGeometry.rightCloseReserve(hit)`**: pure placement rules aligning rightmost sheet X
  with `Measure.EDGE` and trimming sheet titles past shifted top-bar capsules.

### Evidence

- 242 specs pass and 354 of 354 mutants are killed on LuneBlox.
- The type check under both solvers, the demo place build, the pesde package check, and the strict,
  file-size, English, format and lint gates pass.

### Not done

- Instance-level `closeSide = "right"` dialog rendering and live `TopBar.rightReserve` shifts are
  type-checked here and verified visually in the consuming game's Studio pass.

## 0.24.5 - 2026-12-25

`Focus.within` now recognizes the active focus root itself as inside its own scope, and `PadGlyph`
renders every gamepad button cap on an opaque, high-contrast pill or disc that stays readable over
both light and dark UI surfaces.

### Added

- **`Steer.inside(object, root)`** and **`PadGlyph.dimensions(name, size)`**: pure scope-containment
  and cap-sizing rules (`BUMPER_ASPECT = 1.4` for bumpers/triggers; square for face and D-pad caps).

### Fixed

- **`Focus.within(root)` returning false for the active root**: delegates to `Steer.inside`, which
  checks `object == root or object:IsDescendantOf(root)` so modal-scoped tab strips and shortcuts
  bound to `dialog.panel` (or a custom `Focus.push` root) receive bumper and trigger input.
- **`PadGlyph.cap` transparency bleed and squished bumpers/triggers**: renders an opaque dark
  `Plate` (`PLATE = { 22, 24, 30 }`, `BackgroundTransparency = 0`) with a crisp light border
  (`EDGE = { 220, 224, 232 }`) and `ScaleType.Fit` under every engine glyph, widens bumpers and
  triggers into pills (`dimensions`), copies bumper height in `Ring.say`, and keeps `Tabs` LB/RB
  caps inside their end tabs without overhanging sibling containers.

### Evidence

- 241 specs pass and 348 of 348 mutants are killed on LuneBlox.
- The type check under both solvers, the demo place build, the pesde package check, and the strict,
  file-size, English, format and lint gates pass.

### Not done

- Instance-level `PadGlyph.cap`, `Tabs`, and `Focus.within` rendering and controller input are
  type-checked here and verified visually in the consuming game's Studio pass.

## 0.24.4 - 2026-12-24

`Badge` accepts an optional `most` cap so games can display two-digit counts such as `10..99` and
`99+` without changing the default `9+` behavior.

### Added

- **`Badge.Options.most` (`number?`) and `Badge.text(count, most?)`**: overrides `Badge.MOST` (`9`)
  when given a finite number `>= 1` (floored to an integer); falls back to `Badge.MOST` for nil,
  zero, negative, `NaN`, or infinite caps.

### Evidence

- 240 specs pass and 344 of 344 mutants are killed on LuneBlox.
- The type check under both solvers, the demo place build, the pesde package check, and the strict,
  file-size, English, format and lint gates pass.

### Not done

- Instance-level `Badge.pin` rendering with `most = 99` is type-checked here and verified visually
  in the consuming game's Studio pass.

## 0.24.3 - 2026-12-18

Gamepad focus, chords, glyphs and vertical-rail tab turns behave cleanly across dynamic UI and
non-interactable containers.

### Added

- **`Tabs.Options.page` (`Instance?`)**: names the container a bumper turn hands to `PadPage.ring`
  (`parent` when left out), so a vertical tab rail mounted inside its own `ScrollingFrame` moves
  gamepad focus onto the adjacent page instead of searching the rail.

### Fixed

- **`PadChord` prompt-hold race**: a chord now releases its `ProximityPromptService` hold before
  invoking `entry.press()` and re-acquires it only when `press()` did not open a `Focus` scope.
  Opening a dialog from a bumper chord no longer causes `Focus`'s `PromptHold` to record `false`
  and leave world prompts permanently disabled after the dialog closes.
- **`PadGlyph` listener leak**: `PadGlyph.cap` disconnects its `PadInput.onChange` subscription on
  `cap.Destroying`, preventing retained closures across focus changes and rebuilt pages.
- **Interactability in `Steer` and `PadPage`**: `Steer.shown` and `PadPage.shown` reject any
  control or intermediate ancestor with `Interactable == false`, preventing gamepad focus from
  landing on disabled buttons or masked preparing pages.
- **`PadPage.tile` lifecycle and live hints**: secondary tile hints and actions honor
  `button.Interactable` as well as `Visible`, update on property changes, and unbind
  `PadPage.ACTION` on `whole.Destroying`.

### Evidence

- 239 specs pass (including real LuneBlox `Frame`/`TextButton` regressions for `Steer.shown`) and
  341 of 341 mutants are killed on LuneBlox 0.15.1.
- The type check under both solvers, the demo place build, the pesde package check, and the strict,
  file-size, English, format and lint gates pass.

### Not done

- Instance-level `PadChord`, `PadGlyph`, `PadPage.tile` and `Tabs` bumper wiring are type-checked
  and verified in the consuming game's Studio pass, not simulated off Roblox.

## 0.24.2 - 2026-12-17

A type-check fix for Studio 0.751's new Luau type solver. The kit, its API and its measured numbers
are those of 0.24.1.

### Fixed

- `TouchClearance.follow` returns its no-op cleanup when `Players.LocalPlayer` is absent instead of
  waiting for `PlayerGui` on a nil player. The new API types mark `LocalPlayer` as `Player?`, so the
  old direct call produced new-solver warnings. On a client with a `LocalPlayer` the behavior is
  unchanged.

### Evidence

- 238 specs pass and 339 of 339 mutants are killed on LuneBlox 0.15.1.
- The type check under both solvers, the demo place build, the pesde package check, and the strict,
  file-size, English, format and lint gates pass.

### Not done

- Nothing was run in a game or a Studio place; no code that builds Instances changed in this
  release.

## 0.24.1 - 2026-12-14

A maintenance release. The kit, its API and its measured numbers are those of 0.24.0.

### Changed

- **The tools are refreshed to their latest stable releases**: LuneBlox 0.15.1 from 0.12.3,
  luau-lsp 1.71.0 from 1.70.1, selene 0.33.0 from 0.32.0, StyLua 2.7.0 from 2.6.0 and lefthook
  2.3.2 from 2.2.4. Rojo 7.7.1, pesde 0.7.6 and the workflow actions (`actions/checkout` 7.0.1 and
  `CompeyDev/setup-rokit` 0.2.1) were checked and are already the latest stable releases. The
  `@lune` typedef alias follows the runtime.
- The backpack's map of things by id is typed with absent entries (`Paint.State.byId` is
  `{ [string]: Items.Item? }`), since an id leaves it when its Tool does, and every reader checks
  for one. luau-lsp 1.71.0 rejects a nil written into a non-optional indexer.

### Evidence

- 238 specs pass and 339 of 339 mutants are killed on LuneBlox 0.15.1.
- The type check under both solvers, the demo place build, the pesde package check, and the strict,
  file-size, English, format and lint gates pass.

### Not done

- Nothing was run in a game or a Studio place; no code that builds Instances changed in this
  release.

## 0.24.0 - 2026-12-12

A first-frame surface for an early loader.

### Added

- `First.mount(parent, options)` builds a safe-area `ScreenGui` with one full-bleed poster `Frame`
  and a lower-right version `TextLabel`; it requires only `SafeArea` (and `Layout`/`Measure`), not
  `Host`, `Theme`, `Dialog` or `Native`, so a game can package this module with those two and mount
  it before the rest of its HUD. The host paints the poster and passes the version string; an empty
  version hides the slot. `First.versionSlot(width, height)` is the pure lower-right placement rule
  (96 x 18 at the 16 px edge margin, clamped at the screen edge). The README has the section and the
  complete consumer uses the API.

### Evidence

- 238 specs pass and 339 of 339 mutants are killed on LuneBlox 0.12.3.
- Selene, StyLua, the strict, file-size and English gates, and the type check under both solvers pass.
- The pesde package check and the demo build are run on the merged release commit; this entry is
  updated with their result before the tag.
- The module was not run in a game or a Studio place in this change; it is type-checked and its pure
  placement is spec-proven only.

### Not done

- No early loader is packaged here: a game still decides how `First`, `SafeArea`, `Layout` and
  `Measure` reach `ReplicatedFirst`.
- The rendered version slot's contrast and the poster composition were not looked at in Studio.

## 0.23.6 - 2026-12-10

Native icon buttons stay circular when a dialog sizes them.

### Fixed

- `Native.iconButton` gives its `UICorner` a `UDim.new(0.5, 0)` radius instead of the fixed
  `Native.ICON_BUTTON // 2` (18 px). `DialogHeader` sizes the close from the default 36 × 36 plate
  to the 44 × 44 hit target; Roblox calculates a `UICorner` scale on the plate's shorter side, so
  the close stays a circle at 22 px there and keeps its 18 px circle at the default size. Position,
  hit target, glyph, selection ring and every non-icon shape are unchanged.
- The demo entry waits for its sibling `Ui` module before requiring it
  (`demo/Demo.client.luau`). StarterPlayerScripts can run the LocalScript before that ModuleScript
  is present. This is a demo-place change only; the package is unchanged by it.

### Evidence

- 234 specs pass and 336 of 336 mutants are killed on LuneBlox 0.12.3.
- The type check, demo place build, pesde package check, and the strict, file-size, English, format
  and lint gates pass.
- The built [demo](demo/README.md#check-the-resized-close) started cleanly in Studio. Its default
  36 × 36 icon read an 18 px radius and the 44 × 44 close read 22 px. A native press closed the
  modal on desktop and iPhone 7 landscape emulation, with no console warnings or errors.

### Not done

- The Studio demo used emulated phone input; physical-device input was not tested.

## 0.23.5 - 2026-12-09

Sheet dialogs clear Roblox's top-bar capsules by `Measure.GAP` and give their content breathing room below the header divider.

### Fixed

- Sheet headers start `Measure.GAP` (8 px) past `SafeArea.topbarFreeX` whenever platform capsules share the line (`DialogGeometry.sheetHeaderLeft`), matching `TopBar` instead of touching the system capsule edge.
- Sheet dividers sit `DialogGeometry.SHEET_DIVIDER_GAP` (4 px) below the 44 px top-line capsules (`DialogGeometry.sheetDividerY`), and sheet bodies begin `DialogGeometry.ROW_GAP` (8 px) below the 1 px divider (`DialogGeometry.sheetBodyTop`), matching framed dialogs instead of leaning on the rule.

### Evidence

- 234 specs pass and 336 of 336 mutants are killed on LuneBlox 0.12.3.
- The type check, demo place build, pesde package check, and the strict, file-size, English, format and lint gates pass.

### Not done

- Rendered sheet header and body spacing across devices remains consumer Studio acceptance work.

## 0.23.4 - 2026-11-30

A maintenance release. The kit, its API and its measured numbers are those of 0.23.3.

### Changed

- **Specs run on LuneBlox 0.12.3**, from 0.12.2. It carries upstream Lune 0.11.2's datatype fixes:
  `Vector2int16` and `Vector3int16` wrap their arithmetic and raise Roblox's divide-by-zero error
  instead of panicking; `BrickColor` returns Medium stone grey for unknown names and numbers, keeps
  the number of colors that share a name and takes zero-based palette indices; `CFrame.lookAt`,
  `lookAlong` and `new(pos, lookAt)` no longer produce NaN when looking straight up or down, and
  `fromAxisAngle` normalizes its axis; `NumberSequence.new` and `ColorSequence.new` validate their
  keypoints; `PhysicalProperties.new` clamps its components to Roblox's ranges; `Color3` gains
  `GetLuminance`, `GetContrastRatio` and `GetContrastingColor`; instance reference properties accept
  nil; and creating and destroying instances from several threads no longer races. The `@lune`
  typedef alias follows the runtime.
- **Every other tool and workflow action was checked and is already the latest stable release**:
  rojo 7.7.1, luau-lsp 1.70.1, selene 0.32.0, stylua 2.6.0, lefthook 2.2.4, pesde 0.7.6,
  `actions/checkout` 7.0.1 and `CompeyDev/setup-rokit` 0.2.1.

### Evidence

- 233 specs pass and 332 of 332 mutants are killed on LuneBlox 0.12.3.
- The type check is clean, the pesde package carries all 80 files of `src/` and nothing of `demo/`,
  `tests/` or `scripts/`, and the strict, file-size, English, format and lint gates pass.

## 0.23.3 - 2026-11-30

A maintenance release. The kit, its API and its measured numbers are those of 0.23.2.

### Changed

- **Specs run on LuneBlox 0.12.2**, from 0.11.4. The update moves Luau from the patched 0.740 to
  0.748, the release the Roblox client 0.748.0.7481526 runs: the fast flag table is regenerated
  against that client and holds 33 flags, 32 of them enabled, and the solver builds its embedded
  builtin definitions with methods. The `@lune` typedef alias follows the runtime.
- **The tools are refreshed**: pesde 0.7.6 from 0.7.4 and lefthook 2.2.4 from 2.2.2. Rojo, luau-lsp,
  selene and stylua were checked and are already the latest stable releases, and so are the workflow
  actions.

### Evidence

- 233 specs pass and 332 of 332 mutants are killed on LuneBlox 0.12.2.
- The type check is clean, the pesde package carries all 80 files of `src/` and nothing of `demo/`,
  `tests/` or `scripts/`, and the version, strict, file-size, English, format and lint gates pass.

## 0.23.2 - 2026-11-26

Vertical tab labels wrap at their configured text size, without shrinking the font or touch target.

### Fixed

- Vertical Tabs set TextWrapped; horizontal strips keep single-line labels. No new compact skin, font scaling or height policy is enabled.

### Evidence

- A consuming client measured a 103-by-20-pixel label in an 88-pixel rail, spilling 15 pixels before this fix.
- One source-configuration regression executes the shipped text assignments on real LuneBlox TextButtons, checking vertical and horizontal modes, default and custom text size, and unchanged icon text.
- Two property mutants must fail that exact named configuration assertion. This is not a fake renderer or a claim that Tabs.mount runs outside Roblox.

### Not done

- Rendered text wrapping, long translations, badges and gamepad focus remain consumer Studio acceptance work.
- A short scaled dialog can leave less body height than a single 40-point tab needs. This release does not introduce a sheet policy or independently scrolling rail; those need an explicit host choice.

## 0.23.1 - 2026-11-26

Scaled strips and short dialogs stay inside their available space; safe-area listeners release with their owner.

### Fixed

- Tabs convert measured pixels to layout points through their fixed cross axis before fitting.
- Tight dialogs yield their preferred minimum height to the real viewport and honor the caller's height cap.
- SafeArea.follow and SafeArea.bind stop on destruction as well as explicit unmount, invalidating queued callbacks first.

### Evidence

- Two new arithmetic cases and two new mutants cover fitting and scaled viewport bounds.
- Isolated Studio Edit probes reproduced 672 pixels of tabs in a 450-pixel strip and an offscreen footer at 1.5 and 2 times scale.
- A real TopbarInset connection stayed connected after its GUI was destroyed before the fix; the fixed follow probe disconnects it.

### Not done

- Full rendered focus, gamepad and device-matrix checks remain consumer acceptance work; these are not claimed by the arithmetic suite.

## 0.23.0 - 2026-11-23

A framed header can ask for air between its content and the divider.

### Added

- **`DialogSkin`'s `headerGap`.** A framed dialog's divider sits directly under its header's ink, as
  Roblox's own menu draws it — which reads as leaning on the line when a skin has also compacted the
  header and padded the panel's top. `headerGap` (never negative, 0 when left out) moves the divider
  that far down and starts the body below it, so a skin can give its header equal air above and below.
  A sheet's header keeps the platform's own line, hugging it as before. Held by the resolver spec and
  one new mutant.

### Not done

- The rendered divider spacing builds Instances, so it is looked at in the game that asked for it;
  the resolver's clamping and fallback are held by `tests/unit/DialogSkin.luau`.

## 0.22.0 - 2026-11-23

A dialog's skin can tune its header height, title size and edge padding.

### Added

- **`DialogSkin`'s `sidePadding`, `topPadding`, `headerHeight` and `titleSize`.** A game whose panel
  is tighter than Roblox's Escape menu (which gives 24 pixels to its sides and 48 to its header) can
  name its own padding and header height through `skin`. `DialogSkin.resolve` clamps padding to at
  least 0, `headerHeight` to at least 24 and `titleSize` to at least 10, falling back to the host's
  defaults for non-numbers; `DialogHeader` sizes the close button inside the compact header and
  centres it vertically. Held by a new spec in `tests/unit/DialogSkin.luau` and three new mutants.

### Not done

- The rendered header and padding build Instances, so they are looked at in the game that asked for
  them; the resolver's clamping and fallbacks are held by `tests/unit/DialogSkin.luau`.

## 0.21.0 - 2026-11-23

A dialog's tabs can stand in a vertical rail on the reader's leading side.

### Added

- **`Tabs`' `vertical` option: a rail on the reader's side instead of a top row.** On a landscape
  phone a horizontal tab strip takes a quarter of a sheet's body before the content begins; a
  vertical rail (`vertical = true`) stands along the reader's leading edge (`TabFit.RAIL_WIDTH` 88
  when `width` is left out, anchored to the right when `Host.rtl` is active), stacks its tabs from
  top to bottom, and shares a shorter body's height through `TabFit.height`. Bumpers step the rail
  top-to-bottom regardless of text direction.
- **`TabFit.height` and `TabFit.rail`, the pure arithmetic behind a vertical rail.**
  `TabFit.height(span, count, gap, most)` divides a rail's height evenly when the tabs do not fit
  and never squeezes a tab under `TabFit.SHORTEST` (40); `TabFit.rail(bodyWidth, railWidth, gap,
  rtl)` returns `{ railX, contentX, contentWidth }` for the rail and the page beside it, mirrored for
  right-to-left readers and clamped so a narrow body never goes negative. Held by two new specs in
  `tests/unit/Tabs.luau` and five new mutants in `tests/slips/Tabs.luau`.

### Not done

- A vertical rail's own Instance layout and right-to-left anchoring build Instances, so no spec
  runs `Tabs.mount` off Roblox: the height sharing and rail split (`TabFit.height`, `TabFit.rail`)
  are held by the specs and their mutants, and the rail is looked at in the game that asked for it.

## 0.20.0 - 2026-11-22

A dialog can be the game's own room.

### Added

- **`Dialog`'s `skin` option: a panel a game paints rather than Roblox's own.** A fill, how much of
  the world shows through it, the framed panel's corner, the scrim over the world, and a shading
  gradient across the fill (`{ panel?, panelTransparency?, corner?, backdropTransparency?,
  gradient?, gradientRotation? }`). Every field left out stays what was measured off Roblox's menu,
  so a dialog that asks for nothing draws exactly what it drew before. A sheet still rounds its
  corner off to nothing, and the scrim, the X, the gamepad's focus and the close rules are the
  dialog's own, untouched.
- **`Surface` paints a game's plate.** `Surface.mount` takes `fill`, `fillTransparency`, `corner`,
  `gradient` and `gradientRotation`: a plate answerable to "where is the light" without a texture,
  a square plate when the corner is 0, and Roblox's own panel or tile when nothing is asked.
- **`DialogSkin`, the pure arithmetic behind a skin.** `DialogSkin.resolve(skin, defaults)` clamps a
  share of the screen into 0..1, never lets a corner go negative and falls back to the default for a
  value that is not a number; it builds no Instance, and `tests/unit/DialogSkin.luau` holds it with
  five mutants of its own.

### Not done

- What a skin draws builds Instances and reads `GuiService`, so no spec runs it: the arithmetic it
  rests on (`DialogSkin.resolve`) is held by the specs and their mutants, and the panel was looked at
  in the game that asked for it. A gradient's own appearance on a rounded panel is judged by eye,
  never by a spec.

## 0.19.1 - 2026-11-22

The X stayed where the locale put it.

### Fixed

- **`DialogHeader.fit` put the X back on the right.** The X's side is mirrored once at mount, as the
  Escape menu's is; the line that lays a header down for a sheet set the X's position again from
  `1, 0`, so every dialog — framed or filled — drew its X past the header's right edge instead of on
  its left. Only the X's own line moves now, and its side is left as the mirror put it. Found by
  looking at a sheet in the game that asked for it, after 0.19.0 was published.

## 0.19.0 - 2026-11-22

A phone's dialog fills the phone.

### Added

- **`Dialog`'s `sheet` option: a dialog that fills a screen too short to frame it.** Where
  `DialogGeometry` takes the tight margins — a landscape phone, or a window squeezed until the
  margins would eat the panel — the panel is the whole screen instead, from the device's own top
  edge to its bottom, with its corner rounded off to nothing, and nothing above its line. Its header
  stays: the X and the title stand on Roblox's own line, the title's ink beginning past the
  platform's capsules (`SafeArea.insetMinX`, followed when a voice icon or a language load moves
  them) and ending short of the game's own corner (`rightReserve`, in the kit's units at the bar's
  scale, as `TopBar`'s). A screen with room keeps the framed dialog, and a page is never a sheet: a
  game asks once and every phone-sized screen answers the same way, as a device emulator shows.
- **`DialogGeometry`'s `Frame.tight`.** Whether a panel was laid flush — the branch whose margins
  are `TIGHT_MARGIN` — rather than framed with air round it. A sheet fills exactly those screens and
  no others. `DialogGeometry.page` answers `tight` too, a page being a panel with nothing round it.

### Changed

- **The panel a dialog draws in is its own module.** `DialogPanel` builds the backdrop, the panel
  and its padding, the tap blocker, the title row, the body and the footer, and lays them out for a
  frame of the screen; `Dialog` keeps the opening, the closing, the focus and the modal state.
  `Dialog`'s own API is unchanged.

### Not done

- A sheet's own placement — the platform's line read at the bar's scale, the X moved onto it, and
  the body beginning under it — builds Instances and reads `GuiService`, so no spec runs it: the
  arithmetic it rests on (`DialogGeometry.tight`, `page`, and `scaled`'s pass-through) is held by
  the specs and their mutants, and the placement was looked at only in the game that asked for it.

## 0.18.2 - 2026-11-18

A game can paint its own sign.

### Added

- **`World.surface(part, options)` paints one face of a part** with the kit's UI: the board a
  player reads instead of a plate that follows the camera. The game chooses the face, the pixels
  per stud and how much world light the paint takes, and fills it with `Native.text` and its own
  frames.
- **`World.portrait(parent, options)` is a round picture with a rim**, the mark a game hangs over a
  player's own thing: a head shot cut to a circle, a rim that keeps it readable over water or
  grass, and a dark plate left showing while the picture has not come. Both are Instances and are
  proven by the type gate and the demo, not by a spec; nobody has looked at them in Roblox yet.

## 0.18.1 - 2026-11-18

A plate in the world is drawn.

### Fixed

- **`World.mount` returned a BillboardGui that was never parented, so nothing appeared.** The gui
  now hangs off the part it adorns. A plate's `destroy()` still removes it with the shell.

## 0.18.0 - 2026-11-18

A plate can stand in the world.

### Added

- **`World.mount(adornee, options)` holds a plate over a part.** A BillboardGui carrying the kit's
  own `Surface` face, so a sign beside a pier, a card over a boat or a name over a stall reads as
  the same material as the top bar. The game passes the size in BillboardGui offset pixels and the
  draw distance, because how big a sign must be is a question about the world it stands in; the
  plate ignores the world's lighting so it stays legible at night, and states its own
  `ZIndexBehavior` as the dialog does. `destroy()` is silent and removes the plate with the shell.
- **`World.image(parent, asset, options)` is a corner-rounded image slot** for the pictures a game
  owns: a player's head shot, a painted map, a species portrait. An empty asset draws nothing.

### Not done

- Both are built from Instances only, so the suite cannot run them and no mutant covers them: they
  are checked against the Roblox API by the type gate under both solvers, drawn in the demo place,
  and **nobody has looked at them in Roblox yet**. The size that reads well at a distance, and the
  draw distance for a pier, are a game's measurements, not the kit's.

## 0.17.2 - 2026-11-16

A page is drawn in the device's own safe area.

### Fixed

- **A page ran under a notch or an island.** `ScreenInsets.None` gave a page the whole device screen,
  which is right on a plain phone and wrong on a notched one: the Dynamic Island takes 62 pixels a
  side in landscape on an iPhone 17 Pro, so the page's title and its corner tabs were drawn under it,
  and the page read crooked beside the same page on an iPhone 7. A page takes
  `ScreenInsets.DeviceSafeInsets` now: the device's safe area and not the core UI's insets, so it
  still begins on Roblox's own line and no longer under the hardware.

## 0.17.1 - 2026-11-15

A page begins at the device's own top edge.

### Fixed

- **A page was a strip's height above the screen.** The dialog's gui is kept inside the device's safe
  insets, which is right for a panel that stands below Roblox's buttons and wrong for a page that
  shares their line: the whole page was lifted by the strip (58 pixels on a phone) and the bottom of
  the screen was left bare. A page's gui is `ScreenInsets.None` now.

## 0.17.0 - 2026-11-15

A dialog can be a page, and a tab can carry a picture over its word.

### Added

- **`Dialog`'s `page` option: a page rather than a dialog.** With `page = true` the panel is the whole
  screen from its own top edge (`DialogGeometry.page`), its header and its divider are not drawn, its
  padding is nothing and its body is the whole panel, so a game's page begins on Roblox's own line
  and takes every pixel under it. The backdrop stays to hold the taps and is not seen. The page's own
  line keeps clear of the capsules it does not own (`SafeArea.insetMinX`), and every other part of
  the dialog is as it was: the safe area, the bar's scale, the modal state, the touch controls
  stepping aside, the focus ring, `setOpen`, `observe`, `changed`, `destroy`.
- **`DialogGeometry.page(width, height, scale)`.** The page's panel as plain numbers, held by
  `tests/unit/DialogGeometry.luau`: the whole screen, divided by the bar's scale and never by nothing.
- **`Tabs`' `icon`.** An entry may carry a picture over its word — an image's id, or a function that
  draws the game's own face into the holder the kit gives it. A strip with pictures is taller by
  `TabFit.ICON` and its words are drawn at `TabFit.ICON_TEXT`, under the picture.

## 0.16.1 - 2026-11-14

A dialog taken away by the gui it was made in no longer destroys itself a second time.

### Fixed

- **A dialog laid down by its holder is released, not destroyed again.** `Dialog.new` connected the
  gui's `Destroying` to the `destroy` a game calls by hand, and that function ended with
  `gui:Destroy()`: a game that destroyed the instance the dialog was parented to ran it while the
  gui's parent had its `Parent` property locked, and every such teardown warned `The Parent
  property of ... is locked`. The cleanup -- the modal state, the safe-area binding, the backdrop's
  and the close button's connections, the `changed` event -- is `release` now; `destroy` runs
  `release` and then destroys the gui, so a gui the engine is already taking is only released. The
  handle's `destroy`, `setOpen`, `observe`, `changed` and every other name are as they were.

### Not done

- Not covered by this repository's suite: `Dialog.new` builds Instances and reads `game`, which the
  LuneBlox specs cannot run. The evidence is a consuming game's cloud suite, where the same specs
  produced ten of those warnings under 0.16.0 and none under this release.

## 0.16.0 - 2026-11-12

Roblox's Reduce Motion setting is now honoured, and the right row can be kept clear of the health
bar Roblox draws at the right of its own top bar.

### Added

- **Reduce Motion.** `Host.motion()` answers `"Full"` or `"Reduced"` (`HudBlox.Motion`) for anything
  about to move, and `Host.set({ motion = ... })` overrules Roblox's
  `GuiService.ReducedMotionEnabled` for a game that treats a movement as information. The setting is
  read each time, never cached: it can be flipped in Roblox's menu while a game runs.
- Under `"Reduced"`, `Flight.send` makes no icon, touches no pool and opens no connection, and every
  `landed` runs at once in order, so a reward still counts; `Flight.pulse` does nothing; `Button`'s
  press squash is skipped with the press and its sound kept; the backpack's picked-slot pulse holds
  still. A rest running out is a timer, not movement, and keeps sweeping.
- `TopBar.mount(gui, theme, { rightReserve = n })` and `row.rightReserve(n)` keep room at the right
  of the line for what the platform draws there itself — the player's health bar, which
  `GuiService.TopbarInset` does not describe. The width is the game's word, in `Measure`'s units, so
  it is drawn at Roblox's scale with the rest of the line. `row.rightReserve(0)` gives the width
  back while the bar is not there.
- `Layout.top(screen, insetMinX, leftCount, { rowTop, scale, rightReserve })`, and `Layout.Top`
  carries `rowRightInset`: the gui's right edge to the row's right edge. `HudBlox.TopOptions` and
  `HudBlox.TopBarOptions` name the two tables.

### Fixed

- A row whose top is exactly 0 is placed there. `Layout.top` used to read `rowTop = 0` as "not
  given", which is where a gui that respects the inset puts its row.
- The public pointer examples no longer put `Pointer.hold` and `Pointer.activate` on one button: the
  same press reaches both, and a game copying that would run its action twice.

### Changed

- `Layout.top`'s trailing `rowTop` and `scale` numbers are one options table.
- The icon frames' dressing and pooling moved from `Flight` to the new `FlightIcons` module, which is
  internal; nothing about the pool changed.
- `tests/unit/Host.luau` specs the motion arithmetic; two mutants (the game's word ignored, the
  setting inverted) and two more for the reserve (reserve ignored, reserve not scaled) joined
  `tests/Mutants.luau`. `luneblox run tests/Mutate --yes` kills 307 of 307.

### Not done

- `GuiService.ReducedMotionEnabled` itself was not exercised off Roblox: `Host.motion` is one
  service read, unproven by the suite. No live client had the setting flipped in its menu during
  this change, and the `Flight`, `Button` and `Slot` wiring is type-checked, not played.
- The health bar's width was not measured, so `Measure` holds no number for it and the kit offers no
  default: a game passes its own `rightReserve` until a live measurement exists. The overlap itself
  is also unverified in a live game, on a phone, at `HealthDisplayType.AlwaysOn` and at television
  scale.
- The mobile multi-touch checklist was not run on a real phone: a thumb holding the joystick while
  an icon is tapped, two fingers on one button, a tap during a drag, and a tap while a text field is
  focused. The single-owner capture is specified and mutation-checked, but the device run is the
  proof, and it has not happened.
- The same PR lessons that TopbarPlus learned were checked and needed no change: no `tick()`, no
  `typeof` guard, no loop that mutates what it walks, and every device test is about the device
  rather than `PreferredInput`.

## 0.15.1 - 2026-11-09

A tap on an empty part of a dialog's panel closed the dialog. The dialog's `ScreenGui` kept the
engine's default global `ZIndexBehavior`, so the panel's transparent `TapBlocker` at `ZIndex` 0
sorted behind the backdrop at `ZIndex` 1: `PlayerGui:GetGuiObjectsAtPosition` at a panel point
listed Panel, Backdrop and TapBlocker, and the backdrop's `Activated` fired. The panel is the
later sibling, so ordering the GUI by sibling draws its subtree over the backdrop while the
blocker stays under the panel's own content.

### Fixed

- **A dialog orders its GUI by sibling**: `Dialog.new` sets `Enum.ZIndexBehavior.Sibling` on its
  `ScreenGui`, so a press on the panel reaches `Panel.TapBlocker` and never the backdrop, and a
  press outside the panel still reaches the backdrop and closes the dialog.

### Not done

- The instance-level tap ordering is not covered by an offline spec: `Dialog` builds Instances,
  which the LuneBlox suite cannot run. It was verified in a live Roblox client (Fish, 2026-11-09):
  with the default global ordering, a tap at a measured panel point of the open dialog fired
  `Backdrop.Activated` and closed it; with only `ZIndexBehavior.Sibling` set at runtime, the same
  tap fired `Panel.TapBlocker.Activated` and the dialog stayed open, while a tap outside the panel
  fired the backdrop and closed it.

## 0.15.0 - 2026-11-09

### Added

- `Surface.mount` builds native plain/panel/tile containers with owned padding; `Surface.row`
  owns horizontal flex layout. This is a styled component seam, not a raw property constructor.
- `Progress.mount` owns a native track and fill with finite fraction clamping. `Viewport.mount`
  provides an active transparent viewport slot; camera, world and 3D content belong to the host.
- `Pointer.hold`, `Pointer.drag` and `Pointer.activate` own UI bindings. A hold accepts one
  mouse/touch owner, releases it exactly once, and cancels on hidden/disabled ancestry,
  lost window/text focus, removal or teardown. Terminal teardown disconnects global listeners
  before invoking the host release callback. Drag ignores other fingers.
- `Native.state` owns eligibility and selected/disabled native appearance.
- `Dialog.observe`, `isOpen`, `destroy` and options `onClose`, `minimumHit`, `scale`. Observers
  run synchronously after ownership effects. User close alone calls `onClose`; programmatic
  close and destroy do not. Destroy is silent, idempotent and prevents reopening.
- Seven pure regression specs and twelve named semantic mutants for fraction/hit safety,
  synchronous/reentrant modal transitions and single-owner capture. A complete public
  consumer and demo exercise the new signatures under both solvers.

### Changed

- Dialog Close is at least 44 pixels with a 48-pixel header; measured Native icon metrics remain
  unchanged. Explicit dialog density never scales below one. Default device chrome is retained.
- Dialog visibility now changes synchronously, without stale open/close animations. Unique
  ownership scopes and SafeArea disconnects prevent one dialog releasing another or outliving
  its destroyed GUI. Existing `changed` BindableEvent and all old signatures remain available;
  use `observe` where queued lifecycle delivery would be unsafe.
- Demo serialized verification includes its new UI ModuleScript. Mutation checks require the
  exact named semantic assertion for the new ownership modules, not arbitrary load failure.

### Not done

- No new Roblox engine playtest or appearance acceptance. Instance construction, actual focus,
  deferred engine signals, mouse/touch interruption, viewport rendering, multi-dialog teardown
  and physical touch targets are type-checked, not proven by the pure suite or serialized demo.
- This library release does not migrate or publish any game. Native acceptance limitations from
  earlier releases remain open.
- pesde 0.7.4 probes the absent upstream `lune` command during install and reports
  `failed to extract lune version: failed to split lune version output`; it still generates
  the correct no-dependency lockfile. The pinned LuneBlox test runner is unchanged.

## 0.14.1 - 2026-11-06

The package's code is 0.14.0's. The specs and the demo build run on LuneBlox 0.11.4.

### Changed

- **LuneBlox 0.11.4**, from 0.11.3, runs the specs and gates; the `@lune` typedef alias follows it.
  It preserves numeric attribute precision, fixes empty-model DOM retention and conditional-spill
  bookkeeping, and refreshes fast flags against Roblox client 0.746.0.7461267. Luau remains 0.740.

### Not done

- No new Roblox playtest was performed. The native acceptance and intent-observation limitations
  recorded for 0.14.0 still apply; protocol fixtures are not native acceptance.

## 0.14.0 - 2026-11-05

### Added

- Independent `TouchControls.hold(reason) -> ControlRelease` tokens for all-input movement holds;
  same-reason nesting, reversed/idempotent release and legacy set bits remain independent.
- Pure ownership, protocol validation, boolean suppression and session modules with regression
  specs, including suspended discovery scheduling. Thirty control semantic mutants must fail
  exact named assertions in a disposable source/test snapshot; neither setup errors nor arbitrary
  nonzero exits qualify.

### Changed

- Validated modern StarterPlayer ControlModule.Enabled first, PlayerScripts modern second, then
  legacy GetControls. One backend only; active 0.1-second reconciliation retries missing/replaced
  resources and reasserts modern plain-table changes. No require-time service access or runtime deps.
- Late/recreated TouchGui adoption and observed reenable intent, deferred own-write generations,
  synchronous observed reenable suppression and nonblocking generation-bound module discovery.
  Final release restores existing resources even while discovery is suspended; teardown invalidates
  first, restores controls, then adopted/live GUI resources without overwriting unadopted intent.
  Both available replacement bindings are captured before sibling writes; own backend toggles
  do not replace GUI intent. Synchronous and read-at-delivery queued side effects have fixtures.
  A preexisting unadopted live GUI keeps its own captured value even if backend restore toggles it,
  including one that arrived too late to be adopted; no snapshot means best-effort created state.
- Legacy set bits still stop touch/gamepad movement only; the new hold API also stops keyboard
  movement. Consumer fixture and demo exercise a separately owned all-input hold.

### Not done

- Native PlayerModule discovery/behavior, Roblox deferred signals, character respawn, real
  desktop/touch/gamepad transitions and listener/polling teardown have not been run in Roblox.
  Protocol fixtures are not native acceptance. The demo is built/read back, not playtested.
- Legacy GetControls has no verified enabled getter: release is best-effort Enable, not exact
  preservation of a prior disabled state. Outside false assignments while already forced false
  are unobservable in native GUI signals/plain tables. Observed true intent is retained despite
  deferred own false notifications. True-then-false transitions completed before native signal
  delivery/plain-table reconciliation are also unobservable; queued mocks use current-value reads.

## 0.13.4 - 2026-10-28

The package's code is 0.13.3's. The suite gains specs over real `UICorner` instances.

### Added

- **Real `UICorner` specs on LuneBlox** (`tests/unit/InstanceMigrations.luau`): writing the retired
  `CornerRadius` sets all four replacement radii, a replacement radius answers the legacy read, and
  the migrated radii survive a Roblox binary model round-trip. The specs run in the suite on every
  push. Behaviour inside Roblox does not change; the gain is for local Instance and model tests.

## 0.13.3 - 2026-10-27

The package's code is 0.13.2's. The specs and the demo build run on LuneBlox 0.11.3.

### Changed

- **LuneBlox 0.11.3**, from 0.11.2, runs the specs and the gates. Its reverse property migrations
  include `UICorner.CornerRadius`, which is useful for local Instance and model tests, and its
  compression dependencies include security fixes. The `@lune` alias follows it.

## 0.13.2 - 2026-10-25

The package's code is 0.13.1's. The specs run on LuneBlox 0.11.2.

### Changed

- **LuneBlox 0.11.2**, from 0.11.1, runs the specs and the gates. It sets the fast flags of the Roblox
  client 0.744, which turned `DebugCodegenOptSize` off, and its macOS binaries are built with Clang
  21. Its `luneblox setup` leaves `.luaurc` as it is but for the alias, since this project keeps the
  Roblox types. Every other tool and CI action was already at its latest release.

## 0.13.1 - 2026-10-25

The package's code is 0.13.0's: two of its requires change places, and nothing else does. What
changes is how far it is checked. LuneBlox 0.11.0's `luneblox setup` had put `Enum` and `warn` in
`.luaurc`'s `globals`, and luau-lsp types a name listed there as `any` over the Roblox definitions,
so no use of `Enum` in `src/` or the specs was type-checked. LuneBlox 0.11.1 takes them out again in a
project that keeps the Roblox types, and with `Enum` typed the whole gate is still clean.

### Changed

- **The toolchain is at its latest releases**: LuneBlox 0.11.1, StyLua 2.6.0 and lefthook 2.2.2.
  StyLua 2.6.0 sorts two requires differently, in `Backpack/init.luau` and the `Tabs` spec.
- **`.luaurc` declares no globals**, so `Enum` is checked against the Roblox definitions:
  `local n: number = Enum.KeyCode.A` is an error again.

## 0.13.0 - 2026-10-24

A game's top row wrapped on phones whose players had set Roblox's text size to Larger or Largest:
its live log showed a pinned number 97 points wide at Larger and 109 at Largest, where the game's
own reckoning of the row had one width for every player. The engine measures text at the
player's size, so `Pill.measure` had the right answer at first, but kept it by font, size and
candidates alone: a player who changed the setting while playing got the old width back, and a
pinned label stayed as narrow as it was.

### Added

- **`TextMemo.key` takes the player's text size**, an optional sixth argument (the name of
  `GuiService.PreferredTextSize`), kept at the key's end behind a separator of its own, so no list
  of candidates reads as a shorter list and a text size. Left out, a key is what it was.

### Changed

- **`Pill.measure` keeps an answer by the player's text size** as well, so a new setting is
  measured again.
- **`Pill.pinWidth` pins its label again when the player changes the text size**, and lets go of
  the setting's signal when the label is destroyed.

### Not done

- `Layout.pillWidth` still adds the widths it is given and measures nothing: a game that works the
  row out ahead of time gives it the measured width (`Layout.pinned` of what `Pill.measure`
  answers), not a constant.
- `Pill.pinWidth`'s second pin, on a change of the setting, runs only in a game: no spec here
  changes the engine's text size, and Studio cannot.

## 0.12.3 - 2026-10-22

A game that turns the world's prompts off for a camera shot of its own found them on again as
soon as any panel opened or closed: `Focus` wrote `ProximityPromptService.Enabled` on every push
and pop, true whenever no pad held the panel, whatever the game had set.

### Fixed

- **The world's prompts are the game's.** `Focus` writes the switch only when its own hold
  begins or ends: off as a pad takes a panel, and back to what the game had it at as it lets go.
  With no pad in hand, a panel opening or closing leaves it alone. The rule is **`PromptHold`**
  (`new`, `step`, `apply`), plain Luau with its specs and three slips.

### Not done

- A game that changes the switch while a pad holds a panel gets back what it had when the hold
  began, not what it wrote meanwhile.

## 0.12.2 - 2026-10-22

A game's owner, on a television, found the gamepad's ring drawn over a button's key picture, half
of it hidden. The engine draws its selection mark over the control and all that is on it, and
draws none of the mark's own children, so nothing could be put above it.

### Fixed

- **The ring is the kit's own drawing**, in a layer of its own over every gui
  (`Ring.DISPLAY_ORDER`, 1000), following the control in focus each frame and cut where the list
  it stands in ends. The engine is given an empty mark (`Ring.square` and `Ring.round` return it).
  **`Ring.say`** draws the pictures the control or its tile wears again over the outline, where
  they stand, and hides them under it meanwhile; a control with none gets A's.
- **A gui's own UIScale counts**: what a point is drawn at (the ring's corners, the margin a list
  scrolls by) included the UIScales up to a ScreenGui but not one on the ScreenGui itself, as
  `SafeArea.follow` puts on a column of buttons down the edge.

## 0.12.1 - 2026-10-22

A game's owner, checking 0.12.0 on a television, found a picked card's outline cut off at the
top of a list, and no A on a card the ring stood on.

### Fixed

- **A list shows the control in focus with room round it**: **`PadScroll.reveal`** scrolls the
  list the ring stands in so the control shows whole with `PadScroll.MARGIN`, 10 points, round
  it; the engine scrolls to the control's own edges, and the ring and an outline drawn outside
  them were cut off. Where the canvas goes is **`PadScroll.into`**, plain numbers: 3 specs and
  3 mutants. The stick's scroll is kept between the canvas's ends in pixels, as the canvas is
  scrolled.
- **`DialogColumn.RING_ROOM`** is the ring's width and four points, room for a picked card's own
  outline too.
- **A on whatever the ring stands on**: **`Ring.say`** puts A's picture on the control in focus
  when it says no key of its own (a dialog's X wears B, a tile's buttons their keys), and takes it
  off as the ring leaves, the same on every control of every panel.

## 0.12.0 - 2026-10-22

The top line is drawn at Roblox's own scale. On a television Roblox draws its bar half again as
large (a strip of 87 against a computer's 58, the menu button 66 x 66 at x 24 and y 18), and the
kit's capsules and buttons stood beside it at a computer's size, smaller than Roblox's and out of
its line. A phone or any device that draws the bar at another size is followed the same way.

### Added

- **`Measure.STRIP`**, 58: Roblox's strip on the computer the other numbers were read on.
- **`Layout.scale(strip)`**: Roblox's scale of its bar, the strip's height over `Measure.STRIP`, 1
  for a strip that is not reported. 1 spec and 2 mutants.
- **`SafeArea.chromeScale()`**: that scale on the running device, for what a game stands beside or
  under the bar. **`SafeArea.follow(gui)`** keeps a gui of the game's own (a column of round
  buttons down the edge) at it, as the bar changes.

The rest of a game's pad, which a game had to write for itself and the next would again:

- **`PadCard.hold(name, root, first, options)`**: a card the game draws by hand holds the pad
  while it is shown, as a dialog does, the ring on `first` with A's picture, B doing `back` with
  its picture on `cancel`; a card built hidden takes the pad as it is shown.
- **`PadPage.first(root)`**, **`PadPage.ring(root)`**, **`PadPage.whole(frame, inner, press)`**: the
  first control of a part of the screen as `Pick` orders it; the ring put on it once a page drawn a
  share of a frame at a time is there; a tile walked whole by the ring, A pressing its button.
- **`PadChord.bind(chords)`**: a bumper held as a chord, the face buttons and the D-pad pressing what
  the game names from anywhere, each control wearing its key while the bumper is down and the
  bumper's own picture standing where the game says while it is up; the world's prompts off while
  a chord is held. **`PadChord.match`**, the rule, is plain data: 2 specs and 3 mutants.
- **`Tabs`' bumpers** leave the tabs out of the ring's walk and put the ring on the turned page's
  first control.

Every dialog walked the same way on a pad, in every game (a game's owner, testing on a pad: a
wardrobe whose last row had one card could not be reached from the middle column, the stick
swung the camera behind a list, and the top row's ring was cut off):

- **`Pick.toward`**, and **`Steer`**: a press of the D-pad or the stick goes to the nearest
  control that way, straight in line or, when none is, beside the line (a step aside weighs
  `Pick.ASIDE`, 2, steps along); `Focus` writes it on the control in focus as the engine's
  `NextSelection` of each way, and keeps a way a game wrote itself. 4 specs and 3 mutants.
- **`PadScroll`**: while a panel holds the pad, the right stick scrolls the list the ring stands
  in, and neither it nor the triggers reach the camera. **`PadScroll.step`**, how far a tilt
  scrolls, is plain numbers: 3 specs and 3 mutants.
- **`DialogColumn.mount(body, options)`**: the one column a dialog's body scrolls in, with room
  round its lines for the ring, the bar in a strip of its own with air before it.
- **`PadPage.tile(frame, keys)`**: a tile walked whole whose buttons each say their key while the
  ring stands on it (A wears or buys with stars, X buys with Robux), the first of a key whose button
  is shown pressing; **`PadPage.whole`** is a tile of one A, and now says it on its button.
- **Dialogs at Roblox's scale**: **`DialogGeometry.scaled`** lays a panel out in points of the
  bar's scale and `Dialog` draws it at that scale, half again as large on a television and still
  on the screen. 2 specs and 3 mutants. **`SafeArea.follow`** takes a card drawn by hand too.
- **A key's cap black on white**: `PadGlyph` fills the engine's cut-out letter with black and
  edges the white; a D-pad's way is a white disc with a black arrow. **`PadGlyph.shape`** says
  which a key has: 2 specs and 3 mutants. **`Ring.fit`** rounds the ring as the control in focus
  is rounded, at the scale it is drawn at.
- **The specs run on LuneBlox 0.11.0**, which gives them Roblox's `Enum`: `PadChord.find` is
  checked with `Enum.KeyCode` values as a game calls it. 2 specs and 2 mutants.

### Changed

- **`PadGlyph.cap` and `PadGlyph.corner` return a Frame**, not an ImageLabel: the picture is one
  of the cap's parts.
- **`TopBar`'s left buttons stand in a holder of their own** (`LeftHolder`) that carries Roblox's
  scale: the button's own UIScale is its squash, and an object is drawn at one UIScale only.

- **`Layout.top(screen, insetMinX, leftCount, rowTop?, scale?)`** lays the line out at `scale`:
  the edge margin, the top, the gaps and each left button's step grow with it. Without a scale it
  is the line it was. **`Layout.fits(top, needs, scale?)`** draws written widths at the scale.
  The arithmetic's mutants were moved onto the scaled lines, and 2 more added.
- **`TopBar.mount`** draws the row and the left buttons at `SafeArea.chromeScale()` (a UIScale
  named `ChromeScale` on each), placed at that scale, and fits again as the bar changes. The wrap
  check and a capsule's holder read the row in its own units.

### Not done

- The UIScale on the row and the left buttons, `SafeArea.follow`, `PadCard`, `PadPage` and the
  chords' binding and pictures build Instances or read the engine's input, so they are not run by
  the suite; they are looked at in a game in Studio's ten-foot interface with a pad.

## 0.11.0 - 2026-10-22

A dialog says on a gamepad what its keys do, and a strip of tabs turns on the bumpers. A game's
owner, trying a dialog with a pad, could not tell what to press: the focus stood on the body's first
control, nothing showed that B closes, and the tabs could only be reached by walking the ring up to
them.

### Added

- **`dialog.primary(button)`** names the button A accepts with: the pad's focus starts on it each
  time the dialog opens, and it wears A's picture. Nil takes the name off.
- **The dialog's X wears B's picture** on a pad.
- **`Tabs.mount`'s bumpers** (`Options.bumpers`, true when left out): while the panel the strip
  stands in holds the pad (`Focus`), the left bumper turns it a tab to the left and the right one a
  tab to the right, the left one always leftward in a strip read from the right; the end tabs wear
  the bumpers' pictures. One binding serves every strip, and a bumper goes to the strip drawn in the
  panel on top. `Tabs.ACTION`, `Tabs.CAP`.
- **`TabFit.step(count, on, by)`**: the place a bumper takes a strip to, kept within its ends. 1
  spec and 2 mutants.
- **`Focus.within(object)`**: whether a control stands in the panel that holds the pad.
- **`PadGlyph.corner(parent, code, size)`**: a cap pinned on a control's lower right corner,
  `PadGlyph.INSET` in from it.

### Not done

- The bumpers' binding, the pictures and a dialog's first focus on its primary build Instances and
  read the engine's input, so they are not run by the suite; checked against the Roblox API by the
  type gate under both solvers, and in a game in Studio.

## 0.10.3 - 2026-10-14

The top row's wrap warning speaks only for a wrap that stays, and once a row. Until now it fired on
every change of the row's size while the row was taller than one capsule. On a phone a
landscape-only game draws its first frames at portrait widths, before the engine turns the screen,
and so the row warned for a moment that nobody saw, and again on every resize. The message carries
the sizes, so each one was a row of its own in an error report, and a wrap that stays was buried
among them.

### Fixed

- **`TopBar.mount`** warns only when the row is still wrapped one second after it wrapped. A wrap
  that ends sooner says nothing; a wrap that ends and comes back is timed from its return. The
  warning names the settle period.
- **Once a mounted row.** After its warning a row says nothing more for any later wrap; a row
  mounted again after `destroy` may warn again. `destroy` silences a check still waiting.

### Added

- `src/Wrap.luau`, internal like `FlightBook` and not in the kit's table: what a wrap is (taller
  than one capsule by more than a pixel of rounding, moved here from `TopBar`) and when it is
  reported, as plain data over a delay the caller hands in (`task.delay` in a game). 9 specs and 11
  mutants.

### Not done

- `TopBar`'s wiring (the size signal, `task.delay`, the message) is Instance code and the suite
  does not run it. It is type-checked under both solvers. It was not looked at in a game: neither
  the quiet startup on a phone nor a wrap that stays.
- One second is chosen, not measured: how long the screen's turn at startup takes on the slowest
  phone has not been read.

## 0.10.2 - 2026-10-12

A dialog, a top bar's menu and a backpack can be built and opened on a server. Until now the first
dialog opened there raised `ContextActionService:BindAction can only be called from a local
script`, so a game could not open one in a suite of its own that runs on a server: an Open Cloud
task, or a spec under `ServerScriptService`.

On a client nothing changes: every action is bound when it was, at the priority it was.

### Fixed

- **`Focus.push` on a server** no longer raises. It bound B ("back") through
  `ContextActionService`, which the engine allows from a client only. Everything else a pushed
  scope does there was already taken by the engine: the selection group, the selection it follows,
  the world's prompts, the touch controls.
- So **`Dialog`'s `setOpen` and `toggle`** work on a server: the panel is placed, shown, counted in
  `ModalsOpen` and closed again, and `changed` fires. Only B is missing, as there is no pad.
- **`PadMenu.bind`**, **the backpack's keys** (`Backpack.mount`: 1 to 0, the backquote, the
  bumpers) and **its Y button** bind nothing on a server, for the same reason. They build what
  they built.

### Added

- `src/Bindable.luau`, internal like `TextMemo` and `FlightBook` and not in the kit's table: the
  one place that asks whether an action can be bound (`RunService:IsClient()`).

### Not done

- This is Instance code, and the suite here does not run it: there is no spec and no mutant for
  it. It is type-checked under both solvers. What was run is a game's own suite, on a server
  through Open Cloud, with these four files in place of 0.10.1's: it opened a dialog, closed it by
  `setOpen(false)`, opened it again and read `ModalsOpen` at each step. With 0.10.1 the same suite
  raised on the first opening.
- `PadMenu.bind` and `Backpack.mount` were not run on a server at all. Their guard is the same
  line; whether the rest of a backpack is built there without a player has not been looked at.
- A client was not looked at again. The change there is one call that answers true.

## 0.10.1 - 2026-10-10

A maintenance release. The package holds the same 50 files of `src/` as 0.10.0, byte for byte: a
game that moves to it changes a version number.

### Changed

- The tools the repository checks itself with are the newest releases: LuneBlox 0.10.16, which runs
  the specs and the mutants, and lefthook 2.2.1.

## 0.10.0 - 2026-10-10

One press on a gamepad puts a thing of the open inventory in the hands. Until now A picked a slot up
to move it and X sent it across; to hold a thing from the inventory a pad's player sent it to the
bar, closed the inventory and stepped along the bar with the bumpers.

With a keyboard, a mouse or a finger nothing changes. On a gamepad A, X, B, the D-pad and the
bumpers do what they did in 0.9.0.

### Added

- **Y on the focused slot of the open inventory** equips the thing and closes the inventory, for a
  slot of the bar or of the inventory. On the thing already in the hands it puts it away and
  closes, because that is what a press on its bar slot does with the inventory closed; on an empty
  slot, or with the focus off the slots, nothing happens.
- The rule is `Backpack.Hands` (`src/Backpack/Hands.luau`), pure: `press` (`"equip"`, `"stow"`,
  `"none"` or `"pass"`, typed `HudBlox.BackpackHands`), `sinks`, `acts` and `button`. A spec for
  every row and 18 mutants.
- Y stays the game's own button outside the inventory. The backpack binds it as a
  `ContextActionService` action (`BackpackEquip`) when the inventory opens, at the priority a
  panel's B is bound at (`Host.set`'s `backPriority`, or `Focus.PRIORITY`), and unbinds it when
  the inventory closes, however it closes: by B, by its button or key, by a dialog opening or the
  hotbar being covered, and when the backpack's gui is destroyed. While the inventory holds the
  pad's focus every press of it is sunk, the ones that do nothing too; with the player off a
  gamepad, or another panel over the inventory, the press is passed on.
- `BackpackConfig.padEquip`: the button, `Enum.KeyCode.ButtonY` when left out; another key code
  for a game that wants one; `false` binds nothing.
- `PadAct` gains `"Equip"`: `Host.set`'s `padUsed` hears it once for each equip or stow by the
  button.
- `Focus.holds(name)`: whether the panel pushed under that name holds the pad now, on top of every
  other. `Stack.onTop(stack, name)` is its pure part, with a spec and three mutants.

### Changed

- **A game whose pad counter is typed to the five old acts no longer type-checks** against
  `padUsed`, under either solver: a function that takes fewer acts than the kit reports does not
  fit. That is how a new act has always reached a game, loudly; add `"Equip"` to the counter's
  type and to wherever the acts are listed.
- A backpack's gui destroyed with its inventory open now lets go of its focus scope and its
  listener for A and X as well; before, both outlived the gui.
- The README's status no longer says the Instance-building modules have not been run in a game.
  It names the modules a live game calls, the ones that run inside those, and what has only been
  type-checked.
- `tests/consumer/Game.luau` reached the 300-line cap: its backpack part is `tests/consumer/Bag.luau`,
  and the type gate reads the whole folder under the old solver.
- The README lists `"Move"` among the acts `padUsed` hears; it has been reported since the
  backpack came, and the line had never been brought up to date.

### Not done

- **Nothing of the button's Instance side has been run**, in a game or in the demo: the binding,
  the sink, the unbinding on each way of closing. `src/Backpack/Pad.luau` is type-checked under
  the new solver and the rule it follows is specified; the rest waits for a game and a pad.
- Whether a prompt that also sits on Y (a `ProximityPrompt` with `GamepadKeyCode = ButtonY`) can
  start from the same held press once the inventory has closed is not known. `Focus` switches the
  prompts off while a panel holds the pad and on again a frame after it lets go.
- No hint of Y is drawn. The inventory draws no hint for A or X either, so there was no place to
  follow; a game that wants one pins `PadGlyph.cap` where it likes.
- The demo place has no backpack and does not show this. The demo itself has not been run: it is
  type-checked and the place is built and read back; what it looks like on a device has been seen
  by nobody yet.

### Around the package

On main since 0.9.0 and not in the archive a game installs, which is 50 files of `src/` now (the
49 of 0.9.0, and `Backpack/Hands.luau`).

- `demo/`: a place that shows the kit (`sh scripts/build-demo.sh`, or `rojo serve demo`): the top
  line with a wallet that ticks, a reward flight on the shop button, a dialog with tabs behind a
  button that wears a count, a corner clock that steps aside for the dialog, and the D-pad's way
  to the top line. No assets needed: the icons are the resolver's tinted discs. It is the demo of
  pull request #12, rewritten against today's API; as first written it would have hidden the
  whole HUD with the clock (both stood in one ScreenGui), drawn the tabs over the body's text
  and left the clock's label without a size.
- The gates read `demo/`: stylua, selene, the strict-mode, file-size and English checks, and the
  type gate, which builds a rojo sourcemap of the demo's project and checks the demo against the
  kit under both solvers. `rojo` 7.7.1 is pinned in `rokit.toml`.
- `scripts/build-demo.sh` (`tests/DemoPlace.luau`): builds the place and reads it back. Every file
  of `src/` must be a ModuleScript at its place under `ReplicatedStorage.HudBlox` with that file's
  source, nothing else may be there, and the demo must be a LocalScript in `StarterPlayerScripts`.
- `scripts/check-package.sh` now fails when the pesde archive holds anything but `src/`,
  `pesde.toml`, `README.md` and `LICENSE`, and when pesde writes no archive at all (it exits with
  success when it refuses an included file). It packs a copy of every tracked file, so `demo/`,
  `tests/` and `scripts/` are left out by `includes` and not by the copy.
- The README says that `Indicator.follow` switches off the whole gui it is given, so read-outs
  stand in a ScreenGui of their own.

## 0.9.0 - 2026-10-09

### Added

- `Host.set`'s `backPriority`, and `Host.backPriority()` to read it: the priority a panel's B
  ("back") is bound at, for a game whose own binding of B must sit above or below it.
  `Focus.PRIORITY` (2100, as before) when left out; read when the first scope is pushed, so say
  it before the first panel opens.
- `Stack.push` hands back the value a name stood with before, or nil for a new name.
- `TextMemo`: kept text measurements as plain data, with specs and mutants. It is `Pill`'s own and
  is not part of the kit's table.

### Changed

- A focus scope keeps its list of the panel's controls and re-reads it when the tree changes (a
  `DescendantAdded` or a `DescendantRemoving` under the panel), instead of walking every
  descendant at every repick. Where each control stands, whether it is shown and whether it is
  Selectable are still read at the pick. A scope lets go of its two watches and of its list when
  it is popped, and when its name is pushed again while it stands.
- `Pill.measure` keeps the text engine's answers by font, size and candidate strings, in any
  order: a surface rebuilt whole (a respawn, a reopened dialog) asks nothing that was already
  answered. Only a whole answer is kept: a pass in which the engine failed for any candidate, or
  answered zero, is asked again next time. At most 256 answers are held; one more starts the memo
  again. For a kept answer `done` is called before `measure` returns, as it already was whenever
  the text engine did not yield.
- `Button.round` makes its two squash tweens with the button and plays them again, instead of
  making a Tween at every press and every release. The goals (`Measure.SQUASH` and 1), the time
  and the easing are 0.7.0's, and a press still takes over from a release under way: the tween
  given way to is cancelled and the other played, from where the scale stands.
- `TopBar`'s holder-sizing connection is listed with the row's other connections and disconnected
  by `destroy`. It died with the row before, as the row's Instances were destroyed.

### Not done

- The stack this release was written as (pull requests #8 to #11) also made `Pill.pinWidth` skip a
  label with no parent, on the ground that writing to a destroyed label errors. It does not, and
  the skip would have passed over a label pinned before it was parented once its answer was kept.
  It is not in this release: `pinWidth` writes as 0.7.0 did.
- The focus cache and its watches, the tweens and the row's connection are Instance code and are
  not run by the suite. They are type-checked through `tests/consumer/Game.luau` and have not
  been looked at in a game. What is proven is `Stack` and `TextMemo`. That a Tween played again
  after it completed or was cancelled starts from where its property stands is Roblox's
  documented behaviour and was not run here: press one round button several times to see it.
- The demo place of pull request #12 is not in this release: no gate reads `demo/` yet.

## 0.8.0 - 2026-10-09

### Added

- `Flight.send` returns a second value, `cancel`: it calls back the icons still in the air and
  lands nothing, for where the reason for the reward goes away before it arrives (the shop it was
  bought in closed, the player teleported). A `landed` may cancel any flight, its own included,
  and may send another: the flights beside it fly on.
- `FlightBook`: the list of flights in the air and the pools of spent icon frames as plain data,
  with specs and mutants. It is `Flight`'s own and is not part of the kit's table.

### Changed

- However many rewards are in the air at once, one RenderStepped connection steps them all (was:
  one per flight), and the frame each icon is drawn in comes from a per-layer pool (was: a fresh
  `Instance.new("Frame")` each, destroyed on landing). Only that wrapper frame is pooled: what
  `draw` puts into it is made by the game for every icon and destroyed on landing, as before.
- A pooled frame is handed to `draw` without children and with a new frame's look (name,
  visibility, anchor, position, size, rotation, z-index, layout order, clipping, background,
  border). A connection or an attribute `draw` hangs on the frame itself is not undone; a `draw`
  that only adds children, as the README's does, is unaffected.
- As in 0.7.0, a frame is put in the layer after `draw` has filled it; now a flight's frames go in
  together, once every one is drawn, so a `draw` that throws leaves nothing in the layer (0.7.0
  left the icons drawn before the throw there, hidden).
- A layer's pool is dropped when the layer is destroyed.
- A cancelled flight leaves the driver's list on the next frame, not inside `cancel`; the one
  connection is dropped on that frame when it was the last flight.

### Not done

- The driver and the pool build and reuse Instances and are not run by the suite: what is proven
  is `FlightBook`'s bookkeeping (no flight skipped or dropped unspent when a step cancels or
  sends, no frame handed out twice, a dropped key's pool gone). That `Flight` uses it as said, the
  frame's reset look, the draw-before-layer order and the pool's drop on `Destroying` are
  type-checked through `tests/consumer/Game.luau` and have not been looked at in a game.

## 0.7.0 - 2026-10-08

### Added

- `BackpackHandle.rest(tool, seconds)`: a dark shade over the slot of a thing that cannot be used
  again yet, whole as the rest begins and emptying downward as it runs out. It is kept by the
  thing, so it follows it to another slot, and a redraw in its middle shows what is left. When a
  thing rests and for how long is the game's; nothing or less clears it.
- `Backpack.Rest.start`, `of` and `share`: the rest as arithmetic, specified.

### Not done

- The shade itself is built from Instances and is not run by the suite: it is type-checked through
  `tests/consumer/Game.luau` and was looked at in a game.

## 0.6.0 - 2026-10-08

### Added

- `Tabs.mount(parent, entries, options)`: a strip of tabs for a dialog's body, of which one wears
  the menu's blue. It fills from the reader's own side, and tabs that do not fit share the strip
  evenly. `buttons` gives each tab by its key, so a `Badge` can be pinned to one.
- `TabFit.width`: how wide each tab is in a strip, specified.
- `Flight.send(layer, options)`: a reward's icons burst out of where it was given and fly into the
  capsule that counts it, over every dialog. `Flight.layer`, `Flight.centre` and `Flight.pulse`
  beside it. What an icon is, how many fly and what a landing does are the game's.
- `FlightPath.count`, `leaves`, `lasts`, `ring` and `place`: the flight as arithmetic, specified.

### Changed

- The backpack's row of filters is a `Tabs` strip. The filter that is on when the inventory is
  made is the first one given; it was the one with no `kind`, wherever it stood, and none at all
  when every filter had a kind. Filters too many for the inventory's width now share it instead
  of running off its end.
- The README's status line and pin said 0.4.0 through 0.5.0.

### Not done

- `Tabs.mount` and `Flight.send` build Instances and are not run by the suite: they are
  type-checked through `tests/consumer/Game.luau` and were looked at in a game.

## 0.5.0 - 2026-10-07

### Added

- `Badge.pin(button, theme, options)`: a count on a button's upper trailing corner, above its icon,
  like the disc Roblox's chat button wears. `set(count)` shows a digit up to 9, "9+" past it, and
  hides the disc for nothing. The colour is the game's; `leading` puts it on the other corner for a
  mirrored layout.
- `Badge.text` and `Badge.width`: the pure parts, specified.

### Not done

- The disc itself is built from Instances and is not run by the suite: it is type-checked through
  `tests/consumer/Game.luau` and was looked at in a game.

## 0.4.0 - 2026-10-07

The backpack, the last of what the first game kept beside the kit.

### Added

- `Backpack.mount(player, config)`: a hotbar and the inventory above it in Roblox's stock layout,
  with drag and drop, tap then tap, a double tap, the keys and a gamepad. What a Tool is
  (`describe`), its picture (`draw`), the filters, every word (`text`), a pinned first slot
  (`pinned`) and a counter of how it is used (`used`) are the game's.
- `Backpack.Order`, `Backpack.Moves`, `Backpack.Press`: the pure parts, specified rule by rule.
- `HotbarCover`: hides a hotbar while something covers it, keyed by reason, and switches Roblox's
  own backpack off.

### Changed from the game's own copy

- The first slot belonged to one named thing. It belongs to `pinned` now, and with nothing pinned
  it is a slot like the rest.
- A slot's rim took its colour from the thing's rarity. The game hands the colour in, and a slot
  with no rim keeps the colour it had: a rim that is not drawn has none to show.
- What a press has become was worked out from a Vector2. It is plain numbers now (`Press`), so it
  runs in the specs.
- `HotbarCover.onChange` takes a function in place of a BindableEvent, and tells its listeners at
  once.

### Fixed against the game's own copy

- A double tap on a thing on the bar picks it up on the first tap and sends it to the inventory on
  the second. The slot it left kept pulsing, empty, until something else stood there. An emptied
  slot drops its outlines now.

### Not done

- `Backpack.mount`, `Gesture`, `Slot`, `Bar`, `Grid`, `Paint`, `Pad`, `Keys` and `Items` build
  Instances or read input, and are checked by the type gate only in this repository. They are ported
  line for line from a live game, whose own migration compares its interface before and after.

## 0.3.0 - 2026-10-07

The dialog and the gamepad's focus, which the first game still kept beside the kit.

### Added

- `Dialog.new`: a whole dialog in Roblox's own look, sized by `DialogGeometry` (plain arithmetic,
  specified rule by rule). The game's bottom furniture (`bottom`) and what hides it under a dialog
  that covers it (`cover`) are options.
- `Focus`, with `Ring`, `Pick` and `Stack`: a gamepad's selection, one panel at a time. Nothing in
  the engine changes until a game calls `Focus.start` or pushes its first panel.
- `PadInput`, `PadGlyph`, `PadMenu`, `TouchControls`.
- `Host.set({ rtl?, padUsed? })`: which way the game's reader reads and who counts a gamepad's
  presses, said once for the parts of the kit there is one of.

### Changed

- `Native.text` starts a line where the host's reader starts when `align` is left out. It was
  always the left. A game that has not called `Host.set` sees no difference.
- `Native.iconButton` wears the kit's round focus ring when none is handed in. It was the engine's
  own box.

### Changed from the game's own copy

- A panel's header had an inset that stepped it clear of Roblox's buttons. Since panels start below
  the top row no screen gives it a value other than zero: over 364,800 screens it never did. It is
  not ported, and the dialog no longer follows the top-bar inset, which could only move it.
- `PadInput` and `TouchControls` connect nothing until somebody asks, and `PadInput.onChange` takes
  a function in place of a BindableEvent.

## 0.2.0 - 2026-10-07

### Changed

- `Native.BACKDROP_T` is 0.5 (it was 1): a dialog dims the world behind it. The package carried the
  number the first game had before its owner played two weeks with it and asked for the change.
- No file names a game any more.

### Added

- `Native.MODAL_T` (0.06): the transparency of a dialog's own panel, nearly solid, for a panel with
  text to read on it. `Native.SURFACE_T` (0.3) stays for a strip over the world.

## 0.1.0 - 2026-10-05

The HUD kit of a live game as a package: the same capsules, the same measured numbers, with every
seam to the game cut. A kit module reads nothing of the game it is in.

### Added

- `TopBar.mount`: the top line. A right-aligned row of capsules and round buttons, and round buttons
  on the left that start 8 past Roblox's own buttons, read from `GuiService.TopbarInset`. The row
  reserves Roblox's span only while it shares Roblox's line, fits itself again on every change of
  the screen or the inset, and warns when it wraps.
- `Pill`: the capsule, with any number of `[icon][number]` segments. A segment's width can be
  pinned to its widest text (`pin`, `Pill.pinWidth`), so a number that ticks does not shove the row.
- `Button.round`: the round button on the capsule's plate, with a press squash and no hover state.
- `Theme` and `Icons.resolver`: what a game hands in. The icon ids stay in the game, as a table or a
  function; a name with no image draws a disc. The plate, the font and the text colour default to
  Roblox's own.
- `SafeArea`: the HUD's ScreenGui inside the device's safe insets, Roblox's strip, the usable
  height, the top-bar inset, and `bind` to follow them.
- `TouchClearance`, `Clearance`: how high a bottom-corner read-out stands to clear the thumbstick
  and the jump button, measured from the controls.
- `Indicator`: the corner read-out's capsule, and `follow`, which keeps it placed and hides it while
  the game is busy or its own bottom furniture reaches under it.
- `Band`: where a game reports that furniture (a hotbar) and a card asks how far to lift.
- `Native`: Roblox's menu look as colours, sizes, a text line, the two buttons and the small round
  glyph button. The gamepad focus ring is handed in.
- `Rtl.reader`: the right-to-left mirror, switched by a function the game supplies.
- `Layout`, `Clearance`, `Measure`: the arithmetic and the measured numbers, free of Instances, so a
  game can put its own worst-case row in a spec (`Layout.top`, `Layout.pillWidth`, `Layout.fits`).

### Changed from the game's own copy

- `Pill.build` and `Row.addPill` take a list of parts and return a `Capsule` table, in place of
  positional `lead, emoji, tappable` arguments and three return values.
- The theme is data with defaults (`plate`, `font`, `text`), in place of `corner` and `label`
  closures the game had to write.
- `Band` tells its listeners through `Band.onChange`, which returns a stop, in place of a
  `BindableEvent`; it copies a reported rectangle, so a reporter that moves its own table and
  reports it again is heard.
- `TouchClearance.follow` and `Indicator.follow` return a stop. `Indicator.follow` asks the game
  whether it is busy through an option, in place of reading a `ModalsOpen` attribute and an
  `inventory` rectangle.
- `Rtl` is switched by `Rtl.reader(isRtl)`, in place of a field read from the game's text module
  when the module loads.

### Not done

- The modules that build Instances are checked by the type gate only. Nothing in this repository
  runs them: there is no spec in a Roblox client yet, and nobody has looked at this package on a
  phone with a notch, a tablet or a narrow window.
- The top-bar inset of a phone held upright has not been measured. The specs use the 208 measured
  on a phone on its side; with that inset, an upright phone 390 wide leaves a row beside one left
  button 106 wide, which holds two round buttons and no capsule. `Layout.fits` says so; the kit
  does not rearrange the row.
- With no left buttons the right row may begin exactly where Roblox's buttons end, without the gap
  a left button keeps; below the chrome line it may reach the screen's left edge. Both are as in
  that game and only decide where wrapping begins.
- `Layout.pillWidth` is derived from the properties `Pill` sets, not measured on a client.
- (Ported in 0.3.0, all but the backpack.) Not ported: the dialog (`NativeModal`, `ModalGeometry`), hiding the touch controls under a dialog
  (`TouchControls`), the gamepad focus family (`Focus`, `PadInput`, `PadMenu`, `PadGlyph`) and the
  backpack. They are a dialog kit and an input kit, not the HUD.
- No Wally package, no `.rbxm` and no roblox-ts typings.
