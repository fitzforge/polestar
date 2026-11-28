---
name: Polestar
description: "A guiding-star instrument for World of Warcraft: Forever: night grounds under a starlit band, one gold accent, Inter on a hairline grid."
colors:
  # Primary: the one accent (Polestar gold) and the ink on it
  accent: "#e6ba66"
  onAccent: "#0a0d14"
  # Secondary: status
  success: "#6bd999"
  warning: "#fabf4d"
  danger: "#f57373"
  # Tertiary: subject colours, the same in every scheme
  npc: "#94c9ff"
  quest: "#ffd673"
  item: "#c7adff"
  place: "#f5ad85"
  object: "#dbc9a8"
  level: "#f5f7fc"
  skill: "#99e075"
  spell: "#78dbed"
  faction: "#f799c9"
  area: "#edbf99"
  achievement: "#ffa352"
  dungeon: "#a385ff"
  rare: "#ff8052"
  mapUnexplored: "#99a8e6"
  # Another brand's colour, on its own mark only
  discord: "#5865f2"
  # Neutral: grounds (Dusk, the default scheme), darkest to lightest
  sidebar: "#121624"
  footer: "#141927"
  bg: "#181d2d"
  panel: "#1c2234"
  panelAlt: "#232a3f"
  sky: "#283254"
  # Neutral: the text ladder
  text: "#f7f8fd"
  textDim: "#c3cadd"
  textMuted: "#9ba2b9"
  # Neutral: ink, stars, shade
  ink: "#ffffff"
  star: "#ffffff"
  shade: "#000005"
  scrim: "#05080f"
  shadow: "rgba(0, 0, 5, 0.6)"
  # Neutral: washes, ink at a role's alpha (Dusk)
  border: "rgba(255, 255, 255, 0.1)"
  divider: "rgba(255, 255, 255, 0.1)"
  hover: "rgba(255, 255, 255, 0.07)"
  selected: "rgba(255, 255, 255, 0.12)"
  track: "rgba(255, 255, 255, 0.12)"
  progress: "rgba(255, 255, 255, 0.08)"
  toggle: "rgba(255, 255, 255, 0.14)"
  chip: "rgba(255, 255, 255, 0.07)"
  watermark: "rgba(255, 255, 255, 0.028)"
typography:
  hero:
    fontFamily: "Inter, sans-serif"
    fontSize: "26px"
    fontWeight: 600
  display:
    fontFamily: "Inter, sans-serif"
    fontSize: "18px"
    fontWeight: 600
  title:
    fontFamily: "Inter, sans-serif"
    fontSize: "15px"
    fontWeight: 600
  name:
    fontFamily: "Inter, sans-serif"
    fontSize: "15px"
    fontWeight: 600
  goal:
    fontFamily: "Inter, sans-serif"
    fontSize: "14px"
    fontWeight: 500
  heading:
    fontFamily: "Inter, sans-serif"
    fontSize: "13px"
    fontWeight: 600
  body:
    fontFamily: "Inter, sans-serif"
    fontSize: "13px"
    fontWeight: 500
  label:
    fontFamily: "Inter, sans-serif"
    fontSize: "12px"
    fontWeight: 500
  note:
    fontFamily: "Inter, sans-serif"
    fontSize: "12px"
    fontWeight: 400
  number:
    fontFamily: "Inter, sans-serif"
    fontSize: "12px"
    fontWeight: 600
  small:
    fontFamily: "Inter, sans-serif"
    fontSize: "11px"
    fontWeight: 500
  caption:
    fontFamily: "Inter, sans-serif"
    fontSize: "11px"
    fontWeight: 600
rounded:
  square: "0px"
  capsule: "9999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "12px"
  guide: "14px"
  gutter: "16px"
  side: "24px"
  pad: "32px"
components:
  window:
    backgroundColor: "{colors.bg}"
    textColor: "{colors.text}"
    rounded: "{rounded.square}"
  header-band:
    backgroundColor: "{colors.sky}"
    textColor: "{colors.text}"
    typography: "{typography.hero}"
    padding: "32px 32px 0"
    height: "112px"
  sidebar:
    backgroundColor: "{colors.sidebar}"
    padding: "0 24px"
    width: "240px"
  rail-button:
    backgroundColor: "{colors.sidebar}"
    textColor: "{colors.textDim}"
    typography: "{typography.caption}"
    width: "64px"
    height: "56px"
  rail-button-active:
    backgroundColor: "{colors.selected}"
    textColor: "{colors.text}"
  nav-row:
    textColor: "{colors.textDim}"
    typography: "{typography.body}"
    padding: "0 24px"
    height: "40px"
  nav-row-active:
    backgroundColor: "{colors.selected}"
    textColor: "{colors.text}"
  tab:
    textColor: "{colors.textDim}"
    typography: "{typography.label}"
    padding: "0 12px"
    height: "40px"
  tab-active:
    textColor: "{colors.text}"
  segment:
    textColor: "{colors.textMuted}"
    typography: "{typography.small}"
    padding: "0 10px"
    height: "24px"
  segment-active:
    backgroundColor: "{colors.panelAlt}"
    textColor: "{colors.text}"
  footer-bar:
    backgroundColor: "{colors.footer}"
    padding: "0 32px"
    height: "56px"
  section-header:
    textColor: "{colors.text}"
    typography: "{typography.heading}"
    height: "44px"
  setting-row:
    textColor: "{colors.text}"
    typography: "{typography.body}"
    padding: "0 12px"
    height: "40px"
  button:
    backgroundColor: "{colors.panelAlt}"
    textColor: "{colors.text}"
    typography: "{typography.label}"
    rounded: "{rounded.square}"
    padding: "0 16px"
    height: "28px"
  button-primary:
    backgroundColor: "{colors.accent}"
    textColor: "{colors.onAccent}"
    typography: "{typography.label}"
    rounded: "{rounded.square}"
    padding: "0 16px"
    height: "28px"
  button-ghost:
    textColor: "{colors.text}"
    typography: "{typography.label}"
    padding: "0 16px"
    height: "28px"
  icon-button:
    textColor: "{colors.textDim}"
    size: "22px"
  action-tile:
    backgroundColor: "{colors.panelAlt}"
    textColor: "{colors.text}"
    typography: "{typography.body}"
    padding: "0 12px 0 48px"
    height: "60px"
  chip:
    backgroundColor: "{colors.chip}"
    textColor: "{colors.textDim}"
    typography: "{typography.caption}"
    rounded: "{rounded.capsule}"
    padding: "0 9px"
    height: "20px"
  chip-accent:
    backgroundColor: "rgba(230, 186, 102, 0.16)"
    textColor: "{colors.accent}"
  chip-success:
    backgroundColor: "rgba(107, 217, 153, 0.14)"
    textColor: "{colors.success}"
  chip-warning:
    backgroundColor: "rgba(250, 191, 77, 0.14)"
    textColor: "{colors.warning}"
  chip-dungeon:
    backgroundColor: "rgba(163, 133, 255, 0.14)"
    textColor: "{colors.dungeon}"
  input-search:
    backgroundColor: "rgba(0, 0, 5, 0.35)"
    textColor: "{colors.text}"
    typography: "{typography.label}"
    rounded: "{rounded.square}"
    padding: "0 26px 0 30px"
    height: "30px"
  dropdown:
    backgroundColor: "{colors.panelAlt}"
    textColor: "{colors.text}"
    typography: "{typography.label}"
    padding: "0 26px 0 10px"
    width: "150px"
    height: "28px"
  toggle:
    backgroundColor: "a well darker than {colors.panel}"
    borderColor: "{colors.toggle}"
    rounded: "{rounded.capsule}"
    width: "36px"
    height: "18px"
  toggle-on:
    backgroundColor: "{colors.accent}"
  slider:
    backgroundColor: "{colors.track}"
    width: "112px"
    height: "2px"
  menu:
    backgroundColor: "{colors.panel}"
    padding: "5px 0"
    width: "176px"
  menu-row:
    textColor: "{colors.text}"
    typography: "{typography.label}"
    padding: "0 12px"
    height: "26px"
  list-row:
    textColor: "{colors.text}"
    typography: "{typography.body}"
    padding: "0 20px"
    height: "28px"
  list-row-selected:
    backgroundColor: "{colors.selected}"
  card:
    backgroundColor: "{colors.panelAlt}"
    textColor: "{colors.text}"
    rounded: "{rounded.square}"
    padding: "0 20px"
    height: "78px"
  progress-line:
    backgroundColor: "{colors.progress}"
    height: "2px"
  guide-window:
    backgroundColor: "{colors.bg}"
    textColor: "{colors.text}"
    padding: "0 14px"
    width: "340px"
  guide-tab:
    textColor: "{colors.textMuted}"
    typography: "{typography.small}"
    height: "28px"
  guide-tab-active:
    backgroundColor: "{colors.hover}"
    textColor: "{colors.text}"
  goal-line:
    textColor: "{colors.text}"
    typography: "{typography.goal}"
  goal-line-done:
    textColor: "{colors.textMuted}"
  person-name:
    textColor: "{colors.npc}"
    typography: "{typography.name}"
  rare-alert:
    backgroundColor: "{colors.bg}"
    textColor: "{colors.text}"
    width: "368px"
    height: "112px"
  report-window:
    backgroundColor: "{colors.bg}"
    textColor: "{colors.text}"
    width: "440px"
  planner-bar:
    backgroundColor: "{colors.bg}"
    textColor: "{colors.text}"
    padding: "0 16px 0 14px"
    height: "56px"
  steps-pane:
    backgroundColor: "{colors.sidebar}"
    textColor: "{colors.text}"
    width: "340px"
  step-row:
    textColor: "{colors.text}"
    typography: "{typography.body}"
    padding: "6px 14px 0 16px"
  step-row-selected:
    backgroundColor: "{colors.selected}"
  map-pin:
    backgroundColor: "{colors.scrim}"
    rounded: "{rounded.capsule}"
    size: "24px"
  map-pin-current:
    backgroundColor: "{colors.scrim}"
    rounded: "{rounded.capsule}"
    size: "31px"
  map-label:
    backgroundColor: "{colors.panel}"
    textColor: "{colors.text}"
    typography: "{typography.label}"
    rounded: "{rounded.square}"
    padding: "2px 7px 3px"
  map-banner:
    backgroundColor: "{colors.panel}"
    textColor: "{colors.text}"
    typography: "{typography.body}"
    padding: "0 6px 0 12px"
    height: "36px"
  transport-bar:
    backgroundColor: "{colors.footer}"
    padding: "0 16px"
    height: "56px"
  scrubber:
    backgroundColor: "{colors.track}"
    height: "2px"
  scrubber-fill:
    backgroundColor: "{colors.accent}"
    height: "2px"
  pad-chip:
    backgroundColor: "{colors.chip}"
    textColor: "{colors.text}"
    typography: "{typography.caption}"
    rounded: "{rounded.capsule}"
    padding: "0 7px"
    height: "20px"
  pad-focus:
    backgroundColor: "{colors.hover}"
    borderColor: "{colors.accent}"
    borderWidth: "2px"
  pad-hints:
    backgroundColor: "{colors.panel}"
    textColor: "{colors.textDim}"
    typography: "{typography.small}"
    padding: "4px 12px"
---

# Design System: Polestar

## Overview

**Creative North Star: "The Guiding-Star Instrument"**

Polestar is one crafted object in several sizes: the hub (Guides, Lookup, Dungeons, Rares and Options in one shell), the compact guide window that stays on screen for hours, and the small alerts, pins and arrow that sit on the game world. Every window opens under a starlit night-sky band, and every shell carries the Polestar star at its head; below the band the controls are quiet and precisely gridded: 1px hairlines, a white text ladder tinted toward its ground, and one gold accent that marks what you can act on and where you are. It is read at arm's length over a moving 3D world, often beside full UI suites such as EllesmereUI or ElvUI, so it earns trust by looking deliberate, never by being loud.

The world is night by choice and by necessity. The default scheme, Dusk, lifts the original navy-black to a clearly lighter navy (window ground #181d2d); the player may pick Night, Graphite or, only while it is installed, EllesmereUI's own panel colour, and may set their own accent, ground colour, ground opacity and brightness on top. Whatever they pick, the text ladder holds 7:1 and 4.5:1, and a ground too light to carry it is darkened until it reads. There is no light scheme: transparent mode and the waypoint arrow put text straight onto the game world, and the starfield band has no daylight form.

Density is measured rather than compact: 36px setting halves in quiet section cards, 28px list rows, a gutter for state glyphs, one focus at a time in the guide window. It refuses the stock addon look: settings in bordered grey group frames with a caption on the border, descriptions stacked under every label, and eyebrow labels over headings.

**Key Characteristics:**
- Night grounds layered by tone (sidebar darkest, raised panels and controls a step lighter, the sky band lightest), never one flat fill.
- One accent (Polestar gold by default; the player's own or EllesmereUI's by choice) for action, position and the one fact that decides a choice.
- A white text ladder tinted toward the ground, held to 7:1 and 4.5:1 on every ground of every scheme.
- Names wear their subject's colour (NPC blue, quest gold, item lilac), the same in every scheme.
- Inter in three weights on a fixed size ladder, nothing under 11px; Cinzel lives only in the engraved wordmark image.
- 1px physical-pixel hairlines, square corners, capsules only for chips and toggles.
- An authored glyph family (24-unit grid, 2.25 stroke) drawn in code and tinted at runtime; no Unicode stand-ins.
- Short ease-out motion, 120–200ms, that honours reduced motion.

## Intent

This section says what the tokens and components below are for. A surface is finished when it has been reviewed against this whole document.

**Who it is for.** Forever players levelling characters, many of them alts, who want a quick, smooth path without alt-tabbing to a website. They play in long sessions with the game world behind every surface, often beside full UI suites such as EllesmereUI or ElvUI, or the game's own frames. They set Polestar up once in Options, pick or switch guides in the guide menu, then read the guide window at a glance for hours.

**What success looks like.** The guide window and the arrow sit on screen for hours without tiring the eye: legible over any terrain, out of the way in combat, readable at a glance mid-pull. The player knows where they are (guide, step, progress) without reading, trusts the windows because every control looks deliberate, and acts with one click: switch tab, pick a guide, change a setting. Menus feel like a crafted options window, with a clear sidebar, a titled header, tabbed pages and every control on one grid and explained, never like a utility panel. Several guides run side by side in tabs, such as a class quest guide next to the leveling route.

**The guide window: one thing at a time.** The window shows one focus: the person to talk to now, with that person's open goals under it, or a field step's objectives. Each goal is one line with its counter right after the text ("Kill Zhevra Chargers 3/8"). A goal that turns done pops its check, holds a beat, then folds away into a "✓ 3 done" line whose count glows once. Every other person of the step is one dim line ("Then: Gazrog · 1 hand-in, 2 quests"; past three of them, "+ 5 more people"), opened by a click. The window never grows past half the screen by default; longer steps scroll. Tips collapse to one line and open on demand; Up next is off by default. The progress bar at the foot stays faintly visible in transparent mode.

**The guide menu: selecting is not loading.** Choosing a row shows that guide's details: its zone art with the title on the painting, chips, progress, a facts block of real guide data (a Class guide's reward first: an icon tile per item, spell or minion, the item's name in its quality colour, the game's tooltip on hover, a choice under "Choose one", then one line on why it is worth doing; then steps, quests, the zones in order, the guide after it), then the pitch, pros and cons. Loading is explicit, through "Load guide" ("Continue" when it is open) or "Open in new tab", pinned at the bottom. The list is one line per guide, its title with the level range, grouped under folder headers; the load hint is the row's tooltip, not a hint bar. A category with no guide of the character's side is left out, and one with none for this character fades. On the route choice, each card leads with the zone art, the name and one stat row (levels, travel time, quests) at the same height on every card, then the pitch and at most three pros and two cons, one line each.

**Your side's guides only.** The guide menu has no faction filter: Browse, search, Home's suggestions, Recent and Favourites list the character's own side's guides (and those for both), never the other faction's; nor do Lookup's guides or the class heads-ups offer one. A twin written with its faction in the title ("Defensive Stance and a Weapon (Alliance)") drops it on its row and in the details, and keeps it only in a list that holds the other side's twin too. A guide of the other faction opened anyway (an import, a tab saved before) keeps its steps on screen under a banner that cannot be dismissed, the flag glyph and one line, "This guide is for Horde characters. Polestar won't guide you through it."; the arrow points nowhere in it, and its class quest cards leave out "Part of your route: just follow the guide."

