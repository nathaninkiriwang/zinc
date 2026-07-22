# Zinc — Design Tokens

Portable design-system spec for the *Zinc* theme, the monochrome grey sibling
of *Claret & Chalk* (`~/dev/claret-chalk`). Hand this file to a build agent as
the single source of truth for an app's colours.

**Philosophy — one metal, three skies, smoked.** The whole system is one
zinc-grey ink family. **Zinc Night** grounds at `#131316` and **Zinc Noon** at
`#D1D6DD` (Cloud); both run the **Smoke** ramp: every element pulled towards
the ground for a tone-on-tone, all-grey filling (Night body 6.7:1, Noon body
4.0:1, deliberately low — do not "fix" it). **Zinc Midnight** grounds at
`#0C0C0F` (Pitch) and is the exception: the super-contrast sky, ink ramp
topping at pure `#FFFFFF` (body 17.4:1). Soft by default, punch on demand.
Noon's channel geometry keeps the "gull" tonality: green five above red, blue
twelve above, in every ground-side tint.

There is **no accent hue at all**. Links, primary actions, focus and selection
are carried by the strong ink plus form: weight, a 2px left rule, an
underline. Never a filled pill. Only error and warning break monochrome, and
only for genuine status: the **Cherry smoke** pair, dried cherry and slate
gold, chroma-matched to the fog so status surfaces without shouting.
Midnight inherits the night-side pair (slightly louder there, which suits it).

Values below are **sRGB intent** (use these for app/web UI). WezTerm ships
P3-compensated variants (bottom of file) for the terminal only.

Decision history: noon ground was `#70707A` (superseded same day). The
high-contrast Night/Noon ramps and the Claret rust/gold status pair were
superseded by Smoke + Cherry smoke on 2026-07-22. Night's ground was `#18181B`
until later that day, when it dropped to `#131316` (the "Middle" rung of the
darker-night ladder) with the fog held at 6.7:1; the old ground survives as
Noon's opposite number in history only.

---

## Roles → colours

| Role | Night (`#131316`) | Noon (`#D1D6DD`) | Midnight (`#0C0C0F`) | Notes |
|---|---|---|---|---|
| `bg` (app ground) | `#131316` | `#D1D6DD` | `#0C0C0F` | primary background / editor canvas |
| `surface` (panels, sidebars) | `#101013` | `#CBD0D8` | `#060609` | one step below the ground |
| `surface-raised` (cards) | `#16161A` | `#D7DBE1` | `#131316` | one step above the ground |
| `surface-input` (fields, inset) | `#101013` | `#DBDFE4` | `#060609` | dark modes inset; noon lifts inputs |
| `overlay` (selection/hover wash) | `#1E1E23` | `#C8CED6` | `#202025` | active list row, resting button fill |
| `text` (body) | `#9B9BA3` | `#5D6473` | `#F2F2F5` | night 6.7:1, noon 4.0:1, midnight 17.4:1 |
| `text-strong` (headings, emphasis) | `#ACACB4` | `#4E5460` | `#FFFFFF` | also the "accent": links, active state |
| `text-secondary` | `#727279` | `#7A818E` | `#ABABB4` | UI foreground, secondary labels |
| `text-muted` | `#53535A` | `#979DA9` | `#76767F` | comments, captions; smoke muted whispers ~2.5:1 by design |
| `text-disabled` | `#44444B` | `#A8ADB7` | `#5A5A63` | disabled / placeholder |
| `border` | `#1A1A1F` | `#C1C7D0` | `#1C1C21` | dividers, input underlines, guides |
| `border-strong` (focus) | `#7F7F87` | `#868D99` | `#9A9AA3` | focus ring, active underline |
| **`accent`** (mono) | `#ACACB4` | `#4E5460` | `#FFFFFF` | = `text-strong`; no hue, ever |
| `accent-hover` | `#B9B9C0` | `#454B57` | `#FFFFFF` | hover state of accent text |
| `accent-active` (pressed fill) | `#212126` | `#B9C0CA` | `#2A2A30` | pressed-state FILL only; active-link TEXT uses `accent-hover` |
| `on-accent` (text on strong fill) | `#131316` | `#E5E8EC` | `#0C0C0F` | inverted chip/badge text |
| `error` (cherry) | `#B57678` | `#7E4A4E` | `#B57678` | genuine errors only |
| `warning` (slate gold) | `#A99C6F` | `#6F653F` | `#A99C6F` | genuine warnings only |
| `info` / `success` | `#ACACB4` | `#4E5460` | `#FFFFFF` | **= accent** (no separate hue) |

