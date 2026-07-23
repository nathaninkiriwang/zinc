<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/hero-night.svg?v=1">
  <img alt="Zinc" src="assets/hero-noon.svg?v=1" width="100%">
</picture>

**Zinc** is a monochrome theme family built from one grey ink. There is no accent colour at all: links, focus and selection are carried by the strong ink plus weight, a left rule, or an underline, and hierarchy comes from lightness, italics and weight. Only genuine errors and warnings break the monochrome, with a dried cherry and a slate gold tuned to sit inside the grey rather than shout over it.

- **Zinc Night** (`#131316`) is the dark theme
- **Zinc Noon** (`#D1D6DD`) is the light theme, a gull-slate grey that reads grey-first, never white
- **Zinc Midnight** (`#0C0C0F`) is the super-contrast dark theme, pure white ink on pitch

Night and Noon run deliberately low contrast, a tone-on-tone smoke where nothing glows. Midnight is the exception by design: soft by default, punch on demand.

Every port uses the same colour values. The full list of roles and hexes is in [`design-tokens.md`](design-tokens.md), with a machine-readable copy in [`tokens.json`](tokens.json). If you want to port the palette to another app, that file has everything you need.

## Palette

<img alt="Zinc Night palette" src="assets/palette-night.svg?v=1" width="100%">
<img alt="Zinc Noon palette" src="assets/palette-noon.svg?v=1" width="100%">
<img alt="Zinc Midnight palette" src="assets/palette-midnight.svg?v=1" width="100%">

## Install

### VS Code

```sh
git clone https://github.com/nathaninkiriwang/zinc
cp -r zinc/vscode ~/.vscode/extensions/nathaninkiriwang.zinc-1.0.0
```

Reload, then **Preferences: Color Theme** → *Zinc Night*, *Zinc Noon* or *Zinc Midnight*.

### WezTerm

Copy the schemes from [`wezterm/`](wezterm/) into `~/.config/wezterm/colors/`, then:

```lua
config.color_scheme = "Zinc Night"   -- or "Zinc Noon", "Zinc Midnight"
```

On a wide-gamut (P3) display, use the `(P3)` variants. WezTerm does not colour-manage, and the compensated values keep the terminal matching the other ports. Details in [`wezterm/README.md`](wezterm/README.md).

### RStudio

One line in the R console:

```r
rstudioapi::addTheme("https://raw.githubusercontent.com/nathaninkiriwang/zinc/main/rstudio/zinc-night.rstheme", apply = TRUE)
```

(Swap `night` for `noon` or `midnight` for the other modes.) The themes recolour everything and keep RStudio's stock layout.

### bat

```sh
cp zinc/bat/*.tmTheme "$(bat --config-dir)/themes/"
bat cache --build
bat --theme "Zinc Night" …
```

### ggplot2

```r
remotes::install_github("nathaninkiriwang/zinc", subdir = "r")

library(zinctheme)
zinc_plots("night")         # whole session: theme + geom defaults + scales
# …or per plot:
ggplot(mpg, aes(displ, hwy)) + geom_point() + theme_zinc()
```

Themes for all three modes, quiet geom defaults, and three scale families: a lightness-stepped discrete grey ramp, a sequential ramp towards the strong ink, and a gold to neutral to ink diverging.

### Obsidian

```sh
cp -r zinc/obsidian "$VAULT/.obsidian/themes/Zinc"
```

One theme, both modes: **Settings → Appearance → Themes** → *Zinc*; the base colour scheme picks Night or Noon. A `Zinc Midnight` variant pairing the super-contrast dark with the same light mode ships alongside in [`obsidian/`](obsidian/).

### CiteKick Slides

The three Looks in [`slides/`](slides/) drop into a vault's `slides/looks/` folder and appear in the deck look picker. They follow the same tokens as everything else.

## Screens

| Editor: Zinc Night | Terminal: Zinc Midnight |
| --- | --- |
| ![Editor specimen, Zinc Night](assets/screens/editor-night.svg) | ![Terminal specimen, Zinc Midnight](assets/screens/terminal-midnight.svg) |

| ggplot2: Zinc Night | ggplot2: Zinc Noon |
| --- | --- |
| ![ggplot2, Zinc Night](assets/screens/ggplot-night.png) | ![ggplot2, Zinc Noon](assets/screens/ggplot-noon.png) |

The specimens above are rendered straight from the theme values; a Midnight ggplot render lives in [`assets/screens/`](assets/screens/) as well.

## Fonts

The specimens use [Dank Mono](https://philpl.gumroad.com/l/dank-mono), a commercial face that is **not** included; every port declares graceful fallbacks and the system works with any monospaced font. The identity itself, the wordmark, tile and labels in the banners, is set in [Chivo](https://fonts.google.com/specimen/Chivo) and [Fragment Mono](https://fonts.google.com/specimen/Fragment+Mono), both Open Font License, shipped as outlines in the SVGs.

## Relation to Claret & Chalk

Zinc is the monochrome sibling of [Claret & Chalk](https://github.com/nathaninkiriwang/claret-chalk) and follows the same rules: elevation by shade rather than shadow, rationed semantic colour, one palette across every port. Where Claret keeps a rose accent, Zinc keeps none.

## License

MIT. Fonts are not covered: see above.