**Too early is said, never guessed around.** A Class guide the character cannot start yet (its first quest needs a higher level, or a quest done first) recedes in the guide menu: its title in textDim and "From level 20" (or "Not available yet") at the row's right in Small textMuted, where an open guide says its tab. Opened anyway, the guide window shows an empty state in place of the step: the level glyph in the accent, "Available from level 20" in Display, then who starts it and "Come back at level 20: the guide picks up by itself then." in Note textDim, with "Choose a guide". The arrow points nowhere, and the guide starts by itself when the level (or the quest) is reached; Next still looks at the steps ahead.

**Dungeons: a quest journal, not a loot browser.** The Dungeons section covers quests, bosses and entrances, with each boss's known drops behind a chevron and no gear browsing. Dungeons are grouped by level, with For your level as the default (a dungeon whose quests are all the other faction's is not yours). A dungeon's page has tabs for its quests, bosses and map. Every quest block shows everything at once: its state, level, requirements, objective, where it starts and ends, its chain, and its rewards as item tiles whose hover is the game's tooltip. One action wears the accent, the one to take now: "Hand in the quests" once a quest here is finished, else "Pick up the quests" while there are quests to take, else "Guide me to the entrance"; the band holds three actions at most. Speed is part of the design: cards paint their art only in view, quest blocks are planned from data and drawn only in view, and every row is pooled.

**Constraints.** A WoW addon draws with Lua frames, textures and FontStrings only, and its textures are power-of-two sizes. Polestar is free and open source under the GPL-3.0, and its code stays readable, as Blizzard's add-on policy asks. No third-party assets, code or text ship beyond what [THIRD_PARTY.md](../THIRD_PARTY.md) credits (the data sources, and Discord's mark beside the link to the Polestar Discord), and EllesmereUI is read only through its public skinning API (accent, panel colour, font). English comes first, and the layout must survive longer localised strings later.

## Colours

A night palette: navy grounds lifted in small OKLab steps, a cool-white text ladder, one warm gold accent, and a fixed family of bright subject colours that names things by kind.

Every colour is a Theme token, resolved per colour as: the player's own value > the class colour (`ui.classAccent`, accent only, lifted toward the text colour until it reads at 4.5:1 on the panel) > "Match EllesmereUI" (installed and on) > the scheme; choosing one accent source turns the others off. The frontmatter holds Dusk, the default scheme, with Polestar gold; Night and Graphite are in `addon/Polestar/Theme/House.lua` (`SCHEMES`, the house look's file), the wash alphas per scheme and the legibility floors in `addon/Polestar/Theme/Theme.lua` (`WASH` with `SCHEME_WASH`, and `Theme.LEGIBLE`). Token names are the Theme names, so `{colors.panelAlt}` is `Theme.Color("panelAlt")`. Contrast figures below are measured in Dusk.

