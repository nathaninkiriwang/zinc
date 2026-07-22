# {zinctheme}

Zinc for ggplot2: complete themes on the three modes, quiet geom defaults,
and three scale families.

```r
remotes::install_github("nathaninkiriwang/zinc", subdir = "r")

library(zinctheme)
zinc_plots("night")       # session-wide: theme + geom defaults + scales
zinc_plots("noon")        # the light mode
zinc_plots("midnight")    # the super-contrast mode
zinc_plots("off")         # restore ggplot2 defaults

# or per plot, canvas + type only:
ggplot(mpg, aes(displ, hwy)) + geom_point() + theme_zinc()
```

Scales: `scale_*_zinc()` (discrete, lightness-stepped: the system is strictly
monochrome, so identity is carried by lightness alone), `scale_*_zinc_c()`
(sequential grey toward the strong ink), `scale_*_zinc_div()` (diverging gold
to neutral to ink). `zinc_ink` exports the raw token list.