**Primary button** — night: bg `#1E1E23`, hover `#212126`, text `#ACACB4`.
Noon: bg `#C8CED6`, hover `#C1C7D0`, text `#4E5460`.
Midnight: bg `#202025`, hover `#26262B`, text `#FFFFFF`.
**Secondary button** — night: bg `#101013`, text `#727279`. Noon: bg `#CBD0D8`,
text `#7A818E`. Midnight: bg `#060609`, text `#ABABB4`.
Buttons are flat, radius ≤ 2px, never pill-shaped. Selected/active state is a
2px left rule in `accent` over an `overlay` wash. Inputs are underline-only
(`border` at rest, `border-strong` on focus), not boxed.

---

## CSS custom properties (drop-in)

Noon is the light preference; `prefers-color-scheme: dark` and an explicit
`:root[data-theme="dark"]` toggle both switch to Night.

```css
:root {
  /* Zinc Noon — Smoke on Cloud */
  --bg:             #D1D6DD;
  --surface:        #CBD0D8;
  --surface-raised: #D7DBE1;
  --surface-input:  #DBDFE4;
  --overlay:        #C8CED6;
  --text:           #5D6473;
  --text-strong:    #4E5460;
  --text-secondary: #7A818E;
  --text-muted:     #979DA9;
  --text-disabled:  #A8ADB7;
  --border:         #C1C7D0;
  --border-strong:  #868D99;
  --accent:         #4E5460;
  --accent-hover:   #454B57;
  --accent-active:  #B9C0CA;
  --on-accent:      #E5E8EC;
  --error:          #7E4A4E;
  --warning:        #6F653F;
  --info:           #4E5460;
}

:root[data-theme="dark"],
:root[data-theme="night"] {
  /* Zinc Night — Smoke */
  --bg:             #131316;
  --surface:        #101013;
  --surface-raised: #16161A;
  --surface-input:  #101013;
  --overlay:        #1E1E23;
  --text:           #9B9BA3;
  --text-strong:    #ACACB4;
  --text-secondary: #727279;
  --text-muted:     #53535A;
  --text-disabled:  #44444B;
  --border:         #1A1A1F;
  --border-strong:  #7F7F87;
  --accent:         #ACACB4;
  --accent-hover:   #B9B9C0;
  --accent-active:  #212126;
  --on-accent:      #131316;
  --error:          #B57678;
  --warning:        #A99C6F;
  --info:           #ACACB4;
}

:root[data-theme="midnight"] {
  /* Zinc Midnight — super-contrast pitch (NOT smoked) */
  --bg:             #0C0C0F;
  --surface:        #060609;
  --surface-raised: #131316;
  --surface-input:  #060609;
  --overlay:        #202025;
  --text:           #F2F2F5;
  --text-strong:    #FFFFFF;
  --text-secondary: #ABABB4;
  --text-muted:     #76767F;
  --text-disabled:  #5A5A63;
  --border:         #1C1C21;
  --border-strong:  #9A9AA3;
  --accent:         #FFFFFF;
  --accent-hover:   #FFFFFF;
  --accent-active:  #2A2A30;
  --on-accent:      #0C0C0F;
  --error:          #B57678;
  --warning:        #A99C6F;
  --info:           #FFFFFF;
}

@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]):not([data-theme="noon"]):not([data-theme="midnight"]) {
    --bg:#131316; --surface:#101013; --surface-raised:#16161A; --surface-input:#101013;
    --overlay:#1E1E23; --text:#9B9BA3; --text-strong:#ACACB4; --text-secondary:#727279;
    --text-muted:#53535A; --text-disabled:#44444B; --border:#1A1A1F; --border-strong:#7F7F87;
    --accent:#ACACB4; --accent-hover:#B9B9C0; --accent-active:#212126; --on-accent:#131316;
    --error:#B57678; --warning:#A99C6F; --info:#ACACB4;
  }
}
```

