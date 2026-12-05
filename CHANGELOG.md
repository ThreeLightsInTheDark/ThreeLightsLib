# Changelog

## Unreleased

- Scroll bars in an inset box under the Forever skin stand 6 clear of the box's border at the side, and clear of it by its own width (`UI:InsetEdge()`, read from the game's art) at the arrows' ends; `UI:BarGutter()` is how far content beside the bar stops short of the box's edge under the skin in use, and lists follow it when the skin changes.
- `UI:OpenMenu`: a menu shows up to 20 choices at once (was 14), and a longer one has a scroll bar; before, the choices past the fourteenth were only reachable with the mouse wheel and nothing said so.
- `UI:List`: a column's `linkLabels(row)` names each item of a several-item cell, in a small box standing on top of its tooltip.
- `UI:List`: a cell with several items shows the second and third in tooltips of the library's own, and keeps the game's comparison tooltips hidden meanwhile (they landed on top of the first item's tooltip until Shift was pressed).
- `Version.lua`: the version notice (`ns.Version`). Each addon announces its own version to the guild and to groups on a shared prefix, and a player on an older one is told once, and again at each login until they update. Switched on by `version` in the host table. One new `.toc` line per addon.
- `UI:ItemSuggest`: each suggestion in the list under the box starts with its item's icon (not in the completion form).
- `Launcher.lua`: `UI:Launcher(def)`, quick buttons: one movable bar of icon buttons per group, with counts, a key binding per button, bind mode, and `O.AddLauncherPages(launcher, opts)` for its options pages. Modeled on ProfessionsForever's quick buttons. One new `.toc` line per addon.
- `ItemSlot.lua`: `UI:ItemSlot`, a square item icon with its tooltip that takes an item dropped on it from the bags. One new `.toc` line per addon.
- Item list filter: `ids`, `idFile` and `note` keys.
- `defaultSkin` in the host table: the key of the skin a new install starts with.
- Blackout skin: square text boxes (`squareInputs` in a skin).
- EllesmereUI skin: buttons and check boxes are painted by EllesmereUI, and windows round with its Window Skins Corner Radius.
- The skins are split: `Skin.lua` (core), `SkinEllesmere.lua`, `SkinForever.lua`. Two new `.toc` lines per addon.
- New Forever skin, drawn with the game's own art: the metal window frame with an optional corner portrait (`UI:SetPortrait`), inset boxes, red buttons, tabs, bar frames and scroll bars. `UI:SetLook`, `UI:WindowChrome`, `UI:TabBox`, `UI:GroupBar`, `UI:UsesGameArt()` and `UI:ArtMetrics()` let an addon steer it.
- `UI:SetLook(f, look)`: "tab", "list", "prev", "next", "box" or "bare".
- `UI:Tabs`: a row of tabs. `UI:TitleBar`: a window's close button and title, handed to the skin. `UI:TitleGlow`: a title strip's accent glow and rule.
- `UI:CheckBox(parent)`, and `UI:SkinInput(box, kind)` with `UI:AddRefit(box, fn)` for edit boxes from the game's template. They replace `UI:EUIWidget` and `libEUILayout`; `UI.EUI` is gone (`UI:ThemeLocked()`, `UI.eui`).
- `UI:AddSearchIcon`: the game's magnifying glass in a search box under the Forever skin.
- Options window: a group's page lists its pages one line each, and a page taller than the window scrolls (the window is at most 640 high).
- Options window: pages leave a 14 wide column on the right for the scroll bar; `optionsWidth` defaults to 774 (was 760) so pages keep their width.
- `O:AddAppearancePages(theme)`: an addon's own options on the Theme page (`build`, `reset`, `desc`).
- `O.AboutPage(page, about)`: the About page (icon, name, version, notes, links, credits) from the addon's .toc and a table.
- `O:RegisterAddOnsPanel(about)`: the addon's entry in the game's Options, AddOns list, with a button that opens its options window.
- `WhatsNew.lua`: the What's New window (`UI:SetupWhatsNew`, `UI:ShowWhatsNew`), taken from ProfessionsForever.
- `UI:AddClearButton`: the game's round X, shown only while the box has text or focus.
- `UI:SkinBar(bar)`: a status bar takes EllesmereUI's bar texture while its skin is on.
- List columns: `link` may return a list of item links, shown side by side in the tooltip; `UI.ItemIconText(link)`.

## 1.0.0

- Initial release.
