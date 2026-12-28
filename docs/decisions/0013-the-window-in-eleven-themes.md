# 0013. The window in eleven themes, what changes fades, and no bar under a chosen button

Taken 2026-12-22, version 1.4. Stands. Changes 0012 on colour alone.

## Context

Kalibre, the family's DAW, shows its devices in its own eleven themes and
fades what changes in them. The musician asked for the same here, so the
window has it in REAPER too, and for the line under a chosen button to go.

## Decision

- **View → Theme** has the eleven themes: Midnight Yellow (as it always was),
  Violet Lime, Crimson Night, Obsidian, Porcelain (the light one), Cobalt
  Flare, Emerald Glow, Ember Gold, Frostbite, Copper Tide and Plum Gold.
- The colours stay written as they were, in the house scheme.
  `reascripts/mc_look.lua` (the same file in every Lua device of the family
  but for its names) turns each one as it's drawn: a grey moves along the
  theme's own ramp by its lightness, a colour keeps its hue and is made to
  stand out on the theme's ground, and the yellow becomes the theme's accent.
- A button's colours ease from one to the other over 0.14 seconds when it's
  chosen, let go or pointed at. ReaImGui can't copy its own window, so the
  rest changes at once, as before. **Fades** in the same menu turns them off.
- The choice is kept in REAPER's own settings, with the window's others.
- `KT_HOST`, a global, is set by a host that does the themes and the fades
  itself, as Kalibre does: then neither is done here and the menu leaves them
  out.
- The bar drawn under a chosen button's name is gone, as the musician asked:
  its colour says it's chosen. This changes what 0012 says about colour alone.
  Apple's advice is a second cue; this is the musician's choice.

## Consequences

- A colour set without going through the theme shows the house colour in every
  theme: new drawing must turn its colours too.
- `tests/test_look.lua` holds the colours to the ones Kalibre gives, theme by
  theme. They were checked in the family's own hosts and in Kalibre, not yet
  in REAPER itself.
- REAPER can't tell a script about the Mac's Reduce Motion, so the choice is
  in the window.

## Since: twenty-one themes (2026-12-28)

Ten more, as Kalibre has them, after the eleven, which keep their places and
are further apart in colour now: Pebble Lemon, Graphite Tangerine, Gunmetal
Blue, Slate Mint, Ink Azure, Chalk Apricot, Concrete Green, Steel Turquoise,
Linen Meadow and Silver Lagoon. Six are light now, two of those on a middle
grey, so what is chosen is a little darker there: light words go on it.

## Since: twenty themes (2026-12-28)

Porcelain is gone. Silver Lagoon, the last, took its place in the list, so
every other theme kept its own; a Silver Lagoon chosen when it was the last is
still Silver Lagoon.