---

## Machine-readable tokens

```json
{
  "core": { "night": "#131316", "noon": "#D1D6DD", "midnight": "#0C0C0F", "accent": "none — monochrome" },
  "night": {
    "bg": "#131316", "surface": "#101013", "surfaceRaised": "#16161A", "surfaceInput": "#101013",
    "overlay": "#1E1E23", "text": "#9B9BA3", "textStrong": "#ACACB4", "textSecondary": "#727279",
    "textMuted": "#53535A", "textDisabled": "#44444B",
    "border": "#1A1A1F", "borderStrong": "#7F7F87",
    "accent": "#ACACB4", "accentHover": "#B9B9C0", "accentActive": "#212126", "onAccent": "#131316",
    "error": "#B57678", "warning": "#A99C6F", "info": "#ACACB4"
  },
  "noon": {
    "bg": "#D1D6DD", "surface": "#CBD0D8", "surfaceRaised": "#D7DBE1", "surfaceInput": "#DBDFE4",
    "overlay": "#C8CED6", "text": "#5D6473", "textStrong": "#4E5460", "textSecondary": "#7A818E",
    "textMuted": "#979DA9", "textDisabled": "#A8ADB7",
    "border": "#C1C7D0", "borderStrong": "#868D99",
    "accent": "#4E5460", "accentHover": "#454B57", "accentActive": "#B9C0CA", "onAccent": "#E5E8EC",
    "error": "#7E4A4E", "warning": "#6F653F", "info": "#4E5460"
  },
  "midnight": {
    "bg": "#0C0C0F", "surface": "#060609", "surfaceRaised": "#131316", "surfaceInput": "#060609",
    "overlay": "#202025", "text": "#F2F2F5", "textStrong": "#FFFFFF", "textSecondary": "#ABABB4",
    "textMuted": "#76767F", "textDisabled": "#5A5A63",
    "border": "#1C1C21", "borderStrong": "#9A9AA3",
    "accent": "#FFFFFF", "accentHover": "#FFFFFF", "accentActive": "#2A2A30", "onAccent": "#0C0C0F",
    "error": "#B57678", "warning": "#A99C6F", "info": "#FFFFFF"
  }
}
```

---

## Usage rules for a build agent

1. **One ink family.** Every background and text colour is a zinc grey from the
   tables above. Do not introduce blue, green, teal, purple, or any hue.
2. **No accent colour.** Links, focus, selection, "info/success" all use
   `--accent` (the strong ink) plus form: weight, a 2px left rule, an
   underline. Never a filled pill, never a coloured badge.
3. **Semantic hues are rationed.** `--error` and `--warning` appear only for
   real status, never decoration. Cherry smoke is tuned to surface from the
   fog, not shout over it; pair with weight when it must carry alone.
4. **Elevation by shade, not shadow.** `surface → bg → surface-raised →
   overlay`. Shadows near-transparent or absent.
5. **Respect the Smoke contract.** Night and Noon are deliberately low
   contrast: Night body 6.7:1, Noon body 4.0:1, muted near 2.5:1. That is the
   look. Do not whiten inks or grounds to "fix" it; when a task needs punch,
   switch to Midnight, which is exempt from Smoke.
6. **Syntax highlighting is shade + weight + slant.** Keywords/functions:
   `text-strong` semibold. Strings/operators: `text-secondary`. Comments:
   `text-muted` italic. Errors underlined in `error`, never re-hued.

---

## Terminal ANSI mapping (sRGB intent)

Monochrome collapse: green/blue/magenta fold into the mode's mid-silver step,
cyan into body text (noon: a mid tone), white into the strong ink. Red and
yellow carry the Cherry smoke pair.