### Primary
- **Polestar Gold** (#e6ba66, `accent`): the colour of action and position: primary button fills, toggles when on, slider fills, the 2px selection bar, the active tab's underline and glyph, the current goal's glyph, focused field borders (at 80%), the checks in checkboxes and menus, progress fills, the waypoint arrow until it nears its target, the focus ring on map pins; and the chip that decides a choice (a guide's level range, "Your level", "Recommended"), and on the game's reward panel the frame and coin on the reward to take. The emblem wears it too, so the mark follows the player's accent.
- **Night Ink on Gold** (#0a0d14, `onAccent`): labels and glyphs on accent fills (10.7:1 on gold). When a player's accent is too dark to carry it, the light text colour takes over automatically, whichever contrasts more.

### Secondary
- **Done Jade** (#6bd999, `success`): completion and gain: done-goal checks, complete counters, finished-guide checks, the "Done", "Ready to turn in" and "Your current route" chips, the arrow as it closes on its target, the up arrow on a quest reward that is an upgrade and the tooltip's upgrade line.
- **Amber Warning** (#fabf4d, `warning`): what this character cannot do yet or what needs attention: requirements in Lookup, an unavailable Codex, a paused recorder, an untaken flight path, an instance lockout, and the release stage's chip ("BETA") beside the version.
- **Coral Danger** (#f57373, `danger`): destructive actions ("Reset all settings", "Click again to confirm") and kill objectives on the map.

### Tertiary
The subject colours. A thing's name wears its kind's colour, the same in every scheme, held at 4.5:1 on every ground except the sky band (only titles sit on the band).
- **NPC Sky** (#94c9ff, `npc`): people to talk to and creatures to kill, the person in focus, "Then:" names.
- **Quest Gold** (#ffd673, `quest`): quest names, the "!" and "?" markers, level ranges on the world map.
- **Item Lilac** (#c7adff, `item`): items, mounts, recipes; collect and vendor markers.
- **Place Peach** (#f5ad85, `place`): places and zones; interact and event markers.
- **Object Parchment** (#dbc9a8, `object`): objects and treasures.
- **Level White** (#f5f7fc, `level`), **Skill Leaf** (#99e075, `skill`), **Spell Cyan** (#78dbed, `spell`), **Faction Rose** (#f799c9, `faction`), **Area Sand** (#edbf99, `area`), **Achievement Orange** (#ffa352, `achievement`): their kinds in goal lines and tooltips.
- **Portal Violet** (#a385ff, `dungeon`): dungeon and raid entrances, and group content: a goal's group line in the guide window ("Elite: group advised", "Dungeon: Dire Maul", "Group of 3 advised") and the guide menu's "Group" chip.
- **Rare Ember** (#ff8052, `rare`): rare NPCs.
- **Unexplored Periwinkle** (#99a8e6, `mapUnexplored`): a tint multiplied onto the game's own unexplored map art; it never carries text, so it sits outside the legibility guard.

A colour from outside the palette (item quality, quest difficulty) is moved toward the text colour until it reads at 4.5:1 on the lightest ground a name sits on (`Theme.Legible`); the raw client colour survives only as a border, such as a reward tile's quality frame.

A line Polestar adds to the game's tooltip (a hint under a Polestar button, the gear advice on an item) sits on the tooltip's own dark ground in every look, never on the look's: it takes `Theme.TipColor`, the palette colour where it reads at 4.5:1 there, else (a light look's ink) moved toward the look's paper until it does.

### Brand
- **Discord Blurple** (#5865F2, `discord`): Discord's own mark, wherever Polestar links the Polestar Discord (the report window, the invite's copy window, the welcome's start page, the foot of the sidebar), as Discord's brand guidelines give it. A logo, never text, so it sits outside the legibility guard; nothing else wears it.

### Neutral
- **Deep Dusk** (#121624, `sidebar`): the sidebar and the section rail, the darkest ground.
- **Footer Dusk** (#141927, `footer`): the footer bar.
- **Dusk Navy** (#181d2d, `bg`): every window's ground, painted at the player's ground opacity (94% by default).
- **Raised Dusk** (#1c2234, `panel`): raised panels and the popup menu, at 98%.
- **Control Slate** (#232a3f, `panelAlt`): buttons, dropdowns, cards, action tiles, the selected filter segment.
- **Band Sky** (#283254, `sky`): the top of the header band; the band's mask fades it into whatever ground lies beneath.
- **Starlight** (#f7f8fd, `text`): titles, labels, goal lines, values; 15.8:1 on the window ground and never under 11.8:1, even on the sky.
- **Dim Starlight** (#c3cadd, `textDim`): subtitles, secondary lines, idle glyphs, inactive navigation; never under 7.6:1.
- **Far Starlight** (#9ba2b9, `textMuted`): counts, the version, placeholders, done goals, the least important line; never under 4.9:1.
- **White Ink** (#ffffff, `ink`): every hairline and wash is ink at a role's alpha (the `border`, `divider`, `hover`, `selected`, `track`, `progress`, `toggle`, `chip` and `watermark` tokens). Dusk and Graphite carry a little more ink than Night: hairlines 10% against 8%, selection 12% against 9%, hover 7% against 6%.
- **Star White** (#ffffff, `star`): the band's stars.
- **Shade** (#000005, `shade`): wells (the search field and checkbox at 35%, insets at 25%), text shadows, art fades.
- **Scrim** (#05080f, `scrim`): dark grounds under text and pins on zone art and the map.
- **Window Shadow** (`shadow`, shade at 60%): the one drop shadow.

### Schemes
Dusk is the default; Night is the original deep navy-black (window ground #0a0d16); Graphite is neutral slate with the faintest cool cast (#212325); EllesmereUI, offered only while it is installed, derives every ground from its panel colour by Dusk's own OKLab lightness steps (sidebar −0.03, footer −0.02, window 0, panel +0.02, controls +0.055, sky +0.09 with 1.6× chroma) and takes the rest of its ladder from Graphite. A custom ground colour is derived the same way; Brightness moves every ground's lightness by up to ±0.2; the legibility guard runs last. Status and subject colours never change between schemes.

### Named Rules
**The One Accent Rule.** Apart from the emblem, which always wears it, the accent marks only what you can act on, where you are, and the one chip that decides a choice: primary buttons, toggles that are on, selection bars, the active tab, the current goal, focus, progress. Counters stay in text (success once complete), names wear their subject colour, idle glyphs sit in textDim.

**The Floor Rule.** Primary text reads at 7:1, and secondary text, muted text and subject colours at 4.5:1, on every ground of every scheme (subject colours excepting the sky band, where only titles sit). A ground that would break it is darkened until it holds; an outside colour is lifted until it reads.

**The Tokens-Only Rule.** No colour literals: every region paints through a token (`W.Color`, `W.Painter`, `Theme.Skin`, `Theme.Band`), so a scheme, accent or brightness change repaints live without a reload. Plain white appears only to leave a texture at its own colours (the game's icons, the pin frame).

## Typography

**Default Font:** the game's own font (`STANDARD_TEXT_FONT`), so Polestar reads like the rest of the game's UI
**Optional Font:** Inter SemiBold (600), Medium (500) and Regular (400), or EllesmereUI's while following it
**Identity Lettering:** the engraved POLESTAR wordmark, cut from Cinzel and shipped only as rendered images, each drawn 1:1 for where it shows (caps 15px in the sidebar, 22px on About and the game's Settings canvas) and grown by a fraction of a pixel so its hairlines and serifs hold at sidebar size

**Character:** One neutral face in three weights, sized for arm's-length reading over a busy world; weight steps and a short size ladder carry the hierarchy, and colour names things rather than ranking them. The face is the player's choice under Appearance: the game's font (the default), Inter, or EllesmereUI's while following it; zhCN, zhTW and koKR clients always get the game's font. The weights below are Inter's; in the game's font, which has one weight, the size ladder carries the hierarchy. Sizes are UI units at scale 1 and grow with the UI scale, the menu scale and the guide window's own scale.

### Hierarchy
- **Hero** (600, 26px): shell page titles, the route choice's title, the welcome's page titles, and a dungeon page's title on its painting.
- **Display** (600, 18px): a selection's name on its painting (guide, lookup and rare details), route card names, empty-state titles.
- **Title** (600, 15px): dungeon card names, quest and boss titles in the journal, the rare alert's name, the copy and report windows' titles.
- **Name** (600, 15px): the person or place in focus in the guide window.
- **Goal** (500, 14px): the guide window's goal lines.
- **Heading** (600, 13px): section headers, each followed by a hairline.
- **Body** (500, 13px): list and navigation rows, setting labels, card and action-tile titles.
- **Label** (500, 12px): controls: buttons, tabs, dropdown values, menu rows, the search field, the "Then:" line.
- **Note** (400, 12px): subtitles, descriptions, tips, pitches; wrapped notes add 3–4px between lines.
- **Number** (600, 12px): counters, percentages, slider values, counts, the step number.
- **Small** (500, 11px): secondary lines, guide-window tabs, filter segments, the version.
- **Caption** (600, 11px): chips and section-rail labels.

### Named Rules
**The Arm's-Length Rule.** Nothing below 11px anywhere, chips included; goal lines are 14px and white while open.

**The Engraved-Once Rule.** Cinzel exists only as the wordmark images beside the emblem. UI text is never set in it, and the wordmark is never typeset live. Its tagline, "A community project", is UI text: Small (sidebar) or Note (About) in textDim, on the wordmark's ink edge.

## Layout

Every hub and options window lays out on one grid. The settings window is 1300×946 screen pixels at the default Menu scale (whatever the UI scale, more on screens taller than 1440) and the player sizes it by its corner grip, 860×560 at least, never past the screen; it is a window of its own beside the hub, with no rail (its sidebar and main column take the whole width) and dragged by its header; the hub is 1184×680 (a 64px section rail, the 240px sidebar, then a 506px list pane and a 372px details pane). Top down: the header band (0–112), the tab band (112–152), and one hairline across every column at 152 where navigation and content begin. Left edges: 24 in the sidebar, 32 in the main column; state glyphs (done checks, quest states, kill order) sit in the gutter left of the 32 edge, so every title in a column starts on the same line.

- **Sidebar:** the lockup centred on the page title's line (centre y 47): the emblem (36px, heading the rail column, or left of the wordmark with its ink on the 24 edge where a shell has no rail), the wordmark (caps 15px, its ink on the 24 edge) and "A community project" ("Settings" in the settings window) 6px under it in Small textDim. The search under the lockup, its foot on the band's 112 line (the settings window has it in its header instead, and a hairline on the 112 line); the navigation 12px under the search (or the line); the version at the foot, level with the rail's Options label, and the release stage's chip 8px after it; at the end of that line the Polestar Discord's mark (20px in a 28px button, in its own colour, its ink on the right-hand 24 edge), the invite on a click.
- **Header:** the page title at 32/32, a muted subtitle 8px under it, at most two lines in a 32px box, the last words giving way to an ellipsis past the second; the close button 12px in from the top-right corner, a window with a scale setting showing it left of the close button (Small label, a 64px track, the value; applied on release), the settings window its search left of that (30% of the main column, 180–320px), the title and subtitle clear of them. The title keeps its place with or without a subtitle. In the house style a gold rim of light runs along the window's top edge (clear at the corners, the accent at 22% and 78%, bright at the centre) over a faint blue haze in the band.
- **Tab band:** tabs from x 20, each 24px wider than its label, 4px apart, standing on the band's hairline; filter segments at the right, inset to mirror the first tab. One tab is no choice: the row goes and the body moves up, unless the band holds a filter or a status line.
- **Preview band:** a Look page's tab pins its live preview between the tab band and the body, across the whole main column, the slot's hairline under it; the rows scroll under it, never it. The band shows the element the tab sets and nothing else (no world, map, mobs or other surfaces), at its real size (1:1 on the game's UI scale), centred on the element on the window's plain ground, only as tall as it: 20 over and under, a centred 220×28 dropdown 14 above the element where the tab sets several elements, states side by side 40 apart only where a setting on the tab changes the state, each with a 12px Label in textMuted 10 under its foot, and at most one hint line (12px Label, textMuted, centred, 10 under). No "Preview" label, Live mark or backdrop chip. A small Play button (its label plus 32, 22 tall) hangs 16 right of an alert's foot. Wider than the band less 24 a side, or taller than its room, the element is drawn smaller, every part alike, never larger than 1:1, and the hint line says so ("Shown at 86% to fit"); else the hint line is the one-time "Click a part of the preview to find its settings." until the first click. At most 55% of the body's height. Map pins keeps a map: a sharp 1:1 crop of the zone's world map (a hairline and a soft inner shade) and the game's minimap, side by side, labelled. Theme shows its three surfaces side by side, labelled: the guide window's head and three goal rows (faded into the panel under them), the heads-up card and the rare alert. Route lines draws its route on the same kind of map, its rides' colours named in the 12px line under the map. The Guide window band is the one that crops: a window taller than its room is cut there, faded into the ground over 28px and scrolled to the part the hovered row edits. A registered page's own preview keeps no chrome either: its caption is the one 12px line under it, with the fit note when it was drawn smaller.
- **Body:** a scrolling column (60px per wheel notch). Each section is one card across the body (the panel ground and its inner hairline), 24px between cards: a 36px header (its title in Heading, text, at 16; at the right, 16 in and right to left, the section's on/off switch, a **Reset** ghost link with the reset glyph while one of its settings is off its default), a hairline under it, then its rows. Rows are 36px and run in two halves split by a 1px hairline (one half a row below a 760px body; picture cards, a long dropdown or a button row across both), a hairline between rows. Sections follow the element they set, in its anatomy order: the element, its parts, its text. The footer bar is 56px: Reset page, Reload UI and Move frames as ghost buttons with their glyphs on the left (the first glyph on the 32 edge), Close, the profile in use and "Special thanks to" on the right, 8px between buttons; a shell without footer actions drops the bar. The corner grip (a 12px resize glyph in a 16px button, 2px in) sizes the window.
- **Guide menu:** list rows 28px under 32px folder headers, Home cards 78px tall in two columns 10px apart, the details pane inset 24 with the zone painting ending on the 152 line.
- **Dungeon journal:** two-column cards (a 72px painting over a 40px stats line, 16px apart); quest blocks between hairlines with an 88px label column; reward tiles 200×32, 8px apart.
- **Route choice:** cards 288 wide with a 16px inset and 12px between, under a 112px header and over a 56px footer, each opening on a 168px painting; fact rows, rules, bullets and the "Then:" lines align across cards.
- **Guide window:** 340 wide by default (260–560 by its grip), 14px inset; a 28px tab strip, a 34px navigator, goal rows from 24px with 15px glyphs at x 14 and text at 39, a 26px progress footer.
- **Route planner:** a browser page, not a game window, so it keeps its own lines rather than the 112 and 152: a 56px top bar, a 56px transport bar, and between them three panes: the 340px steps pane on the sidebar ground, the map edge to edge, and a 340px pane on the window ground (the character sheet, or the step editor while editing), each split from the map by a hairline and headed by a 44px row (Heading, its count in Number textMuted). Text sits 16px in from the left. It is laid out for desktop browsers from 1280px wide: the panes keep their width and the map takes the rest; there is no phone layout.
- **Scale, not breakpoints:** windows are fixed sizes that scale with the UI scale and the Menu scale setting; labels wrap to a second line, then truncate against their control, so longer localised strings never push the grid.

### Named Rules
**The Shared Line Rule.** Every pane of a shell meets the same lines: the 112 band edge, the 152 hairline, the 24 and 32 left edges. A new section lays out on them, never beside them.

**The Row Rule.** A setting is one half of a 36px row: its label (Body, textDim; text while off its default) 16px in, wrapping to a second line before it is cut with an ellipsis (the row grows past 36px to hold two lines, and the half beside it with it), in a column 196px wide (narrower in a narrow half); its control 10px after that column, at one width per kind, so the label sits beside its control and the controls line up down the page: a slider's 120px track, 8px, then its value in a field's well and hairline (a click types a value); a dropdown 168×26; a colour's 20px chip (a light hairline round it, so a dark colour still reads), its hex in a 72px field and, with an opacity, the percentage in a 52px field (under the cursor the colours picked last, 12px squares 3px apart, stand left of the chip); a switch 30×16. Right of the control zone (as wide as the widest control, the slider's) stand fixed columns, left to right 8px apart: a 20px swatch, a small switch, the 20px cog, the 20px move glyph (a setting that places a frame: Move frames opens with that frame picked); an empty one keeps its place, so they line up down the page, and a column no row of the page uses takes no room. A half too narrow for a 120px label column keeps its control right-aligned 16px from its edge and those columns left of the zone, right to left. No description on the page: the help is the tooltip, 0.25s after the cursor arrives (the label as its title, the help, why it is off when it is, "Right-click to reset." while off its default, and on a search result where it lives); an (i) after the label marks the one or two features on a page that need reading. Right-click restores the default. A setting off its default carries a 6px gold dot before its label; a setting new to the player a 6px accent ring there instead while it is at its default, a different shape and not only a different colour. The sidebar shows one of them per page, the ring while the page holds settings new to the player, never a count. Related settings share a half: inline extras (at most one swatch, the colour of what the label names, and one switch), in their columns, each with its own tooltip and right-click; the secondary ones sit behind a 20px cog after those, which opens a 300px popup by it (the row's label, single-column rows of 30px; Escape or a click outside closes it) and carries a 6px accent dot while one of them is off its default. A setting that depends on another sits in the next half, stopped while that one is off: its marks (track, box, chip) at 40%, its label and value in textMuted at full strength so they stay legible (4.5:1), and the tooltip says "Turn on … first."; a section's own on/off, in its header, stops all its rows the same way. A section that only applies in another mode is hidden until that mode is on (`shown`), never a grey card; a section has at least two rows. A preview's parts may take a click to their setting's row (a 1px accent outline under the cursor); the first preview that has them says so once, in a 24px foot row of its own under the preview. A card's title is the heading face 1px larger and in the brightest text colour (the faces have no bold). Search results stand in cards titled page · tab · section, a 28px chevron gutter inside the card, the best first (one a section's on/off stops after an equal one that works, with that switch in its card's header). Picture cards run under the label's band (no band when the section has the cards' name), 156 wide, 12px apart: an 88px picture over the name (Label) on the control ground with a hairline; the chosen one in an accent hairline with an 18px accent disc and its check in the corner.

## Elevation & Depth

Depth is tonal first. Grounds step up in OKLab lightness (sidebar, footer, window, raised panel, control, sky), so the sidebar recedes and a button stands forward without a shadow. Only windows cast one: a soft nine-sliced shade that spreads 16px and drops 4px, scaled with the ground's opacity. The popup menu lifts by one ground step and a hairline; cards and tiles sit on the control ground with a hairline. Text shadows serve legibility over the game world, never depth.

### Shadow Vocabulary
- **Window shadow** (`box-shadow: 0 4px 24px rgba(0, 0, 5, 0.6)`, the CSS reading of the Media/UI/shadow nine-slice: 16px spread, 4px drop, shade at 60% × the ground opacity + 10%): every top-level window and the rare alert; it goes with the ground in transparent mode.
- **Text shadow** (`text-shadow: 1px 1px 0 rgba(0, 0, 5, 0.6)`): every string, the game's own 1px font shadow, in shade, except dark ink on an accent fill (a primary button's label), which takes none: under dark glyphs on a light ground it smears.
- **Text on art** (`text-shadow: 0 1px 0 rgba(0, 0, 5, 0.85)`): names on zone paintings and in the rare alert's band.
- **Text on the world** (an outline plus `text-shadow: 1px 1px 0 rgb(0, 0, 5)`, 80% for the arrow): the transparent guide window, coordinates, flight timers, the waypoint arrow.

Glows are light, not depth: a soft additive halo around the guiding marks, in their own colour.

### Named Rules
**The Windows-Only Shadow Rule.** A shadow means "this is a window over the game". Panels, menus, cards and chips never cast one; they lift by tone and hairline. The player may turn the window shadow off (`ui.shadow`, Appearance > Windows); nothing else ever gains one.

**The Player's Frame Rule.** The house look is the default; the player may override it, live, under Appearance > Windows, each setting reset by a right-click: the window border on or off (`ui.border`), its colour (the scheme's hairline, the accent at 80% via `ui.borderAccent`, or their own `ui.borderColor`; the `windowBorder` token) and thickness (`ui.borderSize`, 1–4 physical pixels, growing outward so no child covers it), the starlit band (`ui.band`) and the shadow (`ui.shadow`). These paint every window the same (options, hub, guide window, rare alert, route choice, welcome, copy window, report window, the confirm dialog, the flight timer, the instance tracker, the party panel); no setting here carries text, so none needs the legibility guard.

**The Starlight Rule.** Only the guiding marks glow: the emblem on About (12% of the accent), the emblem of the Free mode section's hero and of its About page's drawings (30%, 16% outside the house look) and the stars of their sky, and the empty state's glyph (16% of its colour), the waypoint arrow (45%) and its arrival halo, and the waypoint's map pin (50%), which also marks each route's start on the route choice. Panels, buttons and cards never glow.

**The Starlit Band Rule.** Every window opens under the night-sky band (transparent mode aside, which draws no ground, and unless the player turned the band off: then the header sits on the plain ground): the scheme's sky tinting a mask that fades out by 108px, scattered stars thinning downward, one faint constellation toward the right, clear of the title. It is drawn at 1024×128, 1:1, and cropped, never stretched. The band that stands in for missing zone art always stays.

## Shapes

Square-cornered rectangles everywhere, edged by 1px hairlines snapped to the physical pixel at any UI scale. The only curves are capsules for chips (20px tall; two half circles and a middle cut from one disc, so the join never shows) and toggle tracks (36×18, each part one texture at its own shape), and circles for toggle knobs (14px) and slider thumbs (12px) and map-pin discs. Markers are bars, not boxes: a 2px accent bar for selection and position, a 2px underline for the active tab, 2–3px progress lines. Zone paintings are rectangular crops with a 40px shade along the top and a fade over the bottom 62% into the ground.

The identity shape is the Polestar emblem: a four-point guiding star whose long north and south rays break through a fine ring, short east and west rays inside it. It appears in the accent at 36px at the head of the rail (or beside the wordmark), at 64px on About (48px on the game's Settings canvas), 60px in the welcome's lockup, 40px on the welcome's later pages, and 36px in the guide window's empty state and on the route choice (each in its glow where noted), as a hollow double-ring engraving at 2.8% ink behind empty states only, and as the four-point mark at the centre of map pins. The emblem, wordmark and tagline always travel together as one lockup: the wordmark and tagline stacked, centred on the emblem.

Icons come from one authored family drawn in code: filled silhouettes and round-capped strokes on a 24-unit grid, stroke 2.25, rendered white at 32px and tinted at runtime. Every goal verb has its glyph (accept "!", turn in "?", kill, collect, go to, talk, …), the controls share the same hand (check, close, chevrons, search, menu, sliders, the bug that reports a problem), and an unknown verb falls back to the note glyph, never a missing texture. Every texture is drawn in code (tools/media) at a power-of-two size: glyphs at 32px, the band at 1024×128, the shadow at 64px. No third-party art ships but one mark: zone paintings are read from the player's own client, the wordmark ships as an image, not the font, and Discord's logo, only ever beside the link to the Polestar Discord, is Discord's symbol as Discord publishes it, scaled whole and filled in its own colour.

### Named Rules
**The Square-and-Capsule Rule.** Rectangles are square. Only chips and toggle tracks are capsules, and only knobs, thumbs and pin discs are circles; nothing else is rounded.

## Components

### Buttons
- **Shape:** square, 28px tall (32 on route cards), at least 72px wide: the label plus 16px each side, an optional 13px glyph 6px before the label.
- **Default:** the control ground with a hairline border, the label in text.
- **Primary:** an accent fill with an accent border, label and glyph in onAccent; one per view ("Load guide", "Continue", "Guide me", "Set waypoint", the recommended route).
- **Ghost:** no fill or border, only the hover wash ("Decide later").
- **Hover / Press:** the hover wash laid over the fill; on press the label nudges down 1px, like a key going in.
- **Disabled:** a button fades to 50%, a setting row to 45%, an icon button's glyph to 35%.
- **Confirm:** a consequential action (Reset page, Reset guide progress, Reset all settings) asks in the shared dialog: a scrim over the screen, a 400px box on the window ground under the gold rim, the question as Title with its glyph, what it does in Note textDim, and Cancel beside the danger action on the footer band. Escape and Cancel close it; Enter takes the action of a dialog that destroys nothing. A third choice may stand at the footer's left (Move frames' Save and exit). A reset of what more than this character uses (Reset all settings on a profile the whole account or a class uses) says so in its text and asks for a word first: a field under the text, "Type RESET to go ahead." in textMuted, and the action (and Enter) wait until it holds the word, in any case.
- **Icon buttons:** a 16–28px hit area with the glyph at 60% of it unless set (the shell's close: 14px in 28px), textDim at rest, text under the cursor, the accent while "on"; the glyph nudges 1px on press too.
- **Action tiles:** 60px tall on the control ground, an 18px glyph at 16 in the accent (danger for "Reset all settings"), a Body title and one Small line in textMuted; for consequential actions only.

### Links
- **Style:** an address shown as text, never in a field: Label (or Note) in the accent, no box, a 20px hit area hugging the text (`W.Link`).
- **Hover:** the label turns from the accent to the text colour, over a 1px accent underline 2px below it; the tooltip says "Click to copy".
- **Click:** the game cannot open links, so a link opens the copy window (`PolestarCopy`) with the address selected, ready to copy.

### Chips
- **Style:** a 20px capsule, Caption text, 9px each side.
- **Kinds:** neutral (the chip wash, textDim text); accent (the accent at 16%, accent text) for the one fact that decides a choice: a guide's level range, "Your level", "Recommended"; success (success at 14%) for "Done", "Ready to turn in" and "Your current route"; warning (warning at 14%) for the release stage ("BETA") after the version, set in one place (`ns.stage`) and gone once there is none, and for "Experimental" on a route card (one of Polestar's experimental guides, on a scrim plate over the painting).
- **Use:** only where true: never a zero count, never a filler tag.

### Cards / Containers
- **Corner Style:** square.
- **Background:** the control ground with a hairline and the hover wash; zone-art cards carry the painting on top, inset 1px, the name in Display or Title on its fade.
- **Shadow Strategy:** none; see Elevation & Depth.
- **Selection:** a 1px accent hairline: along the top edge of a selected Home card; all round the recommended route, 90% along the top and 45% on the other edges.
- **Internal Padding:** 16px on route cards; text on the 32 edge in panes.
- **Never nested:** a card is one whole option (an open guide, a route, a dungeon), never a wrapper for sections.

### Inputs / Fields
- **Search:** 30px tall, a shade well (35%) with a hairline border, a 13px search glyph and the placeholder in textMuted, text inset 30px left and 26px right, a clear button once there is text. **Focus:** the border lights in the accent at 80%.
- **Search dropdown:** the settings search's list as the player types, right under the box (right edges aligned, 4px below, at least 300px wide), on the panel skin with 6px over and under the rows. A setting's row is 40px: its label in Label textDim, the words it matches in text, and its page and tab under it in Small textMuted, both 12px in; a place's row ("Go to page: Arrow", "Tab: …", "Section: …") is the same, its sidebar group or page under it. See all and the "Did you mean" suggestions are 28px rows in the accent, See all under a hairline; "No settings match" and "Did you mean:" are captions in Small textMuted. The hover wash under the pointer; the row Up and Down lit wears the selected wash and a 2px accent bar at its left edge, or a game look's own lit row. It comes as a menu does: a 120ms fade with a 4px drop, then rows change in place as the player types.
- **Copy box:** the search field's well and border without the glyph: 30px tall (multi-line: 16px a line plus 16), Label text inset 10px. Read-only: it selects its text when focused or clicked, and typing puts the text back. Text longer than the box's lines (the report window's report, the Share tab's profile string, one word of base64 broken anywhere) scrolls inside the well with the scrollbar beside it, never drawn past it; in a page that scrolls, the page keeps the wheel. Reports and positions meant for copying sit in one, inside the copy window; an address in a page is a link (see Links).
- **Text area:** the copy box's well and border, editable (the report's "What went wrong?": three lines, 250 letters at most), its placeholder in textMuted until something is typed; focus lights the border as in the search field. Escape leaves it; Tab moves on to the report.
- **Toggle:** a 36×18 capsule 12px from the row's edge, its 14px knob 2px in from every side. Off: a well darker than the panel (a step down on a light look's paper) inside a 1px edge of the toggle wash, so it reads on every ground, under a knob in textDim (a muted light tone on a dark look, ink on a light one). On: the accent under a light knob (the lighter of text and panel, a third of the way to white) on a soft shadow, the shadow giving the knob its edge on a light accent. Each knob reads at 3:1 against what is around it in every look and scheme (tests: ui-switch.rs). **Hover:** the track lightens a touch (toward the ink, when off). **Press:** the knob widens by 4px toward where it will go. **Gamepad focus:** besides the row's ring, a 2px accent ring at 80% stands 2px outside the track. **Disabled:** the row fades and the switch's colours lose their hue: grey, never a darkened accent. **Motion:** the knob slides and every colour crossfades with it, 150ms ease-out; reduced motion lands it at once. The game's looks draw their kit's check box instead. The art comes at 16, 32 and 64px and each part takes the smallest at or above its size on screen, so it stays smooth from UI scale 0.64 to 1.5 (the client makes no mipmaps for addon textures).
- **Switch:** the toggle's track and knob on their own (`W.Switch`), 24px tall, for state that is not a setting: a community addon shown or hidden on the Community guides page, a section's on/off in its header, a small switch beside a size. A click flips it; its tooltip says what it does.
- **Slider:** a 112px, 2px track in the track wash with an accent fill and a 12px round thumb in text; the value right of it (Number, textDim, 44px wide); the wheel steps it; right-click restores the default.
- **Dropdown:** a 150×28 button on the control ground, the value in Label text, a 12px chevron in textDim; its choices open in the shared menu with an accent check on the current one.
- **Colour swatch:** a 34×18 chip with a 2px inset fill and a swatch-wash border; while no own value is set, where the colour comes from ("Dusk", "EllesmereUI") sits left of it in Small textMuted; right-click restores.
- **Checkbox:** a 14px shade well (35%) with a box-wash border and a 12px accent check.
- **Disabled:** the whole row fades to 45%.

### Navigation
- **Section rail:** 64px on the sidebar ground; 56px buttons of an 18px glyph over a Caption label in textDim, the first level with the sidebar's first row, Options at the foot. Active: the selection wash, a 2px accent bar at the window's edge, the glyph in the accent, the label in text.
- **Sidebar rows:** 40px; a 16px glyph at 24, the Body label 12px after it, the count (Number, textMuted) right at 24. Active: the selection wash, a 2px accent bar at the left, the glyph in the accent, the label in text. A row with nothing in it recedes (its label in textMuted, its glyph in textOff, no count) but stays reachable. A row that needs the player's attention carries a 6px warning dot at the right edge in place of the count (Options > Community guides while a community addon has problems). A heading row (the guide menu's "Community guides") is a muted label at the text edge with no glyph: it names the rows after it and is not a choice.
- **Sidebar tree:** the settings window's pages fall into groups (Guiding, Look, Setup, About): a 32px group header, its label in textMuted on the text edge and a 12px chevron at the right (down while open, right while folded), a choice that folds or opens it (kept per account); the pages under it, their glyph 12px further in. A page with settings new to the player carries a 6px accent ring at the right until it is opened; one with a setting off its default a 6px accent dot there instead. Every page has a glyph of its own, none repeated in the sidebar. No count. Either one has a tooltip on its row ("New settings on this page", "Settings on this page changed from their default"), and a new setting's own tooltip adds "New in <version>".
- **List folders:** the guide menu's list falls into 32px folder headers: a Label in textMuted on the text edge, the count (Number, textMuted) at the right, a hairline under it. On Browse (no search) a header folds its guides away: the whole header is the hit area, under the hover wash with its label and a 12px chevron at the right edge (down while open, right while folded) lifting to textDim; the count stays, left of the chevron, so a folded folder still says what it holds. A with a gamepad does the same. Same-titled guides of one level range say whose they are after the title ("Dun Morogh (Dwarf)").
- **Shell tabs:** 40px, Label text in textDim; active in text over a 2px accent underline; the hover wash under the cursor.
- **Filter segments:** 24px buttons at the right of the tab row, 10px each side of a Small label in textMuted, 2px apart; the selected one on the control ground in text.
- **Guide-window tabs:** 28px, a 12px category glyph (the guide picker's, from `UI.CATEGORY_ICON`; a dungeon's guides, its pick-up and hand-in ones included, wear the dungeon mark whatever their category, and a Lookup guide keeps Leveling's chevrons, the magnifier being the picker's own Lookup entry; the picker's open-tab cards and the open-tabs menu wear the tab's glyph), a Small label and the guide's level range after it in parentheses, as the guide menu's rows ("The Barrens (19–24)"; none for a guide without levels). Active: the hover wash, a 2px accent underline, the accent glyph, a text label with its range in textDim, and the room to read its title (up to 150px); the rest textMuted, range included. A narrow tab truncates its title, never its range (the range tells same-named guides apart); a tab too narrow for its range shows its glyph alone. A tab's close appears only under the cursor, the label making room for it; six tabs at most.
- **Popup menu:** one shared menu on the raised ground with a hairline: 26px rows (a 14px glyph at 10, Label text at 32), 9px separators, a 12px accent check on the current choice. It grows out of its trigger with a 120ms fade and a 4px drop, and closes on any outside click or Escape. A choice that can be heard first carries a speaker at its right (the check left of it). A list of more than twelve rows holds twelve in a scroll area under a 26px filter field (the search glyph, "Filter" in textMuted) that takes the keys only once clicked, so movement keys never land in it as the list opens: typing narrows the rows, an empty result says so in textMuted, Enter picks the first row left, Escape empties the field and then closes the list; it opens with its current choice in view.
- **Scrollbar:** a 2px thumb in the thumb wash on a 6px strip, 4px wide under the cursor, at least 24px tall.

### The Starlit Header Band
112px across the main column: the band, the page title in Hero at 32/32, the subtitle in Note textDim (two lines at most), the close in the corner. On a dungeon page the zone painting fills the band and the title sits on it with a back chevron in the gutter; the rare alert carries a 64px band with its glyph ring, name and facts.

### The Guide Window
A compact instrument read at a glance. From the top: the tab strip; a slim navigator (prev, the step number, next, Skip, the bug, menu): prev and next only look at another step, Skip (the 11px skip glyph and a Small label in textDim, a ghost button left of the bug) moves on for good, and the bug (an icon button left of the menu, there while a guide is open) opens the report window on the step on screen; an optional banner (a step just skipped with its Undo, a skipped step on screen with "Unskip it", a step looked at with "Back to step N", …); then one focus: the person to talk to now (or the object, or a field step's place) with its verb glyph in textDim and its name in Name type (npc, object, or text for a place), the zone under it in Small textDim, and under it that person's open goals in written order, with "✓ 3 done" above them for the ones finished (a click lists them, dimmed). An accept the game does not confirm stays open with the reason first on its line in textDim ("Gordo's Task isn't in your quest log", "Not offered by Deathguard Bartholomew? Report it with /polestar"). Every other person of the step is a 24px line in Label textDim with its verb glyph, wrapping to a second line rather than cutting a name off (an ellipsis only past two lines; Along the way and Up next rows too): "Then: Gazrog · 1 hand-in, 2 quests" (the name in its colour, the counts in textMuted), "Then out here: 7 kills and items", "✓ Gazrog" once done; past three such lines the rest share "+ 5 more people · 6 quests, 1 task"; the persons already done share one "✓ Gazrog, Kelris" line, so nothing the player did or the guide passed over leaves the window when the focus moves on. A line opens what it stands for right under it with a chevron, then reads only "Then: Gazrog" or "Then out here" so no goal is said twice, and folds it again on a second click or when the focus moves; "Show the whole step" lists every goal instead, the other persons' named on their rows. One 14px line each with a 15px verb glyph, the counter right after the text ("Kill Kobold Vermin 7/10") in text, success once complete; every goal but a note carries its 18px tick box at the row's right edge (tick it done, tick again to undo; a goal the game counts itself shows its check at 45%); an optional goal's line ends in "optional" in warning, so an extra is unmistakable and never reads as the route, with a Small "Skip" link in textDim beside its tick ("Undo" once skipped, the line then ending in "skipped" in textMuted under the skip glyph). One thing to do is one line: a quest started by an item is its accept, with how to get the item under it ("Runed Scroll: kill Aean Swiftriver (rare elite)"), and a field step's "Go to" its own place is the header, not a row. The current goal alone takes the accent glyph, and it is where the arrow leads (the header only once nothing else is open); the goal or person the arrow points at carries a 2px accent mark at the row's edge. A goal turning done checks in success with a short back-out pop, holds 0.75 s, then folds: its text and glyph fade while its row closes over 0.3 s (ease-out) and the rows below glide up, and the done count steps up with its text glowing from the accent back to textDim; goals done together fold 80 ms apart, as one movement; with reduced motion only the fade and the count. The goals scroll under a height cap (half the screen by default, Options > Guide window > Window), with a 2px bar that shows only while there is more and fades out when idle, the current goal kept in sight; the header, tip and foot stay put. A "Then: …" line names the next step's person once this one has no one else, and a 3px progress bar with its percent closes the window. Tips collapse to one line. A click on the step number swaps the card for the **step browser**, and a second click, a card or Escape brings the card back; the wheel over the number still scrubs. It is every step of the guide in a scrolling list, square cards 4px apart on the chip wash (no ground in the transparent window), opening with the step on screen first and the steps before it above. A finished step (not the one on screen) is one muted line of 20px, "12 · Kelsey Fargo" with its tick; the rest are cards headed "14 · Inside Echo Ridge Mine" in Caption textMuted (the live step's header in the accent, a "LIVE" tag at its right and the 2px accent selection bar), then a line per person and goal in written order as the step card words them: the 13px verb glyph in textDim and the line in Label, names in their kind's colour, the counter after the text, wrapping to three lines at most; six lines at most, then "+3 more" in Small textMuted. A done goal or person checks in success and its line goes textMuted; done and skipped steps are muted whole, the step on screen sits on the hover wash. A click looks at that step and returns to the card. The list keeps the guide window's height when opened, scrolling inside that space, in every look; the compact window, too short to browse in, grows to fit the cards up to the height cap and returns to its height when the list closes.
- **Standard:** the window ground at the player's opacity, a hairline, the shadow, the band behind the tab strip and navigator.
- **Transparent:** no fills, borders or shadow; every string outlined. Backing "Soft" (the default) keeps it see-through: each string on screen gets its own shade, `scrim` at 20% at its centre, its solid core the text less 10px at the ends and 6px above and below, fading to nothing over 30px to the sides and 12px up and down, so the world shows between and around the lines and no box or edge appears; the shade follows its string's text, visibility and fade. "Dark" is the boxed backing: the scrim with no edge at 68%, solid from 6px inside the window's sides (12px inside its top and bottom) and fading out over the next 14px, one behind the body and one behind the tab strip and navigator that fades with them, cross-fading over the same band at the navigator's inner edge so the shown bar leaves no seam. "Off": the outlined text alone. Tick boxes take the scrim at 60% inside and a textDim edge at 70%; While you're here keeps its accent tint; the progress track stays as a faint 15% ink line. The chrome (tabs, navigator, grip) shows only while the cursor is over the window, fading in at 120ms and out at 180ms; "Keep the bar shown" keeps the tabs, the navigator and their backing, and only the grip waits for the cursor.
- **Combat:** stays as it is by default (a fade on every pull reads as blinking while questing); fades to 35% or hides, by setting.
- **Dungeons:** hides by default in dungeons, raids, battlegrounds and arenas (not scenarios) and comes back on leaving; "Keep visible" by setting. Opening it there by hand (the minimap button, the key binding, /polestar) keeps it open until the player leaves. The first time it hides on an account, a notice in the alert banner says how to bring it back. Like combat, it never changes the player's own show setting.
- **Journey:** while the travel route has more than one leg, right under the focus it leads to (the way to this person, before "Then:" names the next): a 30px header like Up next's, "Journey" in Small textMuted with the remaining time (Number, text) and distance (Number, textDim) at the right before its chevron, folding the rest away on a click; "To" and the destination in its place colour on the goal text edge; then a 24px row per leg (38 with a departure line in Small textDim), its number in the gutter, a 13px glyph of the leg or the chokepoint it ends at, the caption truncating against a fixed time column. The current leg alone wears the accent glyph and the 2px selection bar, its caption and time in text; later legs sit in textDim and textMuted. A lone walk shows nothing: the arrow already gives its distance and time. Times tick without moving anything.
- **A lone tab shows its whole title:** with one guide open its tab takes the room its title and level range need, up to the strip ("Elwynn Forest (1–13)", not "Elwynn Fo… (1–13)" beside an empty strip), in every look; a title longer than the strip truncates inside it, whole in the tab's tooltip. Several tabs share the strip.
- **Compact mode keeps the tabs:** with two guides or more open, a slim 18px strip over the navigator (a skin's tab height when that is lower): each tab its category glyph and title, no level range, the active one in text with its accent line, the others in textMuted; every tab's close shows at rest (at 55% at least, in full under the pointer), the title truncating before it; New tab (the plus, 18px) sits at the strip's right end, off at six. With one guide open no strip shows and the navigator names the guide.
- **The menu lists the open tabs:** with two guides or more open, "Open tabs (N) ›" takes Open in new tab's place in the window's menu, in every mode: its page lists each guide with its level range in textMuted and its glyph, the one in view checked (a click switches), then Open in new tab and Reopen closed tab, with Back on top.
- **The XP line on two lines:** a line longer than the window ("48.0k XP/h · 30s to level · On pace for level 25.2 by step 96") takes a second line, the row growing by it; past two it cuts, and its hover has all of it.
- **A dungeon for the grind:** under an open "Reach level" goal of a leveling guide's current step, one 24px summary line: the dungeon glyph in the dungeon colour, "Or run Wailing Caverns (17–24) with a group: 4 quests to pick up first." in textDim ("... for a faster climb." when it has none to take now), a chevron pointing on at the right. It names one dungeon that fits the character's level now (as Dungeons' For your level, never Tough at it, the side's own): one with quests to pick up first, then the one the step's tip names, then the one whose quest givers are nearest the grind. Hovered it says the levels and the zone; a click opens that dungeon's page in Dungeons on its Quests tab and changes nothing in the route. No dungeon fits, the Codex not loaded yet, or "Tell me when a dungeon opens up" off: no line.
- **The heads-up card stands clear of the window:** above it, or under it where the screen has no room above, beside it where neither has; 4 units past whatever the look draws beyond the window's edge (the house look's shadow, a skin's border, glow or corner marks), never under it. A side where it would cover the quest buttons or their target list counts as having no room while another side has it (#2629), and the card takes its side again when the buttons move or the list grows.
<<<<<<< HEAD
- **A dungeon guide, outside the dungeon:** a guide of kind `dungeon` (a dungeon's pick-up guide among them) trades the person header for the dungeon's picture and name, then the step's own header and goal rows, exactly as the leveling view shows them (a prerequisite's "Rear Guard Patrol" with its accept and "Kill 0/8 …" rows, a page quest's work out in the world, the quests picked up at the stop). It shows nothing the Dungeons hub or the step list already says: no level range, group or best level (the hub has them), no list of the quests of the run (the step list's button, "1 / 6", holds every pick-up step) and no card of its own for the way in. The **brief**: the dungeon's own loading screen, 86px across the window under the navigator, 60% desaturated (the art's colour never competes with the step) and fading deep into the window ground so the name sits on near-ground colour, its name in Display on the art, and nothing under it. **Ready**, only while the character is under the dungeon's floor: one 24px row, the level glyph and "Level 15: come back at 17" in warning; at or above the floor the region is not there at all. **Skipped**, only while the plan left a quest out because the player skipped it (or the start of its chain; a step the route passed never counts): one 24px row, the skip glyph and "2 of this dungeon's quests are left out because you skipped them" ("1 of this dungeon's quests is left out because you skipped it") with Review in the accent and a chevron at the right; Review opens a short list, each quest quoted in quest gold with "After “Rear Guard Patrol”" under it when the skip was its chain's start, and Unskip it at the right, which brings that quest back and builds the pick-up guide again in its place. Compact and Atlas keep it a row of the window. The step shows the stop's own quests: quests picked up at one place (the same NPC, or givers within the leveling stop's 60 yards) are one step, a stop elsewhere is the next step. A key or attunement the character still lacks is a step of its own before the way in (the attunement guide's steps; "Needs the Prison Cell Key" where the page lists none), never a warning line. **The way in** is the guide's last step, a plain goal row ("Enter Blackfathom Deeps", the arrow on it): its sub-line says "instances this hour: 4 of 5" in textMuted from one short of the hourly cap, in warning at the cap, and nothing before that. Compact: one line each (the dungeon's name, the under-level line only when under), the step's rows under them. Atlas gives the dungeon guide no card of its own: it stays rows in the window.
- **Inside a dungeon with the window shown:** the dungeon tracker (below) docks into the card, every goal row of the step giving way to it, so it never shows twice. Its head (the name, "2 / 8 bosses · 18:42") shows unless the guide open is this dungeon's own, whose tab names it: with a leveling guide or any other open, the list is the run's and the head says which dungeon it is.
- **A profession guide's window** (kind `profession`): steps a first-timer follows, one action each, drawn as a leveling guide's goal rows; the frame stays (tabs, navigator, banner, foot). On top one slim 26px **skill line**: the skill glyph in textDim, the profession in Name type and the skill colour, a 3px bar, "12" (Title, text) "/ 75" (Label, textDim) at the right; before the skill is learned "Not learned yet" in its place and no bar. Then the step. A train, learn, buy or go-to step is the step's own header and rows, the arrow on them, as in a leveling guide. A **get step** is "Get 200 Rough Stone 64/200" (the count once) with "Pick one way:" under it, then a row per way its goals allow, indented as options: a radio mark (a ring, the accent dot in it for the way the guide takes), "Mine it" (Pick, Skin, Fish, Farm, Make it; "Disenchant green armour" with "Requires Level 1-20"), "Buy it at the Auction House" or "Buy it from Rhonda"; one button at the right ("Guide me", leading the arrow there; "Buy list" for the Auction House while one is open, starting its search, else "Guide me" too, the arrow to the nearest auctioneer of the character's side: a short label, so the way's words keep whole) and one short Small line ("Durotar loop on your map · about 25 min for the rest", "about 35 an hour" for a longer farm, never hours; "136 more, about 14s at your last search"). A click on a way picks it (the item's own way, kept per character and guide) and the arrow follows. Until a pick, the dot sits on the way the guide takes by itself (gathered when the character can, else bought), and nothing else asks: no card, no window, no menu rows. A **craft step** is one row: the recipe's icon (the created item's, else the recipe spell's, as a learn step wears the spell's and the materials rows their item's: `GF.GoalIcon`, the game's own art; the verb's glyph only where the client gives none), "Craft Rough Sharpening Stone until 35" with the client's skill-up arrow after it (orange, yellow or green as the game's profession window draws it, none for grey; our chevron in the `craft*` token where the client has no such art), "about 42 to go" (what the skill still takes; "· 13 made" once the recipe's casts were counted, never guessed) or "Learn Blacksmithing first", and Open <Profession> at the right (the window's one secure button, made and shown only out of combat; an icon button under 300 wide: the profession's own icon, "Open Enchanting" on hover). A step's tip is one short line under it, never opened; its whole text is the line's tooltip. A craft row hovers as the game's tooltip of its item, or, with no item (an enchant), of the recipe (the `enchant:` link, the spell's own where the client has none: `W.RecipeTip`). Under the step one folded row, the **shopping list** (a hairline over it, a chevron, "Shopping list" in Label textDim, "2 / 5" met at the right): opened, the section's materials, an 18px tile, the name in item lilac, have / need in Number (success once met), and "Buy the whole list" while some are set to Buy. A guide that levels one gathering profession (Mining, Herbalism, Skinning, Fishing) has no shopping list: its tools and lures are steps; crafting guides and the paired guides keep it. Compact: the skill line and the step's rows, without the ways or the shopping list. Atlas keeps them all in the window, as a leveling step's.
=======
- **A profession guide's window** (kind `profession`): steps a first-timer follows, one action each, drawn as a leveling guide's goal rows; the frame stays (tabs, navigator, banner, foot). On top one slim 26px **skill line**: the skill glyph in textDim, the profession in Name type and the skill colour, a 3px bar, "12" (Title, text) "/ 75" (Label, textDim) at the right; before the skill is learned "Not learned yet" in its place and no bar. Then the step. A train, learn, buy or go-to step is the step's own header and rows, the arrow on them, as in a leveling guide. A spell step's title keeps whole and says where its spell is on the line under it, as a leveling step's zone ("Disenchant your green items until 20" over "Disenchant: Professions tab (K by default)"; in Atlas under the title where it does not fit beside it). A **get step** is "Get 200 Rough Stone 64/200" (the count once) with "Pick one way:" under it, then a row per way its goals allow, indented as options: a radio mark (a ring, the accent dot in it for the way the guide takes), "Mine it" (Pick, Skin, Fish, Farm, Make it; "Disenchant green armour" with "Requires Level 1-20"), "Buy it at the Auction House" or "Buy it from Rhonda"; one button at the right ("Guide me", leading the arrow there; "Buy list" for the Auction House while one is open, starting its search, else "Guide me" too, the arrow to the nearest auctioneer of the character's side: a short label, so the way's words keep whole) and one short Small line ("Durotar loop on your map · about 25 min for the rest", "about 35 an hour" for a longer farm, never hours; "136 more, about 14s at your last search"). A click on a way picks it (the item's own way, kept per character and guide) and the arrow follows. Until a pick, the dot sits on the way the guide takes by itself (gathered when the character can, else bought), and nothing else asks: no card, no window, no menu rows. A **craft step** is one row: the recipe's icon (the created item's, else the recipe spell's, as a learn step wears the spell's and the materials rows their item's: `GF.GoalIcon`, the game's own art; the verb's glyph only where the client gives none), "Craft Rough Sharpening Stone until 35" with the client's skill-up arrow after it (orange, yellow or green as the game's profession window draws it, none for grey; our chevron in the `craft*` token where the client has no such art), "about 42 to go" (what the skill still takes; "· 13 made" once the recipe's casts were counted, never guessed) or "Learn Blacksmithing first", and Open <Profession> at the right (the window's one secure button, made and shown only out of combat; an icon button under 300 wide: the profession's own icon, "Open Enchanting" on hover). A step's tip is one short line under it, never opened; its whole text is the line's tooltip. A craft row hovers as the game's tooltip of its item, or, with no item (an enchant), of the recipe (the `enchant:` link, the spell's own where the client has none: `W.RecipeTip`). Under the step one folded row, the **shopping list** (a hairline over it, a chevron, "Shopping list" in Label textDim, "2 / 5" met at the right): opened, the section's materials, an 18px tile, the name in item lilac, have / need in Number (success once met), and "Buy the whole list" while some are set to Buy. A guide that levels one gathering profession (Mining, Herbalism, Skinning, Fishing) has no shopping list: its tools and lures are steps; crafting guides and the paired guides keep it. Compact: the skill line and the step's rows, without the ways or the shopping list. Atlas keeps them all in the window, as a leveling step's.
>>>>>>> 707cd0bd55
- **A paired profession guide's window** (kind `profession`, `skills` naming two): as clean as its single guides. The skill line is two slim 26px lines stacked, the gathering skill first, each the single guide's line: the skill glyph, the profession in Name type and the skill colour, a 3px bar and "58 / 75" at the right; the lines with a bar share their columns, so the bars line up, and a skill not learned yet reads "Not learned yet" at its right, no bar. The two lines stay in compact mode and in Atlas (in the window, as a single guide's line; no XP or pace line). The steps, the ways, the craft rows and the shopping list are the single guides' own. A craft step's row is of its own skill (its rank, its colour, "Learn Leatherworking first").
- **A reputation guide's window** (kind `reputation`): the same frame. The meter in the faction's colour with the standing word and "2,150 / 6,000", what the bags hand in now lit ahead of the fill, "3,850 to Honored" under it ("· about 16 turn-ins" only where the data gives the quest's reputation, never guessed). The **turn-in card**: the turn-in glyph in the accent, the quest in quest gold, "Repeatable" when it repeats, "60 Wool Cloth a turn-in", who and where; then the success check and "Turn in 2 now" in success with Guide me, or "Next turn-in: 30 more Wool Cloth" in textDim. Then the step's own rows left, and **More reputation**: the guide's next quests for the faction, quest gold, "once" or "from Friendly" at the right.
- **A reputation step's own side quests** (kind `reputation`): a quest of the step that pays the faction (beside the turn-in card) reads first in More reputation, "+500 once · 3/5" at the right with the accent glyph; its goal rows leave the card, and once every goal is in a region the step's header goes too. Compact keeps the meter ("Friendly", the standing, in the faction's colour) and the turn-in line ("2 ready" in success or "40 more" in textDim at its right), and none of the list. Numbers carry the client's thousands separator ("2,150 / 6,000").

### The House Look's Own Touches
What the built-in house look draws that no other look does: its own tokens in `Theme/House.lua`, answered by `Theme.House(key)` only while the house skin itself is the one drawn. A skin built on the house look, Halo, Hearth, the game's looks and a picker card of another skin get none and keep their own way.
- **While you're here:** a raised card, the control ground (`panelAlt`) at 85% under a hairline in `border`, its rows in Body (13px), one size under the step's goals so the step leads. In the transparent style: the scrim at 32%, no hairline. The other looks keep the accent at 22% in the window ground, a 2px accent edge and rows in Goal type.
- **The arrow's goal:** lit as well as barred. The bar's colour (the accent, or the player's target bar colour) at 13% fades to nothing across the row, over the bar's height; it goes out with the target bar and in the transparent style, which draws no fills. The other looks keep the bar alone.
- **The heads-up card:** the title leads at the top; under it the facts line in sentence case ("Level 10 · Warlock", "Level 18 · Dungeon") in the class colour (or the accent), the chip riding it after an 8px gap, or on a line of its own under it when the two don't fit; no stripe down the card's edge, the class colour lives in the ring and the facts. A heads-up with no facts line keeps its header there. The other looks keep the header in capitals over the title, the chip beside it and the 4px stripe.
- **The While you're here toast:** the alerts' anatomy. The night band (the scrim fading into the ground, the haze, the stars), the verb's glyph in a 32px accent ring 16px in, "While you're here" in Small accent with the distance after it in textDim, the line under it in Body, wrapping onto a second line rather than being cut; 360 wide and at least 56 tall, the rim's light on its top edge. The other looks keep the 320×46 card with its 2px accent edge and the distance ending the line.
- **Window edges:** every house window, toast and dialog keeps a crisp edge on bright ground: a 1px light inside its top edge under the border (ink at 7% of the ground's opacity), as light catching a pane, and with the drop shadow a 1px contact line just outside the window and its border (shade at 42%). Made once the window is first on screen; gone in the transparent style, with the shadow off (the contact line) and in every other look.
- **Fewer hairlines in the guide window:** the rules stay round the chrome (under the tabs and the navigator) and over the footer (the XP line, the banner); the body's sections ("Then:", Along the way, Up next, the party line) breathe on spacing instead of a hairline each. `guideWindow.rules` off still takes them all away. The other looks keep every rule.
- **Lighter tick boxes:** the well is the shade at 12% (35% in the other looks), so goal rows no longer carry a column of black squares down the window's edge; the box keeps its hairline, and on the world (the transparent style) the scrim inside as before.
- **The rare button wears Rare Ember:** its glyph and name in the `rare` colour, as the rare alert's ring, the name outlined as the target plate's so the colour holds on warm ground (`buttons.labelOutline` still decides when set). The other looks keep the quest gold glyph and a textDim name.
- **Sizes on the 4-point rhythm:** the guide end's footer 56 and its emblem 40, a dialog's footer 56, the party panel's padding 12 and its head 28 (the guide window's tab strip). The other looks keep 60 and 44, 54, 10 and 26.
- **Tooltip source lines stand out:** in a tooltip shared with other addons, Polestar's "From <source>" line takes the accent and its type and place ("Vendor · Stormwind City") textDim, on the item's and the mount's line alike; "Alt-click: guide me" and "/pole mount: how to get it" stay in textMuted. No new line and no option; the tooltip frame stays the game's. The other looks keep textDim over textMuted.

### Zone Art
A zone's own world-map painting, drawn from the player's client, 20% desaturated so it sits in the night palette, zoomed past the whole map and framed around a place; a 40px shade along the top for chips and buttons, a fade over the bottom 62% into the ground (half on a route card, where more of the zone shows). Where the art is missing, a stretch of the starlit band stands in.

### The Rare Alert
368px wide (up to 520 for a longer name, facts line or translation), read in three steps under the gold rim. What it is: a compact 56px night band (the band; in the house style a scrim-to-ground gradient and the haze) with the kind's glyph in a 32px ring (rare ember, or object parchment for treasures), the name in Title and one Small line in textDim of level, kind and zone. How far: under a hairline, the gold dart and the distance in Heading text ("85 yd", "In sight", "Known spawn 120 yd"). What to do: on the right of that row, "Target" (a rare only, the target glyph; in a fight at half opacity, its tooltip naming the rare button and its key), "Show rare" or "Show treasure" and then "Set waypoint" (primary, rightmost), 8px apart. Its one authored moment: it settles in 18px from above over 300ms as it fades up over 200ms. A 2px accent hairline drains while it waits and holds while the cursor is on it.

### The Transport Alert
The rare alert's quieter sibling, with no buttons: a 320 × 56 window (the window skin, so it follows the Player's Frame Rule), 72px from the top of the screen, all of it the rare alert's night band under the gold rim; the transport's glyph (`icon-boat`) in a 32px ring in the place colour, what is coming in Title ("Boat to Menethil Harbor", "Arriving at Booty Bay") and a live countdown in Small textDim ("Arrives in 0:28"), set as the rare alert sets its name and facts. A 2px accent hairline drains to the arrival; it fades in over 120ms, never slides, and leaves six seconds after the arrival or on a click. Its sound is the game's own for that transport, never an alert chime.

Polestar's own notices take the same banner (the first time the guide window hides in a dungeon: "Polestar is hidden here" over how to bring it back). The ring is in the accent and holds the emblem at 20px, which wears its own colours; the line is fixed, not a countdown, and wraps to three lines, the banner growing by the extra lines with the text block kept centred on the ring. The hairline drains over the notice's twelve seconds and it leaves at once, on a click, or when the window comes back.

### The Dungeon Tracker
Inside a dungeon or raid where the character holds quests for it, whatever guide is open and even while the guide window waits out the dungeon, a 300px panel (one of the trackers: Options > Trackers > Dungeon tracker; the window skin like the instance tracker). The arrow, its trail and the minimap route hide inside, as before. Head (30px): the dungeon glyph in violet, the name in Heading, "2 / 8 bosses · 18:42" in Small textDim at the right (the run's time, live). **Loot now:** when a boss dies (its encounter ends won, or a boss without one dies in the combat log) and drops an item a quest in the log still needs, an amber card on the inset ground with a 13% warning wash and a 2px warning bar: the item glyph in lilac, "Loot Gem of Cobrahn" (the item lilac), "from Lord Cobrahn · for Leaders of the Fang" in Small (the boss in NPC blue); for an item that starts a quest, "from Mutanus: it starts a quest". It goes when the bags hold what the quest needs, after three minutes, or when the next boss is pulled; three at most, newest first. **Quests here:** a Heading row with "1 of 4 done" at the right; each quest's name in quest gold, its objectives under it (Label, the count in success once met) with the boss that serves it at the right in NPC blue, in warning with an amber dot while its loot waits; a finished quest folds to one line with a success check and the "Ready to turn in" chip; all finished: "All 4 quests ready to turn in: hand them in after the run". **Bosses**, under a hairline, in kill order: 20px rows, the order number in the gutter; a dead one a success check and its name in textMuted; the next one the 2px accent bar, the selected wash and its name in text; the others in NPC blue; at the right what it gives your quests: the item's glyph alone (its name on hover: the quests above name it already), "starts a quest", and "loot it" in warning while pending; the right label keeps whatever room the name leaves (never less than 45% of the width) and the name is cut before it is; the rare and optional bosses after the encounters, "optional" in textMuted. A raid's long list shows ten rows from two before the next boss. Compact (its setting, or the window's compact mode docked): the head, the loot line, only the open objectives one line each with the boss at the right, and "Next: Kresh · then Lord Pythas". In a fight the counts keep updating and a height change waits for the fight's end. A quest item the instance's quests use goes on the quest item button while the tracker shows. Atlas: the loot, quests and bosses are three cards from the frame's top with no head over them ("LOOT NOW" with the 2px warning bar on the card itself and the reminder flat on it, no card inside the card; "WAILING CAVERNS · QUESTS"; "BOSSES 2 / 8 · 18:42"), the cards move the tracker as its frame does.

### The Floating Button
The minimap button's twin, off by default, that the player puts anywhere on the screen: a 32px disc on the panel ground with the emblem at 22px, the accent wash at 25% under the cursor, no border or shadow (it is a control, not a window). Click shows or hides the guide window, right-click opens Polestar's menu beside it, a drag moves it (Shift-drag with Lock arrow and buttons). It leaves with the window in a fight or a dungeon when the window's rules hide it, and stays when the player hides the window, since it is the way back.

### The Route Choice
"Choose your path", one card per zone to level in next, 312 wide and 14px apart, under the gold rim and a 112px night header (the band; in the house style a scrim-to-ground gradient and the haze) with the 34px emblem in its glow, the question in Hero and why in Body textDim: where the routes meet again ("Both routes meet again in Feralas & Tanaris"), which route comes back to another ("Shen'dralas brings you back to Feralas"), or "Pick where you want to level next" when each goes its own way. Each card is a panel with its hairline, the hover wash over it, read top down, every row at the same height on every card. First the zone's painting, 128 tall, inset 8px in its own hairline (slightly desaturated, the look's shade rising over its lower 60% under the name), the zone's name in Display on it and, for a zone whose quests are mostly Forever's own, the ∞ mark (26 by 13, its own colours) 8px after the name while the mark beside quests is shown (`ui.newInForever`); a name too long is cut before the mark. Under the painting one Label line of facts: the levels in text, the trip ("≈12 min away", "Right here", "Far away") and the quests with their numbers in text and words dim, muted dots between. Then the chips: the state ("Recommended" in the accent, "Your current route" in success, "Experimental" in its purple for one of Polestar's experimental guides, "Outlevelled") and "New in Forever" with the ∞ mark. Then the pitch in Note textDim, one short sentence (60 characters at most, two lines), and under a hairline three pros (success checks) and one con (a muted cross), one Label line each (38 characters at most; a longer one is cut, never wrapped); a guide with a pitch only keeps their room, without the hairline, so the buttons line up. The 32px button at the card's foot says "Level in Stranglethorn Vale", or "Keep this route" for the one open. The recommended card (never an experimental guide) carries a 1px accent outline and the primary button; the others a default button. The card's tooltip has the facts, the pitch, every pro and con (a detour through another zone first) and, where the routes do not meet again, the guide the route goes on to. The footer keeps "From now on, take the recommended zone" and "Decide later".

### Install
A window 600 wide, centred on the screen, once per new character (`PolestarCharDB.welcomeSeen`, Install's version, the welcome's flag it grew out of; characters Polestar already knew are marked seen without it): the setup a page at a time, and the surface where Polestar is most expressive. The gold rim runs along its top. It takes the height of its tallest page as laid out in the client's language, font and look, so it never jumps; every page starts right under its hero, a shorter one's preview growing by up to 72px and its last line going down towards the footer, so no blank band opens under the title; the window is opaque, so nothing of the world (the names over heads) shows through it; taller than the screen less 24px all round (a large UI scale, a long translation), the window scales itself down to fit. Every page opens under its own night hero: in the house style a scrim-to-ground gradient, the faint haze (`W.Haze`) and the starlit band; the other skins keep the band alone. The ✕ sits 12px in from the corner (on a scrim disc over a painting); any free spot drags the window (`ns.DragWindow`, as every Polestar window: it follows the pointer from the first pixel, and a click that does not move it leaves it where it was). The Little Dipper is drawn in code in the neutral star colour: six stars (a 1.3–2.2px core in a faint halo) joined by 1px hairlines at 28%, its handle's end at Polaris, the emblem. It is decoration only, never a control. The emblem stands in its accent glow (30%) with a 1px beam rising from it, fading up (house style). Each choice writes its real setting the moment it is made, so nothing waits for the last page and nothing asks for a reload; each choice page ends on "Skip install keeps these as they are." in Note textMuted. Up to six pages on the account's first character (a page with nothing to ask is left out); a later character gets the welcome, its own choices (the stat weights, kept per class) and the last page; About, the settings window and `/polestar install` show every page. **welcome**: a 208px hero with the suggested guide's zone painting engraved into the night (no colour, multiplied into the sky's blue at 55%; left out without art), the Dipper leading to the 60px emblem, the wordmark and "Leveling guides for World of Warcraft: Forever" in Note textDim centred under it, the hero fading into the ground; on the 32 edge "Hello, <name>" in Hero ("Welcome to Polestar" without a name), one Body line in textDim on what Polestar does, then three cards 16px apart on the panel with a hairline, all as tall as the tallest, each a 72px inset night holding a miniature built from frames (the guide window: a goal row of the suggested guide with its 2px accent bar, count and progress line; the arrow: the gold dart and "412 yd · Go to <the guide's first walk's place>"; every guide: Leveling, Professions and Reputation rows with the library's counts, the first chosen), then a Heading and a Note line in textMuted; under them a Note line in textMuted on what the next pages do. **questing**, **groups**, **route** and **look** open under a compact hero (the night, the 40px emblem on the right, the Dipper on Questing and Your look) with the page's name in Hero and its line in Body textDim on the 32 edge. Their switches are toggle rows with their description inline in Note textMuted and a hairline under each (label and switch on the page's edges). A setting with a few values is a row of option cards (four to a row at most, 10px apart, all as tall as the tallest): a radio ring, the name in Label and what it does in Note textMuted under it, on the panel's ground in a hairline; the one in use on the selected wash in a 1px accent outline with the accent dot in its ring; a click applies it, right-click (the gamepad's Y) puts the default back; over them the setting's name in Body text and a Note line in textMuted. **questing**: quest automation, grey quests and the guide at login as switches; then "Stat weights" as option cards (Automatic, the class's specs, a custom scale while one is in use). **groups** ("Groups and dungeons"): while the guides have group quests, a stage on the scrim in a hairline holding the guide window's card at one (the first of the character's guides) as the choice in use makes it: the banner that asks ("Group quest: <title>" over Skip it and Do it with a group), the quest in the route with its accent bar and the "Group" chip, or the quest left out in textMuted, one height for all three so a pick never moves the rows under it, and a Note line in textMuted under it on what the guide does; then "Dungeons in my route" (Skip them, Ask me, Run them) and "Group quests" (Ask me at each, Do them with a group, Skip them) as option rows (the option cards one to a line across the page, 6px apart), each shown while the guides have them. While dungeons in the route are held back (`ns.dungeonRoute`, Core/Init.lua), the page is "Groups", about group quests only. Targeting (before it, with QoL): a stage on the scrim in a hairline with the real target list centred in it, drawn by the live list's own code on plain frames (the small Polestar mark in the button's slot, a row per name with the creature's face as its model, its count and the item it drops), or with Simple target button the single button's face with its key and the name it targets next; the skull beside it while Mark what the target button finds is on; one Note line in textDim under it on what a click and the key do (while the button is off, that the step key still targets the same names, the picture at 35%); one height for both pictures, so a switch never moves the rows under it; then switches for the button, the single button and who it targets (both indented, its children; who it targets greyed until the single button is on), its mark and its ping, and a note that the step key targets the same names without the button and Move frames moves it. **route** ("Your route"): a 150px map: polestar.guide's route demo, one example for everyone (the site's Demo.tsx and lib/route-demo.json): the Elwynn Forest painting with Northshire Abbey's front steps to the Westfall border bridge on its left, darkened from the right for the readout (the zone, "Elwynn Forest", in Display text, and under it "Go to Westfall · 1519 yd" in Note textDim with the goal in place, right-aligned); the chosen style's walk as the site traces it (its illustrated walks, corners rounded), drawn in the route line's own look and colour (Line, Dots or Sparkles: `nav.lineStyle`, redrawn when it changes; no segment shorter than 8px, which the client leaves undrawn) over a dark glow, the start in the accent and the goal's pin turning the accent when the trail reaches it; a switch leaves the last style's walk as a faint dashed white ghost (55%) and replays the trail from the abbey (1.6s, cubic out), all at once under reduced motion; three rows 6px apart, Fastest, Balanced (with its "Recommended" accent chip) and Roads, each a radio, its name in Heading and what the style does in Note textMuted, in a hairline, the chosen one on panelAlt with the 2px accent bar; a click sets the style live, right-click puts Balanced back; a Note line in textMuted on what every style keeps you away from; then "Route line" with a card per style, each previewing it. **look** ("Your look"): a 256×144 preview on the left, the look under the pointer or the gamepad's focus (else the one in use) drawn as the settings' Theme page draws its cards (`Theme.DrawSkinCard`: the guide window with a step, the arrow and a button, in the scheme in use); beside it the look's name in Display and its line in Note textDim, then, on the house look only, "Colour scheme" with one preview card per scheme on offer, three to a row: a small window in that scheme's own colours (the sidebar strip, the ground, the sky along its top, a title and a line, the selection bar and the accent button) over its name, the selected one in a 1px accent outline (on any other look, a Note line in textMuted on pointing at a look and clicking it); under them the looks as picture cards, six to a row 8px apart, "Built in" and then "Concept looks" (the skin addons') under Caption headings in textMuted, each the look's miniature from the same picker over its name in Small, the one in use in a 1px accent outline with a 2px accent edge along its foot; a click puts the look on and every window, this one too, wears it at once, right-click puts the house look back; with a gamepad in use, its button names as option cards. **finish**: a 184px hero filled by the suggested guide's zone painting (its top shade, its corner darkened for the text, the fade into the ground; the band stands in, with the emblem and the Dipper, when there is no art), its title in Hero and under it the level range as an accent chip and "Your first guide, for your level 4 Human Warrior" in Body textDim (what is unknown left out); without a suggestion, "Choose your first guide" and why. Below, the guide's pitch in Body textDim, a panel with the success check, "You're all set" in Title and a Note line in textDim (no reload needed; what Start guide does, or that the guide is open), then notes under hairlines, each a 14px glyph, a Heading and a Note line in textMuted, a link at the right where it has one: "Change it later" (Settings and its search, `/polestar install`; a Settings link); the beta note with the warning flag and chip while `ns.routesBeta` is set (press Skip in the guide window on a wrong step and tell us on Discord); "Help improve the routes" (the Recorder, its own addon, pointed to; a link to its settings page); "Join us on Discord" with the Discord mark in its own colour and the invite as a link at the right (`discord.gg/…`, the scheme left off), which opens the copy window; community guides with a "Browse guides" link that opens the guide menu. The footer bar: Skip install (ghost) on the left, "Install · Step 2 of 7" in Caption textDim over the step dots, centred (the current page a 16×4 accent capsule, those done textMuted, the rest faint; not buttons; moved into the room between the buttons only when these would come within 12px), Back and Next (primary, with its chevron) on the right; on the last page Back takes Skip install's place, Finish (primary) holds the right and Start guide (with its chevron; "Choose a guide" without a suggestion) stands left of it while that guide is not the one open. Each footer button's tooltip names its key. Motion: the window fades in; the hero settles 8px up as it fades in (180ms, ease-out); a page change fades the old page out (110ms) and the new one in rising 6px (180ms) while the current dot grows. It never opens in combat (a fight that starts with it up sends it aside until the fight is over, unmarked), during a cinematic or over the route choice (it steps aside for one and comes back on its page); Escape, the ✕, Skip install, Finish, Start guide and Browse guides close it and mark the character and the account seen.

### What's New
The welcome's sibling for a player who updated, built from its parts: 600 wide, centred, named `PolestarWhatsNew`, the gold rim along its top, one page, never scrolled. A compact hero (the night, the Dipper and the 40px emblem in its glow on the right, at least 112px) with "What's new in Polestar <version>" in Hero on the 32 edge; under it the release's notes as the welcome's note rows: a hairline, a 14px glyph, a Heading and a Note line in textMuted (the new routes with the guides glyph in the accent, the fixes with the check in success, the level wait with the hourglass and the report with the bug in textMuted; a command or a label named in a line in text). The footer bar: "Full notes: polestar.guide" in Note textMuted on the left (text, not a link), "Open the guide list" (default) and "Got it" (primary) on the right. Motion as the welcome's: the window fades in and the hero settles 8px up. Once per account on the first login after an update, never on a fresh install (Install speaks then), in combat, during a cinematic, in an instance or battleground, over the route choice or while Install is up or due; Escape, the ✕, Got it and Open the guide list close it. About's "What's new" tile (beside Install's) and `/polestar whatsnew` bring it back.

### The Free Mode Section
The hub section right under Guides: three pages, the sidebar's three entries, the same whether Free mode is on or off (Main page with the house glyph, Your quests with the running figure and the route's count, About Free mode with the info glyph); each entry shows its own page from the top, never a place on one long page. All of it in the hub's lines (the 32 edge, numbers and glyphs in the gutter left of it) and painted only through tokens and the Skin API's parts, so every look restyles it whole. The header: "Free mode" over "Your own quests, planned for you." (one line, never cut). Its glyph is the running figure (`icon-freemode`, the family's 24-unit grid, strokes a touch heavier so it holds at 16px), on the rail, the sidebar, Free mode's tab and, in Atlas, the window's header. Labels name the action, never a guide: Activate Free mode, Turn off Free mode; the guide turning it off goes back to is a plain line.
- **Main page, off** (every time, whether or not Free mode was used before): the hero, centred in the column, with one primary at its heart. "Quest your own way" in Hero and the Note lead in textDim; under them the sky: the log's first three quests in Free mode's order as stars in the quest colour (a 6px core in a soft light), each named in Body quest with its why line in Small textDim (above, below, above, so the path never runs through a name), joined by a dotted path (a 2px dot every 7 units in the star colour at 55%) that the emblem leads: the emblem at 80px in the accent in its glow (the accent at 30%, 16% outside the house look; in the house look its hot centre and the 1px beam), the path thinning out past the third star with "and N more" in Small textMuted (kept 24 units inside the content's right edge), a few unlinked stars around. The trail stands on the page's centre axis, the tagline's and the button's: the middle star (two quests: their midpoint; one: its star) on the axis, the others 17% of the column's width either side, the emblem and the path's end two such steps out. Then "Activate Free mode", 44 tall and at least 248 wide, its label in Title with the running figure at 16px, and under it in Small textMuted "Turn it off any time, here or from the guide window's menu."; nothing under that: how Free mode works is the About page's. An empty log leaves the emblem's path ending at a dim star on the axis with "Pick up quests and Free mode leads you to them." centred under it. The art is the addon's own (the emblem, the glow, a dot), painted through tokens; nothing new loads. Two other compositions stay behind a dev switch (`PolestarDB.devFreeHero`: "polaris", the emblem large over the tagline with a dotted path winding into it; "seal", the button at the heart of the emblem's engraving) until one is chosen.
- **Main page, on**: the same hero, its stars the route's first three. Over the button, centred, the running figure in the accent and "Free mode is on · following N quests" in Body; the button is "Turn off Free mode" (default, not primary, with the ×), the same 44 by 248; under it in Small textMuted the guide it goes back to, "Takes you back to Ashenvale & Thousand Needles" (the last guide of a pack, never a tab Polestar built), or "Leaves you with no guide open: pick one under Guides." In "seal" the state line sits under the button.
- **Your quests** (on and off, one list): a line in Body with the running figure in the accent, "Free mode is on · following N quests", or off "Free mode is off · the order it would take" with a primary "Activate Free mode" (32 tall) at its right. Under it the order (a Label "Which quest first", three 28px segments, the chosen one in text over a 2px accent line, the others in textDim, the order's line in Small textDim), the hand-in card, then "Your quests" as a section header with the count and the route rows; then the quests left out.
- **Route rows** (50 tall, the hover wash, a hairline under each from the text edge): the number in the gutter (Number, textMuted; accent on the quest the arrow leads to, which also takes the selection wash and the 2px accent bar at its left; off nothing is marked); the title in Body in the quest log's difficulty colour, lifted to read (`UI.QuestDifficulty`); under it the why line in Small textDim; on the title's line the progress ("3/8" in Number over a 2px progress line; "Ready" and a full line in success; the count column is as wide as the widest of "Ready" and "888/888" in the look's number font, so it is never cut), the walk ("4 min"), the XP and the zone in Small place; then the flag (pin) and the tick (leave out), both at 55% until wanted, working off as on (Free mode's saved state). Finished quests one after another for the same NPC stand under a 30px line: the "?" in success, "Hand in to <NPC> · <zone>" in Small with the names in their subject colours. Hovering a row, or a gamepad's focus on it, opens the game's own quest tooltip with Polestar's lines after it (the zone and walk in place, the why in textDim, each objective with its count, success once done).
- **The hand-in card** (Your quests, only while quests are finished): an action tile (the Skin API's `tile`): the "?" at 18px in the accent, "Hand in finished quests (N)" in Body, "About 6 min, 2 stops" in Small textMuted, "Route ›" in the accent at the right.
- **Left out**: "Left out (N)" folded under Your quests' rows (a chevron, Heading, its count), the quick actions at its right as 24px buttons, a 32px row each with Bring back.
- **About Free mode**: the hero's language as a story. "How Free mode works" in Hero and the lead in Note textDim, centred; then a 150-tall trail of four drawings in quarters, joined by faint dotted links (the star colour at 30%), a few faint stars behind each: loose quests, each a quest-colour star under its "!" (you pick up anything); the same stars joined by a dotted path and numbered in textMuted (Polestar orders it); the emblem at 38px in its glow with an accent dotted path to a star in a 20px accent ring (50%) under the goto pin (the arrow leads); a path through a hand-in stop, the "?" in success in a success glow (you hand in on the way). Under each its number in Label accent on a 24px accent disc (16%), a Body title and a Small textDim line. Then "When to use it" (a section header; three cases in thirds, an accent glyph left of a Body title over a Small textDim line: off your guide's route, questing with friends, doing your own thing) and "Back to your guide" (a section header and a Note textDim line on turning it off); off, a primary "Activate Free mode" under it.
- **In the guide window**: when Free mode starts the banner says once "You're in Free mode: your own quests, planned for you." with its × and no links; why the first quest is first sits as one Small textDim line under the step's header. The menu's rows: off "Turn on Free mode"; on "Free mode page" (opens Your quests), "Turn off Free mode" (the guide it goes back to in its tooltip), the three orders and Bring back. With nothing in the log to lead to the window says "No quests to lead to", the guide turning it off goes back to on the line under it, and offers "Turn off Free mode" and "Choose a guide".

### The Copy Window
A small window, 360 wide, named `PolestarCopy`, on the dialog strata: a 56px band with the title in Title and the ✕ (14px in 28px), then on the 24 edge one Note line in textDim saying how to copy it ("Selected for you: copy it with Ctrl+C (Cmd+C on a Mac), then press Escape."), 12px under the band, and 10px under it a copy box (multi-line when the text is) holding the text, selected and focused when it opens. Dragged by its band; Escape or the ✕ closes it. It holds text meant for pasting elsewhere: `/polestar where`'s guide lines, and the Polestar Discord's invite, which carries Discord's mark before the title (28px, in its own colour) and its own Note line saying what the Discord is for.

### The Report Window
440 wide, named `PolestarReport`, on the dialog strata; the guide window's bug, its menu's "Report a problem" and `/polestar report` open it. The 56px band with "Report a problem" in Title and the ✕; on the 24 edge, 12px under the band, what the report is about in Note textDim on one line ("Step 3 of 8 · Kobold Camp · Elwynn Forest"); "What went wrong?" (Label) over a text area of three lines that grows with the text to seven, then scrolls (up to 1,000 letters), focused as the window opens; a Note line in textDim offering to mark the right spot ("Right spot marked: …" once marked) over "Mark the right spot" (default; "Mark again" once marked, with "Clear mark" (default) beside it, which takes the spot back out), which hides the window behind a small bar (`PolestarMark`, 360 wide, 120px from the top: "Mark the right spot" in Heading, what to do in Note textDim, "Mark here" (primary) and "Cancel") until the player marks the spot or cancels. A hairline, then the Discord block, the way most players report: Discord's mark (32px, in its own colour) beside "Report it on Discord" (Heading), three numbered Note lines in textDim (press Copy report, then Ctrl+C; open #bugs and press New Post, with the invite for a player not in the server; paste, title and post, and a bot files it), then "Copy report" (the view's one primary) and "Get the invite" (default) on one row on the text's edge, and 10px under them, on the same edge, a Note line in textDim saying what the report's Settings lines hold ("The report lists the settings you changed and your profile's name: no character names, chat, account or realm."), there until the report shows. Copy report and Open on GitHub wait, at half opacity with the tooltip "Say what went wrong first.", until the description holds five characters past its spaces; a gamepad starts on Copy report, or on Mark the right spot while it waits. Copy report shows, under that row and in that note's place, a read-only copy box in Small as tall as the report up to the room the window has inside a 720-unit screen (never under 96), the rest of the report scrolling in it with the thin thumb, selected and focused; Get the invite opens the invite in the copy window. A hairline, then one row for a player with a GitHub account: a Note line in textDim beside "Open on GitHub" (default), which opens in the copy window a link to a new issue with everything filled in. The game opens no links and has no clipboard for addons, so every text to take away is selected for Ctrl+C. 16px above each label, 6–8px under it. Dragged by its band; Escape leaves a field, then closes the window. The report itself is in docs/ARCHITECTURE.md ("Reporting a problem").

### About
One column on the 32 edge, top down: the hero (the 64px emblem in its glow, the 22px-cap wordmark, "A community project · Leveling guides for World of Warcraft: Forever." in Note textDim, the version in Small textMuted with the release stage's chip); two action tiles, Install (set Polestar up again, a page at a time) and What's new; "Why Polestar", the manifesto, as Body paragraphs in textDim (free and open source under the GPL-3.0 rather than paywalled; not claiming to be the fastest or smoothest guide, a free alternative that gets better with time, the one paragraph in text so it stands out; built and shaped by its community; still in beta while `ns.stage` is set), then its closing line apart in Title and text, never the accent; then Commands in Note textDim (`/polestar install` among them), Credits in Note textDim, and Maintenance as two action tiles.

### Map Pins and the Waypoint Arrow
Every mark on the world map and the minimap is one family of map glyphs, drawn by the project and no game art: solid silhouettes on a 24-unit grid with 3-unit strokes, cut-outs of at least 1.5 units, a relief (white over the top 38%, down to 58% grey) and a black contour at 92% baked into a white mask, so any colour tints them and both stay. Each glyph sits, in its kind's colour, in a bevelled medallion 1.4× its size (rounded to an even size), the one painted piece, never tinted: the icon pack's (Appearance › Arrow › Map icons: the skin's by default, Polestar's night blue and gold, Halo's dark glass and silver, Hearth's leather and brass for Hearth and the game's looks, or glyphs alone). Colours: the target and the route's stops and passages in the arrow's colour, the step's other goals in place, kill in danger, loot, use and vendor in item, explore in place, turn-in and available in quest, flight masters in success (warning with a "?" badge while not yet learned), boats in npc, zeppelins in place, the tram in object, inns in npc (the bound one 16px in success inside a success ring), dungeons and raids in dungeon, NPC services in npc, rares in rare (an elite circled, one seen in the last two hours inside a dashed ring), treasures in object; 16px on the world map, 14 on the minimap, turn-ins 18 and 16. A city's services gather in a 30px medallion holding up to three of their glyphs with an accent badge counting them. The current guide step's quests grow 1.3× inside an accent ring (a turn-in glows too); with "dim others" on, the rest recede to 60%; the glow belongs to the guide's target and a focused turn-in alone. Clamped to the minimap's rim, a mark keeps its medallion and glyph, a pointer on its side toward the target; spawn areas are soft discs at 32%. A guide step's spawn regions cover every place its mobs or objects spawn: each region the stretch a goal's camps share (up to 700 yards across), a 20% fill inside a 70% outline 1.5px wide, so it reads at world map scale and never hides under a pin; the arrow's goal's in the arrow's colour on the world map and the minimap (cut at the minimap's rim), a region of only its other places at 60%; the step's other goals' in place at 60% (35% for other places), on the world map only, so the minimap stays about where the arrow leads. The arrow turns toward its target in its far colour (`arrow`: the accent unless the player picked their own, `nav.arrowColor`) and shifts to its near colour (`arrowNear`: success unless `nav.arrowNearColor`) over the last 250 yards, then becomes a pulsing ring in the near colour; the waypoint's map pin and the travel route's stops wear the far colour. Its distance and ETA are outlined text with an 80% shade shadow; text in a chosen colour uses its legible form (`arrowText`, `arrowNearText`: lifted toward the text colour until it reads at 4.5:1, as `Theme.Legible` does), the arrow itself keeps the colour as picked. The arrow is always movable: drag it anywhere.

The marks' sizes above are their own; the maps draw them at the size of the game's own marks and let them grow as they zoom in. Zoomed out, the world map draws a mark at 0.7 of its size (a 16px mark's 22px medallion at 15.4, beside the game's 16px POI icons), growing to 0.9 fully zoomed in (the game's grow 1.2×); the minimap at its widest zoom, the default, draws it at 0.7 too (a 14px mark's medallion at 14, as the game's blips), growing to its full size at the closest zoom. No medallion passes 28px on the world map or 24 on the minimap, and a mark takes the mouse over its medallion and at least 20px (14 on the minimap), so a small one stays easy to hover and click.

The minimap's marks follow Appearance › Arrow › Map icons › Minimap icon size (50% to 150%, 100% by default; their 24px cap scales with it). The game draws the player's own arrow inside the minimap, beneath anything an addon puts there, so a mark can't slip under it; instead a mark fades the more of the arrow it covers (the arrow taken as an 18px disc at the centre), down to 30% when one lies inside the other, and is whole again once it is clear. You always see where you stand, and the mark you stand on still shows through.

Where the game gives no position (the Deeprun Tram), the arrow never vanishes: on a ride it keeps the leg's glyph and caption, otherwise its dial gives way to "No position here" in textDim over the label, and it points again the moment a position returns.

On a Hearthstone or teleport leg a travel button sits 6px under the arrow's foot: the quest buttons' 36px tile (panel ground, inset icon, hairline turning accent on hover, the game's cooldown sweep), with no label because the arrow's caption already says what it does. Right-clicking the arrow or the tile opens the menu: "Skip this leg" on a Hearthstone, teleport, flight, ride or portal (the rest of the trip is planned without it), "Mark this leg done" on a walk or a lift, and, while the arrow is on a point of the player's own (a map click, "Guide me to the entrance", "Show me"), "Back to the guide", which lets that point go; the journey panel's header carries the same as an x. There is no compass strip: the arrow is the one bearing instrument, and a second one along the top of the screen would only repeat it.

### Quest Reward Marks
On the game's own reward panel (the quest giver's detail and reward pages and the quest log), Polestar marks the choices on their item icons and never over their names, with no words. Every choice that is an upgrade for the player's spec carries the up arrow (`qol-upgrade`, success) in the icon's top-left corner, where the client puts its own bag upgrade arrow: a 20px badge whose tip lands on the icon's corner. The reward to take, the one auto-pick would choose, is framed: a 2px accent frame just outside the icon, clear of the client's quality border, on a 1px shade keyline so it holds on the parchment and on dark skins. The one that sells for most takes the coin (`qol-coin`, accent) in the icon's top-right corner, beside any upgrade arrow; when no choice is an upgrade it is also the one framed. Both badges are glyphs on a 70% shade rim drawn into the texture, so they read on any icon. The percentage is on the tooltip, never the panel ("+12% upgrade · Head").

### Bag Upgrade Arrows
The same up arrow (`qol-upgrade`, success, 20px) marks every item in the bags that is an upgrade for the player's spec: in the game's bags in the item's top-left corner, where the client puts its own bag upgrade arrow, under the bag search's shade so a search dims it with the icon; in Baganator as a top-left corner widget, placed by Baganator beside its own. Only the arrow, no words or percentage: the tooltip says by how much.

### The Route Planner
A page in a desktop browser (`node tools/polestar.js planner`) that plays a guide's route on the game's map for guide authors, and edits it in place. It is the addon's world laid flat: the same grounds, accent, subject colours, Inter weights, hairlines and glyph family, every colour a CSS custom property named after its Theme token (`--panelAlt` is `panelAlt`), which the map renderer reads once as it starts. It offers no scheme, accent or font choice: Dusk, Polestar gold and Inter. Every string carries the game's 1px text shadow, numbers are tabular, and nothing it shows from the game ships.
- **Top bar:** 56px on the window ground under the starlit band at 1:1, cropped to the bar. The 28px emblem in the accent and "Planner" in Title, a hairline divider, Library (ghost), the pack in Body textDim, a chevron and the guide in Title, undo and redo; at the right Playback and Edit as 28px filter segments, the character (its class and race icons, name, side and start level on a 32px shade well), the connection dot (6px, success or danger), Changes (ghost) and Compile, the page's one primary.
- **Steps pane:** a legend of the time split, then each guide's header (56px on the window ground, pinned to the top of the list while its steps scroll: the title in Heading with its level range on an accent chip, its time and level span in Small textMuted, the next guide at the right in textDim). Each step is a row: its start time (Number textMuted, 46px), its number (Number textMuted; the accent when selected), the title in Body, and its time (Number textDim; warning when it rests on an estimate) over a 40×2px bar split into travel (npc), combat (danger), interact (place) and wait (textMuted). Under it one 20px Label line per goal at a 60px indent: its icon, the verb in textDim, the name in its subject colour; a skipped goal is struck through at 60%; then "N more" and a kill summary in Small textMuted. Selected: the selection wash and the 2px accent bar at the left. A step that does not apply to the character fades to 45%; diagnostics show as a warning glyph and a count, in danger when one is an error.
- **Icons:** two families (see The Two Families Rule). Glyphs are CSS masks painted in the current colour. Game icons are square in a 1px hairline frame on the inset well, read from the author's own client and cached locally, never committed or shipped (THIRD_PARTY.md), as zone paintings are.
- **Character sheet:** the level in Hero with the XP in Number textDim, a 2px accent XP bar, fact rows (32px, the label in textDim at the left, the value at the right, a hairline under each; a place in its place colour), then collapsible sections under 44px Heading rows with a chevron: the quest log (quest names in quest gold with the "!" or "?" icon, objectives in textMuted, "Ready" in success; a quest that changed flashes the accent wash once), quest items (item lilac, the count in Number) and flight paths.
- **Step editor:** the right pane in Edit. Step fields are 40px rows: a 64px label column in Label textDim, borderless inputs with a hairline under them; focus puts the shade well under the field and lights its hairline in the accent at 80%. Goals are cards on the control ground with a hairline: a 36px head (the goal's icon at 18px, the verb as a quiet dropdown, its source line, small icon buttons to locate, move, insert and delete), fields in a 72px label column, and the goal's source line in the system monospace on the inset well, the one place the page shows code. A selected card's border is the accent at 80%, a card with an error the danger colour. Diagnostics are rows of a status glyph, the line number and the message.
- **Map:** the centre pane, edge to edge on the sea (the art's own filler, else the sidebar ground). Its controls float over it: a 44px head row on a scrim fade (70% to nothing) whose dropdowns and ghost buttons sit on the scrim at 55%; a zoom stack of 30px buttons on the raised ground at 94% with a hairline; a 36px activity banner of the same make, centred 16px above the foot, saying in one line what is happening now with its icon and the one action that fits it; the route legend at the bottom left.
- **Route lines:** walking is a solid line: the current leg 4.5px in the accent over a shade casing, past legs 2.5px in textDim at 40%, the legs ahead 2px in textDim at 50%, dashed 6 on and 5 off. Flights are short dashes in spell cyan (4 on, 5 off), boats long dashes in NPC sky (18 on, 6 off), each brighter on the current leg. The search between spawns inside a kill or collect area is thinner and fainter still: it is not a leg of the route. Teleports draw no line.
- **Pins:** a 24px scrim disc holding the goal's game icon (a square icon in a circle mask, a cut-out client mark whole) or the verb's glyph in its subject colour. The current goal's pin grows 1.3× (31px) inside a 2px accent ring on a 2.5px scrim rim at 85%, so it holds on light terrain, with the Starlight glow (the accent at 50%); done goals recede to 60% and lose most of their colour. Kill and collect areas are discs in the subject colour (32% fill, 55% edge), spawn points 6px dots in it, go-to and explore radii a dashed accent ring at 80%. The character is the Polestar arrow, 40px in the accent over its glow, turned to its heading.
- **Map labels:** the current goal's name in a pill (the raised ground, a hairline, Label text). Zone names in Caption, upper case and letter-spaced 0.12em, on the text-on-art shadow; continents 13px at 0.2em in textDim. That lettering belongs to the map and never labels a heading. Labels are placed greedily, the current one first, and never cover a pin, another label or the map's controls; one that fits nowhere is left out.
- **Handles (Edit):** each located goal is a 15px disc in its subject colour with a 2px ink edge (18px with an accent edge under the cursor; hollow, on the scrim at 55%, where the place is implied rather than written), dragged to move it; a radius shows as an ink ring at 80% that drags too, in the accent under the cursor. A drag writes the .guide file.
- **Transport bar:** 56px on the footer ground: play (a 32px button on the control ground, its glyph in the accent), previous and next step, the clock (Number, the total in textMuted), the scrubber, the speed (a 72px dropdown) and the route's totals in Small textMuted, the estimated steps in warning. The scrubber is a 40px hit area over a 2px track wash with an accent fill and a 12px thumb in text that grows 1.15× under the cursor; 1×6px ticks mark guide bounds (hairline) and level-ups (quest gold at 45%); its tooltip is Small on the raised ground with a hairline.
- **Windows over the page:** the library (the guide menu: a 380px list on the sidebar ground beside the guide's details under a 216px zone painting), the Changes drawer (400px, from the right) and toasts (the raised ground, a status glyph) cast the window shadow and come in over 180ms; the library dims the page behind it with the scrim at 55%. Popovers and menus lift by tone and hairline only, as in the addon.

### Polestar Client
The desktop app (`apps/client`, Tauri and Svelte) that installs Polestar's addons and shares the Recorder's data (on by default, one click stops it). It is the addon's world on the desktop: Dusk grounds, Polestar gold, Inter, the hairline grid, the starlit band; every colour a CSS custom property named after its Theme token. It is read at a desk, not over the game, so it may be a little more expressive than an in-game window, always inside these rules.
- **Window:** one fixed size, 880×600, the size the design is laid out for: not resizable, not maximizable. On a screen whose work area is smaller (a 1366×768 laptop at 125% or 150% scaling) it opens as large as fits, 24px clear of the edges, and the pages' narrow layouts (one column below 560px of body) take over. On Linux and Windows the window has no system frame: the starlit sky runs to the top edge, a 32px strip across the top drags the window, and the window's own controls sit at its right, minimize and close (44×32 each, 10px glyphs in 1.1 strokes, textDim, the hover wash; close turns danger with an onAccent glyph and sends the window to the tray). A 1px ink edge at 12% stands in for the system frame. On macOS the system keeps its traffic lights over the sidebar (an overlay title bar) and the lockup moves down to make room. The app icon is the brand avatar on a rounded night tile; the tray icon the bare emblem.
- **Shell:** a 216px sidebar on the sidebar ground (a faint sky wash over its top 180px), a hairline, then the main column. The main column has one starlit band behind every page (it stays while pages change); each page's head sits on it: the title in Hero at 32/32, the subtitle in Note 6px under it (two lines at most), actions at its right, a status glyph in the gutter where the page has one. Page bodies scroll on the 32 edge and stop at 880px wide; two-column rows fold to one column below 560px of body.
- **Sidebar:** the lockup (the 36px emblem in its glow, the wordmark 1:1 cropped to its ink, "Client" under it in tracked caps, textDim), then Addons, Community and Activity, the Recording heading, Status and What we send; Settings, the status light and the version at the foot. The active row wears the selection wash with its 2px accent bar; a count of waiting updates (Polestar's addons and community packs together) sits in an accent badge on Addons; a warning dot marks Status when it needs the player.
- **Status light:** one small light for the recording status: success with a slow breathing ring when sharing turns on (three breaths, then the light rests), the accent with a turning arc while sending, still and in warning when something needs the player, hollow in textMuted when sharing is off. It leads the Status page's title and the sidebar's foot ("Sharing on", "Uploads paused", "Can't reach the server").
- **Addons:** rows, not a table, under "Installed" and "Not installed" section heads with their counts: a 40px inset tile with the product's mark, the name in 14/600, the blurb in Small textMuted, then the versions ("0.2.6 → 0.2.7", the arrow in the accent), the release's age and "What's new"; at the right one action (Install, Update, or the "Up to date" chip) and ⋯ for Repair and Uninstall. Check for updates and Update all (the page's one primary) sit at the head.
- **Community:** the Addons page's rows for players' guide packs, under "Installed" and "Available": the 40px inset tile with the flag glyph, the title in 14/600 (an "Official" accent chip when the site marks it), "by <author>" in Small textMuted, then the versions, the download size, "What's new" (the notes drawer, its footer opening the pack's page) and "Homepage"; at the right Install, Update or "Up to date", and ⋯ for the pack's page and Remove (armed). A pack the game can't take keeps its button, disabled, and says why in one warning line under the versions. The meta line names the site; a search field (the search glyph in the well) filters by title and author. Without a pinned key for the site the page is one empty state saying community packs aren't available yet. A `polestar://install` link opens the confirm sheet over the page: centred, 460px, a 96px band head with the tile and the pack's title, "by <author>", a hairline, Version and Download facts, the folders it will create as monospace wells, one line on what is checked, and Cancel (quiet, focused) and Install (the primary) in the footer strip; while installing the footer shows the phase over the 2px progress line. A link that can't be used gets the same sheet with the info glyph in warning and only Close.
- **Action feedback:** every action answers. Check for updates turns its glyph until the check ends (at least 650ms, so it is seen). An install, update or repair shows its real phase at the row's right (Downloading 42%, Checking, Installing) over a 2px progress line along the row's foot: an accent fill scaled to the bytes received, or a sweeping segment while the length is unknown; when it lands, an "Updated" chip with its check pops in and settles back to "Up to date". An uninstalled row travels from Installed to Not installed. Copy swaps to a check and "Copied"; toggles slide; a consequential action arms ("Click again…") for three seconds. What happened away from the control (an install finishing, a save) is said in a toast at the foot of the main column: the raised ground, a hairline, the window shadow, a status glyph; it rises in, holds while hovered, and leaves the way it came.
- **Setup:** the first run, over a 176px band with the 56px emblem slowly brightening and dimming: "Looking for the game on this PC…" while the first scan runs, then the installs found as radio cards (the client's name, its folder, the game version and accounts), or the locate action when none was found. A folder chosen before that no longer works is said first, with why, and the installs that were found are still offered. Continue (primary) appears once an install is chosen; Skip is quiet.
- **Over every page:** a Client update waiting sits in the title strip over the main column (over the whole window during setup), centred and clear of the window controls: a 26px bar on the panel ground under the accent wash with an accent hairline, the star glyph in the accent, "A new Polestar Client is ready" in 12/500, "What's new" as a link and **Update to <version>** as a small primary, which turns to "Updating…" with its spinner and, if it fails, says why in warning with Try again. It takes no room from the page, waits for the intro to hand over, and goes when the Client is the newest; Settings > About keeps the same button. The sharing notice, once while sharing is on, stands at the foot of the main column under the toasts, made like them (the panel ground, a hairline, the window shadow): the record glyph in success, a 13/600 title, two short Note paragraphs (the links in the accent), and Got it (small primary) with Stop sharing beside it; it stays until one is pressed.
- **Faults:** the window is never blank. A page that fails shows "This page hit a problem" with the details and Try again, the rest of the app still working; anything that stops the whole window replaces it with a plain page saying so, its details selectable, and Reload; a backend that has not answered in 10 seconds says that.
- **The intro:** the window opens on the intro's first frame (the night ground, drawn by the page's own markup and the window's background colour, so there is never a blank frame; the window is shown only once that frame exists, or after 4 seconds whatever happens). The night sky resolves from black, eighty stars fade in in four waves, the guiding star ignites (the emblem at 96px turning in from 14° as it grows, its bright core flaring, a gold bloom swelling and settling), the Little Dipper's stars appear and its lines draw from the bowl along the handle toward it, and the 22px-cap wordmark with "Client" in tracked caps settles 26px under it. Then the hand-off: the star glides to its place in the app (the sidebar's emblem, or Setup's) and lands on it exactly, while the night lifts off the app. It plays in full (about 5.5s: the story in 3.5s, then a calm hold on the finished sky, the bloom breathing, before the hand-off) on every launch and every time the window comes back from the tray, while "Play the full intro every launch" is on (Settings > General, on by default); the window, coming back, shows on the intro's first frame, never on the app first. Off, the first launch of each version still plays it in full, later launches a short version (the same story in 0.9s, the hand-off at 1.2s or as soon as the app has its first state, whichever is later), and a window back from the tray none. A click or any key skips to the hand-off; a launch into the tray plays nothing. Its mode and timings go to the log. While the app is not ready the star waits, its bloom breathing.

### Gamepad
Ported from Ding! by Yendi (@moust4ki). With a gamepad, the window that holds it marks one widget as focused: the mouse's hover wash, held, under a 2px accent ring at 90% just inside the widget's edges (the focus the One Accent Rule names), on setting rows, buttons, list rows and goal lines alike. Buttons are chips (`G.Glyph`): a 20px circle for a face button (Xbox's letter in Caption, PlayStation's shape drawn in the glyph family: cross, circle, square, triangle) and for a D-pad direction (the chevron), a 20px capsule 7px each side for the rest ("LB", "RT", "Ctrl"), "+" in Small textDim between the buttons of a combination; the chip wash, the name in text, never the accent. The hint bar sits 8px under the window, on the panel ground with a hairline: chip, 6px, the action in Small textDim, 16px to the next, wrapping to the window's width (300 at least) rather than leaving one out. It lists only what no button on screen shows: the D-pad, A, X and Y on the focused widget, LB / RB; B sits as a chip 4px left of the window's close button instead. A binding row carries its key as chips at the right edge, "Not bound" in Small textMuted, "Press a button…" in the accent while it waits, who else has a key in danger. Without a gamepad none of it shows, and the words speak of the mouse and the keyboard.

### Motion
Three durations: 120ms for shells opening, menus, page changes, toggles and chrome appearing; 180ms for content changing in place and the route choice opening; 200ms for progress fills and the combat fade. A strong (quartic) ease-out for anything entering or answering the player, and a small back-out pop for a check landing. Options pages fade in without moving; the next person slides up 6px as it fades in; the rare alert settles 18px from above. Reduced motion snaps every movement (offset, size, scale, width) and keeps fades at 60% of their length. Nothing runs per frame unless something is moving.

A settings search result's jump lights its row where the page lands: the accent wash at 16% fades in over 120ms, holds 1.1s (0.5s with reduced motion) and fades out over 200ms; nothing runs once it is gone.

The Client (`apps/client/src/lib/motion.ts`, the `--ease`, `--easeMove` and duration tokens in `app.css`) moves only transform and opacity, on three curves: `cubic-bezier(0.23, 1, 0.32, 1)` for anything entering or answering, `cubic-bezier(0.77, 0, 0.175, 1)` for a mark gliding across the screen, a small back-out for a check landing. Its durations are 120, 180 and 240ms, and nothing a player waits on runs past 300ms. It never animates a filter, a shadow, a clip, a mask or a size (on WebKitGTK each repaints every frame): a glow that breathes is a static gradient whose opacity changes, a row's details appear rather than unfold. On Linux the window draws through WebKitGTK's DMA-BUF renderer (on the GPU) unless the driver is known to fail with it (`src-tauri/src/render.rs`); Ctrl+Shift+F (or Settings > About) shows the frame rate and the renderer in use.
- **Pages:** the band stays; only the incoming page moves, rising 10px from the side of the sidebar it was picked on (a page further down rises from below, one further up from above) as it fades in over 200ms. The old page is gone at once, so two full pages never composite together, and a click mid-change simply starts the next. While a page changes, the band's twinkle and the status light hold still. The band's stars drift 48px per page down the sidebar over 900ms on their own layer, slower than the page: the sky turns a little as you move.
- **Marks that glide:** the sidebar's selection (its wash and bar together), the active tab's underline and the selected segment move to their new place over 240–280ms on the moving curve; they appear in place the first time.
- **Lists:** rows that arrive with a page rise 4–6px and fade in, 25–30ms apart, at most eight steps, starting once the page has landed (180ms); later changes do not replay it. Fact grids do not stagger. Rows that change list cross-fade between their places and the rest close up (FLIP).
- **Living states:** the status light breathes three times (2.8s each) when sharing turns on or the window comes back into sight, and turns while sending; sixteen brighter stars in the band twinkle twice on 3–7 second cycles (opacity only) when the window opens or comes back into sight. Then they rest: a page left open draws nothing. The only loops are work in progress (the turning arc, spinners, a sweeping progress line); `tests/client-still.test.js` holds that list. Everything pauses while a page changes and stops under reduced motion.
- **Out of sight** (`apps/client/src/lib/still.ts`): minimized, closed to the tray, or unfocused for 20 seconds, every animation holds still where it is and the "4 min ago" clock stops; back in sight, it carries on. A companion window beside the game never spends the GPU on a window nobody sees.
- **Starlight in the Client:** besides the guiding marks, the marks of position and progress (the sidebar's selection bar, the active tab's underline, a progress fill, the status light) carry a faint glow of their own colour. Panels, buttons, cards and text still never glow.
- **The intro's motion:** the star's flight is 640ms on the moving curve; everything else enters on the strong ease-out, the sky and stars on a gentler dawn curve (`cubic-bezier(0.4, 0, 0.2, 1)`). Every layer is drawn once and moved by transform and opacity on the compositor (the stars are four layers, the bloom a gradient); the constellation's lines are the one stroke animation, over a small area. The frame-rate overlay reports the last intro's frame rate, worst frame and dropped frames; `POLESTAR_FRAME_METER=1` shows the overlay from launch.
- **Reduced motion:** every movement becomes a short fade (80–140ms), the loops stop, a sweeping progress line holds still at half strength; the intro is a still frame that crossfades to the app.

### Named Rules
**The Selection Bar Rule.** A 2px accent bar at an edge marks the one selected or current thing: the active rail section and sidebar row (left edge), the active tab (underline), the selected list row, the goal or person the arrow points at. It is never decoration.

**The Two Families Rule.** On the planner page, controls and verbs wear the authored glyphs and things wear the game's own icons: a goal shows the icon of what it is about (the quest marker, the item, the spell, the class), the character its class and race. Where the game has no icon for it (a kill, a place) or the icon is missing, the verb's glyph stands in, in the subject colour; a game icon never marks a control.

## Do's and Don'ts

### Do:
- **Do** paint every colour through a Theme token (`W.Color`, `W.Painter`, `Theme.Skin`, `Theme.Band`) so schemes, accents and brightness repaint live.
- **Do** keep the accent for action and position (primary buttons, toggles that are on, the 2px selection bar, the active tab, the current goal, focused fields, progress fills) and for the one chip that decides a choice.
- **Do** colour a thing's name by its kind (npc, quest, item, place…) and leave verbs and counters in text.
- **Do** lift any colour from outside the palette with `Theme.Legible` before it carries text.
- **Do** colour a line on the game's tooltip with `Theme.TipColor`, never the palette colour as it is.
- **Do** lay every new section on the shell grid: the 112 band, the 152 hairline, the 24 and 32 edges, state glyphs in the gutter.
- **Do** build settings as label-left, control-right halves of 36px rows in a section card (its title, on/off and Reset in a 36px header), controls in fixed columns, the help in the tooltip, related settings inline or behind the cog, right-click to reset.
- **Do** draw new icons into the glyph family (24-unit grid, 2.25 stroke, white at 32px, tinted at runtime) and new art in code at power-of-two sizes.
- **Do** show the emblem watermark (2.8% ink) only behind an empty state.
- **Do** nudge a pressed button's label or an icon button's glyph down 1px, open popups from their trigger with a 120ms fade and a 4px drop, and honour reduced motion.

### Don't:
- **Don't** ship a light scheme: transparent mode and the arrow put text on the game world, and the band has no daylight form.
- **Don't** fall back to the stock addon look: settings in bordered grey boxes with the caption on the border, a description under every label, one-row sections, or eyebrow labels above headings; a section is a card on the panel ground with its heading and a hairline.
- **Don't** write a colour literal; plain white that leaves a texture at its own colours (the game's icons, the pin frame) is the only exception.
- **Don't** put the accent on counters, names or decoration, and don't use the accent bar as a stripe on cards, callouts or banners.
- **Don't** set text below 11px, or in Cinzel.
- **Don't** stretch the starfield band; crop it at 1:1.
- **Don't** give panels, menus, cards or chips a drop shadow or a glow; only windows cast a shadow, and only the guiding marks glow.
- **Don't** show a tab row for a single tab unless it holds a filter or a status line, or a footer bar without actions.
- **Don't** stand Unicode characters or emoji in for icons, and don't ship third-party art; Discord's mark beside the link to the Polestar Discord is the one exception, as Discord publishes it.
- **Don't** apply EllesmereUI's frame art; read only its accent, panel colour and font through its skinning API.
