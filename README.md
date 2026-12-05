# ThreeLightsLib

Shared code for ThreeLights' WoW: Forever addons, so the same UI and tooling isn't copied by hand between them.

- `Lib/`: the UI library. Skins, fonts and accent color, buttons, text boxes, menus, lists, suggestions and completion,
  dialogs, forms, the options window with key binding rows, drag and drop, and thin scrollbars.
- `tools/check.py`, `tools/package.py`, `deploy.sh`: the offline checker, the release packager and the deploy script.
- `tools/gen_items.py`, `tools/wago.py`: the generator for the addon's item list (for `UI:ItemSuggest`), from the
  Forever client's own tables on wago.tools.
- `sync.sh`: copies all of the above into an addon. `sync.sh --tools-only` copies just the checker, the packager, the
  downloader and the deploy script, for an addon that doesn't use the UI library.

## How it's shared

Each addon carries its own copy of the library in `Libs/ThreeLightsLib`, loaded from its `.toc`. The library hangs everything off the
addon's private table (`ns.UI`, `ns.Options`), so two addons using it share nothing while the game runs. An addon
gets a newer library only when `sync.sh` is run on it, and a change made for one addon can't break another that has
already been released.

This is deliberate. A LibStub library would be simpler to update, but the newest loaded copy would then serve every
addon on a player's machine.

**Change the library here, never in an addon's `Libs/ThreeLightsLib`:** the next sync replaces that folder.

## Using it in an addon

1. Run `./sync.sh /path/to/addon`. It copies the library and tools in and lists any `.toc` lines that are missing.
2. Add those lines to the `.toc`, after a file of the addon's own that sets `ns.LibHost` (below) and before the
   addon's UI files. The order is in `Lib/load-order.txt`.
3. Add `tools/project.json`:

   ```json
   {
       "namespace": "IL",
       "shared": ["Core/", "UI/Common/"],
       "not_loaded": []
   }
   ```

   `namespace` is the name the addon's files give its private table (`local _, IL = ...`). `shared` lists where
   helpers are expected to be shared from (for `check.py --map`). `not_loaded` lists Lua files deliberately left out
   of the `.toc`.
4. Run `python3 tools/check.py`. The library's files are checked along with the addon's own. The library's strings must be
   in the addon's locale file like any other.

### The host table

The addon sets this before the library loads:

```lua
local _, ns = ...
ns.LibHost = {
    name = "MyAddon",                -- the addon's folder name: prefixes frame names, finds the library's media
    L = ns.L,                        -- the locale table; the library looks its strings up in it
    optionsTitle = "My Addon Options",
    options = function() return ns.db.ui end,   -- the saved table for appearance options
    applyWindow = function() ... end,           -- apply UI.Opt("scale") to the main window
    resetWindow = function() ... end,           -- put the main window back to its default size and place
    skin = { key = "mine", name = "Mine", accent = { r, g, b }, window = {...}, panel = {...}, button = {...} },
}
```