| Slot | Night | Night bright | Noon | Noon bright | Midnight | Midnight bright |
|---|---|---|---|---|---|---|
| black | `#53535A` | `#68686F` | `#B4BAC4` | `#9BA1AC` | `#76767F` | `#8F8F98` |
| red | `#B57678` | `#C28A8C` | `#7E4A4E` | `#6B3E42` | `#B57678` | `#C28A8C` |
| green | `#87878F` | `#97979F` | `#6B7280` | `#565D6B` | `#CDCDD4` | `#DEDEE4` |
| yellow | `#A99C6F` | `#B8AC80` | `#6F653F` | `#5C5434` | `#A99C6F` | `#B8AC80` |
| blue | `#87878F` | `#97979F` | `#6B7280` | `#565D6B` | `#CDCDD4` | `#DEDEE4` |
| magenta | `#87878F` | `#97979F` | `#6B7280` | `#565D6B` | `#CDCDD4` | `#DEDEE4` |
| cyan | `#9B9BA3` | `#ACACB4` | `#666D7B` | `#5D6473` | `#F2F2F5` | `#FAFAFA` |
| white | `#ACACB4` | `#B9B9C0` | `#5D6473` | `#4E5460` | `#FAFAFA` | `#FFFFFF` |

## WezTerm variants (Display-P3-compensated — terminal only, not app UI)

Same verified sRGB→XYZ→Display-P3 transform as Claret's shipped values.
Tables live in `~/.wezterm.lua` as `zinc_night` / `zinc_noon` /
`zinc_midnight` (Night and Noon carry Smoke; Midnight keeps its ramp with the
cherry red/yellow slots).

**Night (Smoke):** fg `#9b9ba2`, bg `#131316`, cursor `#acacb3`, selection `#1e1e23`.
ANSI: `#535359 #ac7979 #87878e #a79c74 #87878e #87878e #9b9ba2 #acacb3`.
Brights: `#68686e #ba8c8d #97979e #b6ac85 #97979e #97979e #acacb3 #b9b9bf`.

**Noon (Smoke):** fg `#5e6472`, bg `#d2d6dc`, cursor `#4f545f`, selection `#c9ced5`.
ANSI: `#b5bac3 #774c4f #6c727f #6d6544 #6c727f #6c727f #676d7a #5e6472`.
Brights: `#9ca1ab #654043 #575d6a #5b5438 #575d6a #575d6a #5e6472 #4f545f`.

**Midnight:** fg `#f2f2f5`, bg `#0c0c0f`, cursor `#ffffff`, selection `#202025`.
ANSI: `#76767e #ac7979 #cdcdd3 #a79c74 #cdcdd3 #cdcdd3 #f2f2f5 #fafafa`.
Brights: `#8f8f97 #ba8c8d #dedee3 #b6ac85 #dedee3 #dedee3 #fafafa #ffffff`.

---

## Ports (Smoke + Cherry smoke regeneration, 2026-07-22)

- [x] Spec (this file)
- [x] WezTerm — `zinc_night` / `zinc_noon` smoked, `zinc_midnight` cherry slots
- [x] VS Code — `~/.vscode/extensions/nathan.zinc-1.0.0`, three themes
- [x] RStudio — three rsthemes in `~/.config/rstudio/themes/`
- [x] bat — three tmThemes, cache rebuilt
- [x] Obsidian — two vault themes: "Zinc" (Night Smoke + Noon Smoke) and
      "Zinc Midnight" (Midnight + Noon Smoke)
- [x] ggplot2 — `theme_zinc()` / `_noon()` / `_midnight()` on the new ramps
- [x] CiteKick Slides — Looks `zinc-night` / `zinc-noon` smoked;
      `zinc-midnight` untouched. Dark looks: bar = the mode's text ink,
      `--ck-logo: dark`. Caveat: user Looks resolve fonts from local installs.

Naming: theme **Zinc**, modes **Night / Noon / Midnight**, ramp **Smoke**,
status pair **Cherry smoke**. Ground names Cloud (`#D1D6DD`) and Pitch
(`#0C0C0F`) name the values.
