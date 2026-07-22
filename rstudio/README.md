# Zinc for RStudio

Standard themes: full recolour of editor, chrome, menus, autocomplete, data
grids and scrollbars, with RStudio's stock layout intact.

```r
rstudioapi::addTheme("https://raw.githubusercontent.com/nathaninkiriwang/zinc/main/rstudio/zinc-night.rstheme", apply = TRUE)
rstudioapi::addTheme("https://raw.githubusercontent.com/nathaninkiriwang/zinc/main/rstudio/zinc-noon.rstheme")
rstudioapi::addTheme("https://raw.githubusercontent.com/nathaninkiriwang/zinc/main/rstudio/zinc-midnight.rstheme")
```

Or copy the `.rstheme` files into `~/.config/rstudio/themes/` and pick them in
**Tools → Global Options → Appearance**.

Want RStudio reduced to four quiet panels of type, with a frameless window, no
toolbars and no scrollbars? That treatment lives in the Claret & Chalk repo's
[`rstudio/extras/`](https://github.com/nathaninkiriwang/claret-chalk/tree/main/rstudio/extras),
and its app-bundle patch works with any rstheme, these included: read its
README first.
