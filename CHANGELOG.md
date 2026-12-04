# Changelog

## Unreleased

- Item list filter: `ids`, `idFile` and `note` keys.
- `defaultSkin` in the host table: the key of the skin a new install starts with.
- Blackout skin: square text boxes (`squareInputs` in a skin).
- EllesmereUI skin: buttons and check boxes are painted by EllesmereUI, and windows round with its Window Skins Corner Radius.
- New Forever skin, drawn with the game's own art: the metal window frame with an optional corner portrait (`UI:SetPortrait`), inset boxes, red buttons, bar frames and scroll bars. `f.libBoxed`, `f.libBare`, `f.libTab`, `UI:WindowChrome` and `UI:UsesGameArt()` let an addon steer it.
- Options window: a group's page lists its pages one line each, and a page taller than the window scrolls (the window is at most 640 high).
- Options window: pages leave a 14 wide column on the right for the scroll bar; `optionsWidth` defaults to 774 (was 760) so pages keep their width.
- `O.AboutPage(page, about)`: the About page (icon, name, version, notes, links, credits) from the addon's .toc and a table.
- `O:RegisterAddOnsPanel(about)`: the addon's entry in the game's Options, AddOns list, with a button that opens its options window.
- `WhatsNew.lua`: the What's New window (`UI:SetupWhatsNew`, `UI:ShowWhatsNew`), taken from ProfessionsForever.
- `UI:AddClearButton`: the game's round X, shown only while the box has text or focus.
- `UI:SkinBar(bar)`: a status bar takes EllesmereUI's bar texture while its skin is on.
- `UI:EUIWidget(w, "check")` for check boxes made outside the library.
- List columns: `link` may return a list of item links, shown side by side in the tooltip; `UI.ItemIconText(link)`.

## 1.0.0

- Initial release.
