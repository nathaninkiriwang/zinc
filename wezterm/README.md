# Zinc for WezTerm

```sh
mkdir -p ~/.config/wezterm/colors
cp *.toml ~/.config/wezterm/colors/
```

```lua
config.color_scheme = "Zinc Night"        -- dark
-- config.color_scheme = "Zinc Noon"      -- light
-- config.color_scheme = "Zinc Midnight"  -- super-contrast dark
```

## sRGB vs P3

WezTerm does not colour-manage the way Chromium apps do, so the same hex
renders hotter on a wide-gamut display. The plain schemes carry the sRGB
intent values (identical to the VS Code terminal). The `(P3)` schemes are
hue-compensated so that on a Display-P3 screen the terminal *matches* the
other ports. Rule of thumb: Apple laptop or Studio Display → use `(P3)`.

The system collapses ANSI green/blue/magenta into the mode's mid-silver on
purpose: hue variety is deliberately absent. Red and yellow carry the Cherry
smoke status pair, functional but muted.