`skin` is optional: the addon's own skin, listed first and used by default. Without it the default is Modern Dark.
`defaultSkin` is optional too: the key of the skin a new install starts with (`"dark"`, `"blackout"`, `"forever"`,
`"classic"`, `"minimal"` or the addon's own), when that shouldn't be the addon's own skin.

Other optional fields:

| Field | What it does |
|---|---|
| `textWraps` | `true`: texts wrap unless told not to (the game's default). Otherwise every `UI:Text` stays on one line. |
| `print` | `function(msg)`: prints the library's messages (a key taken from another action) in the addon's style. |
| `optionsWidth` | The options window's width (774). |
| `resetAll` | `function()`: puts every option back. The button under the page list becomes "Reset All Options". |
| `lockLabel`, `applyLock`, `scaleTip` | The lock check's label, a function run when it changes, and the scale slider's tooltip. |

### What the library provides

| File | Provides |
|---|---|
| `Skin.lua` | `UI:Skin`, `UI:Reskin`, `UI:SetLook`, `UI:Layer`, `UI:Text`, `UI:Font`, `UI.Opt`/`UI.SetOpt`, `UI:GetAccent`, `UI:AccentCode`, `UI.colors`, `UI.Color`, `UI:ApplySkin`, `UI:OnSkinChanged`, `UI:OnFontsChanged`, `UI:WindowEdge`, `UI:TitleGlow`, `UI:SkinBar`, `UI:CheckBox`, `UI:SkinInput`, `UI:AddRefit`, `UI:UsesGameArt`, `UI:ThemeLocked`, `UI.TrimIcon`, `UI.WHITE`, and `UI.AddPainter` for a skin that draws frames itself |
| `SkinEllesmere.lua` | The EllesmereUI skin; `UI.eui`, its skinning facade |
| `SkinForever.lua` | The Forever skin, in the game's own art: `UI:SetPortrait`, `UI:WindowChrome`, `UI:TabBox`, `UI:GroupBar`, `UI:ArtMetrics`, `UI.AtlasSize` |
| `Scrollbar.lua` | `UI:AttachScrollbar`, `UI:RowScrollbar`, `UI.BAR_GUTTER` |
| `Controls.lua` | `UI:Heading`, `UI:Tooltip`, `UI.TooltipAtCursor`, `UI:Button`, `UI.TextCutOff`, `UI:TitleBar`, `UI:Tabs`, `UI:Check`, `UI:Edit`, `UI:AddPlaceholder`, `UI:AddClearButton`, `UI:AddSearchIcon`, `UI:Stepper`, `UI:MoneyInput`, `UI:Multiline` |
| `Menu.lua` | `UI:OpenMenu`, `UI:CloseMenu`, `UI:Dropdown`, `UI.MENU_MIN_W` |
| `List.lua` | `UI:List` |
| `Suggest.lua` | `UI:Suggest` |
| `Completion.lua` | `UI:AttachCompletion` |
| `ItemSuggest.lua` | `UI:ItemSuggest`, searching the addon's item list (below) |
| `Drag.lua` | `UI:DragSource`, `UI:DropTarget`, `UI:Dragging` |
| `ItemSlot.lua` | `UI:ItemSlot`, an item icon that takes an item dropped on it from the bags |
| `Dialog.lua` | `UI:Confirm`, `UI:Prompt` |
| `Form.lua` | `UI:FormWindow`, `UI:Form` |
| `KeyBinding.lua` | `UI.BindKey`, `UI.UnbindKey`, `UI.KeyWithModifiers`, `UI.MODIFIER_KEYS`, `UI.MOUSE_KEYS` |
| `Version.lua` | `ns.Version`: the notice that a newer version of the addon is out, heard from other players (`version` in the host table) |
| `Options.lua` | `ns.Options`: `O:AddPage`, `O:AddAppearancePages`, `O:Open`, `O:Toggle`, and the page controls (`O.Section`, `O.Slider`, `O.Check`, `O.DropList`, `O.KeyBind`, ...) |
| `Launcher.lua` | `UI:Launcher`, quick buttons: a movable bar per button group, counts, key bindings and bind mode; `O.AddLauncherPages` for its options |

Each file's header comment describes its functions.

### The item list

`UI:ItemSuggest` offers items by name from `ns.ItemNames`, a file the addon generates and ships itself
(`Data/Items.lua`, listed in its `.toc` before the library). Each addon keeps only the items it needs, so two addons don't
both load every item in the game. The filter goes in `tools/project.json`, for example:

```json
"items": { "include": [{ "equippable": true, "minQuality": 2 }, { "minQuality": 3 }] }
```

Run `python3 tools/gen_items.py` when Forever patches. The filter's keys are described at the top of that file.

## Changing the library

1. Edit the files in `Lib/`.
2. Sync into an addon and run that addon's check and tests: the library has no test suite of its own.
3. Raise `Lib/VERSION` and note what changed in `CHANGELOG.md`.
4. Sync into the other addons when each is ready for it.

Keep the library free of anything one addon needs and another doesn't: no addon names, no guild or profession logic.
Confirm every WoW API against the Forever client before using it, as in the addons.

## Addons using it

- Iron Ledger: the library, tools and the item list.
- ProfessionsForever: the library, tools and the item list. Its picker is `UI:ItemSuggest`'s completion
  form. It keeps its own side panels, list headers and combat closing in `UI/Common`.
