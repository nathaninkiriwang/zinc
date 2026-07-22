# Zinc for ggplot2: one grey ink family, no accent hue.
#
#   + theme_zinc() / + theme_zinc_noon() / + theme_zinc_midnight()
#                                          theme one plot (canvas + type only)
#   zinc_plots("night" | "noon" | "midnight")
#                                          whole session: theme_set + strong-ink
#                                          geom defaults + all default scales
#   zinc_plots("off")                      restore ggplot2 defaults
#
# Scales (also set as session defaults by zinc_plots):
#   scale_colour/fill_zinc()       discrete: lightness-stepped grey ramp
#   scale_colour/fill_zinc_c()     sequential: grey, toward the strong ink
#   scale_colour/fill_zinc_div()   diverging: gold <- neutral -> strong ink
#
# Night and Noon run the Smoke ramp: every ink pulled toward the ground,
# deliberately low contrast, not to be "fixed". Midnight is exempt: a hotter
# ink ramp on Pitch (#0c0c0f), the super-contrast third sky. Status is the
# Cherry smoke pair, dried cherry and slate gold; only they break the mono.
# One grey family, three skies.

zinc_ink <- list(
  night = list(
    ground = "#131316", surface = "#101013", hover = "#1e1e23",
    line = "#1a1a1f", overlay = "#1e1e23",
    ink = "#9b9ba3", strong = "#acacb4", sec = "#727279", mut = "#53535a",
    accent = "#acacb4", accent_hi = "#b9b9c0", deep = "#212126",
    # smoke muted is ~2:1 on the ground; secondary keeps small axis text readable
    axis = "#727279",
    series = c("#acacb4", "#727279", "#53535a", "#44444b"),
    spare = c("#b57678", "#a99c6f"),
    seq = c("#1e1e23", "#53535a", "#acacb4"),
    div = c(low = "#a99c6f", mid = "#44444b", high = "#acacb4"),
    box = "#1e1e23",
    error = "#b57678", warning = "#a99c6f"
  ),
  noon = list(
    ground = "#d1d6dd", surface = "#cbd0d8", hover = "#c8ced6",
    line = "#c1c7d0", overlay = "#c8ced6",
    ink = "#5d6473", strong = "#4e5460", sec = "#7a818e", mut = "#979da9",
    accent = "#4e5460", accent_hi = "#454b57", deep = "#b9c0ca",
    # smoke muted is ~2:1 on Cloud; secondary keeps small axis text readable
    axis = "#7a818e",
    series = c("#4e5460", "#7a818e", "#979da9", "#a8adb7"),
    spare = c("#7e4a4e", "#6f653f"),
    seq = c("#c8ced6", "#979da9", "#4e5460"),
    div = c(low = "#6f653f", mid = "#a8adb7", high = "#4e5460"),
    box = "#c8ced6",
    error = "#7e4a4e", warning = "#6f653f"
  ),
  midnight = list(
    ground = "#0c0c0f", surface = "#060609", hover = "#202025",
    line = "#1c1c21", overlay = "#202025",
    ink = "#f2f2f5", strong = "#ffffff", sec = "#ababb4", mut = "#76767f",
    accent = "#ffffff", accent_hi = "#ffffff", deep = "#2a2a30",
    # muted is ~3.9:1 on pitch; secondary keeps small axis text readable
    axis = "#ababb4",
    series = c("#ffffff", "#ababb4", "#76767f", "#5a5a63"),
    spare = c("#b57678", "#a99c6f"),
    seq = c("#202025", "#76767f", "#ffffff"),
    div = c(low = "#a99c6f", mid = "#5a5a63", high = "#ffffff"),
    box = "#202025",
    error = "#b57678", warning = "#a99c6f"
  )
)
# The series ramps are lightness-stepped by necessity: the theme is strictly
# monochrome, so identity is carried by lightness alone. Four greys is the
# ceiling; the cherry and slate-gold status inks tail the pool as last resorts.
# Past length(series) categories, facet or fold into "other".
# The diverging pair leans on the rationed gold: polarity is semantic, so it
# earns the one borrowed hue (strong ink = high/positive, gold = low/negative).

zinc_theme <- function(mode = "night", base_size = 12, base_family = "Dank Mono") {
  k <- zinc_ink[[mode]]
  half <- base_size / 2
  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      # canvas
      plot.background   = ggplot2::element_rect(fill = k$ground, colour = NA),
      panel.background  = ggplot2::element_rect(fill = k$ground, colour = NA),
      plot.margin       = ggplot2::margin(half * 1.6, half * 1.8, half * 1.2, half * 1.6),
      # grid: hairline majors only, everything else earns its ink
      panel.grid.major  = ggplot2::element_line(colour = k$line, linewidth = 0.3),
      panel.grid.minor  = ggplot2::element_blank(),
      axis.ticks        = ggplot2::element_blank(),
      # type hierarchy
      text              = ggplot2::element_text(colour = k$sec, family = base_family),
      plot.title        = ggplot2::element_text(colour = k$strong, face = "bold",
                                                size = ggplot2::rel(1.25), lineheight = 1.15,
                                                margin = ggplot2::margin(b = half * 0.8)),
      plot.subtitle     = ggplot2::element_text(colour = k$mut, size = ggplot2::rel(0.95),
                                                lineheight = 1.25,
                                                margin = ggplot2::margin(b = half * 1.6)),
      plot.caption      = ggplot2::element_text(colour = k$mut, size = ggplot2::rel(0.75),
                                                hjust = 0, lineheight = 1.3,
                                                margin = ggplot2::margin(t = half * 1.6)),
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      axis.title        = ggplot2::element_text(colour = k$sec, size = ggplot2::rel(0.9)),
      axis.title.x      = ggplot2::element_text(margin = ggplot2::margin(t = half)),
      axis.title.y      = ggplot2::element_text(margin = ggplot2::margin(r = half)),
      axis.text         = ggplot2::element_text(colour = k$axis, size = ggplot2::rel(0.85)),
      # legend: top-left, quiet, close to the title block
      legend.position   = "top",
      legend.justification = "left",
      legend.margin     = ggplot2::margin(t = 0, b = half),
      legend.title      = ggplot2::element_text(colour = k$mut, size = ggplot2::rel(0.85)),
      legend.text       = ggplot2::element_text(colour = k$sec, size = ggplot2::rel(0.85)),
      legend.key        = ggplot2::element_blank(),
      legend.background = ggplot2::element_blank(),
      legend.key.size   = grid::unit(base_size, "pt"),
      legend.ticks      = ggplot2::element_blank(),
      # facets: left-aligned editorial strips, no boxes
      strip.text        = ggplot2::element_text(colour = k$sec, face = "bold",
                                                size = ggplot2::rel(0.9), hjust = 0,
                                                margin = ggplot2::margin(t = half * 0.4, b = half * 0.8)),
      strip.background  = ggplot2::element_blank(),
      panel.spacing     = grid::unit(base_size * 1.2, "pt")
    )
}

theme_zinc          <- function(...) zinc_theme("night", ...)
theme_zinc_noon     <- function(...) zinc_theme("noon", ...)
theme_zinc_midnight <- function(...) zinc_theme("midnight", ...)

zinc_pal <- function(mode = "night") {
  k <- zinc_ink[[mode]]
  function(n) {
    if (n > length(k$series))
      warning("the ", mode, " ramp has ", length(k$series),
              " greys; beyond that it borrows the cherry and slate-gold inks. ",
              "Facet or fold categories into \"other\" instead.", call. = FALSE)
    rep_len(c(k$series, k$spare), n)
  }
}

scale_colour_zinc <- function(mode = "night", ...)
  ggplot2::discrete_scale("colour", palette = zinc_pal(mode), ...)
scale_color_zinc <- scale_colour_zinc
scale_fill_zinc <- function(mode = "night", ...)
  ggplot2::discrete_scale("fill", palette = zinc_pal(mode), ...)

# slim, long colourbar so horizontal tick labels never collide
zinc_bar <- function()
  ggplot2::guide_colourbar(theme = ggplot2::theme(
    legend.key.width  = grid::unit(140, "pt"),
    legend.key.height = grid::unit(7, "pt")))

# ggplot2's default-scale machinery passes guide = "colourbar" explicitly,
# which would override our default; swap the bare string for the slim bar
fix_bar <- function(guide)
  if (identical(guide, "colourbar") || identical(guide, "colorbar")) zinc_bar() else guide

# sequential: grey, toward the strong ink (dim -> bright in night and midnight, light -> dark in noon)
scale_colour_zinc_c <- function(mode = "night", ..., guide = zinc_bar())
  ggplot2::scale_colour_gradientn(colours = zinc_ink[[mode]]$seq, guide = fix_bar(guide), ...)
scale_color_zinc_c <- scale_colour_zinc_c
scale_fill_zinc_c <- function(mode = "night", ..., guide = zinc_bar())
  ggplot2::scale_fill_gradientn(colours = zinc_ink[[mode]]$seq, guide = fix_bar(guide), ...)

# diverging: gold <- neutral -> strong ink (midpoint defaults to 0)
scale_colour_zinc_div <- function(mode = "night", ..., guide = zinc_bar()) {
  d <- zinc_ink[[mode]]$div
  ggplot2::scale_colour_gradient2(low = d[["low"]], mid = d[["mid"]], high = d[["high"]],
                                  guide = fix_bar(guide), ...)
}
scale_color_zinc_div <- scale_colour_zinc_div
scale_fill_zinc_div <- function(mode = "night", ..., guide = zinc_bar()) {
  d <- zinc_ink[[mode]]$div
  ggplot2::scale_fill_gradient2(low = d[["low"]], mid = d[["mid"]], high = d[["high"]],
                                guide = fix_bar(guide), ...)
}

zinc_plots <- function(mode = c("night", "noon", "midnight", "off"), base_size = 12,
                       base_family = "Dank Mono") {
  mode <- match.arg(mode)
  # macOS quartz devices resolve families via quartzFonts, not install names
  if (Sys.info()[["sysname"]] == "Darwin" && capabilities("aqua"))
    try(grDevices::quartzFonts(`Dank Mono` = grDevices::quartzFont(
      c("DankMono-Regular", "DankMono-Bold", "DankMono-Italic", "DankMono-Italic"))),
      silent = TRUE)
  if (mode == "off") {
    ggplot2::theme_set(ggplot2::theme_grey())
    if (exists("reset_geom_defaults", where = asNamespace("ggplot2")))
      ggplot2::reset_geom_defaults()
    options(ggplot2.discrete.colour = NULL, ggplot2.discrete.fill = NULL,
            ggplot2.continuous.colour = NULL, ggplot2.continuous.fill = NULL)
    return(invisible(mode))
  }
  k <- zinc_ink[[mode]]
  ggplot2::theme_set(zinc_theme(mode, base_size = base_size, base_family = base_family))

  upd <- function(geom, ...)
    try(ggplot2::update_geom_defaults(geom, list(...)), silent = TRUE)

  # marks: thin, strong-ink-first; fills separated by a ground hairline
  upd("point",      colour = k$accent, size = 2)
  upd("jitter",     colour = k$accent, size = 1.6)
  upd("line",       colour = k$accent, linewidth = 0.6)
  upd("path",       colour = k$accent, linewidth = 0.6)
  upd("step",       colour = k$accent, linewidth = 0.6)
  upd("col",        fill = k$accent, colour = k$ground, linewidth = 0.3)
  upd("bar",        fill = k$accent, colour = k$ground, linewidth = 0.3)
  upd("area",       fill = k$accent, colour = NA, alpha = 0.9)
  upd("density",    colour = k$accent, linewidth = 0.6, fill = k$accent, alpha = 0.15)
  upd("boxplot",    colour = k$accent, fill = k$box, linewidth = 0.5)
  upd("violin",     colour = k$accent, fill = k$box, linewidth = 0.5)
  upd("smooth",     colour = k$accent, fill = k$overlay, linewidth = 0.7)
  upd("ribbon",     fill = k$overlay, colour = NA)
  upd("tile",       colour = NA)
  upd("rug",        colour = k$mut)
  for (g in c("pointrange", "errorbar", "errorbarh", "linerange", "crossbar", "segment"))
    upd(g, colour = k$accent)
  # reference lines recede
  for (g in c("hline", "vline", "abline"))
    upd(g, colour = k$mut, linewidth = 0.35)
  # annotations speak in the ink, in the mono
  upd("text",  colour = k$ink, family = base_family, size = 3.1)
  upd("label", colour = k$ink, fill = k$surface, family = base_family, size = 3.1)

  options(
    ggplot2.discrete.colour   = function(...) scale_colour_zinc(mode, ...),
    ggplot2.discrete.fill     = function(...) scale_fill_zinc(mode, ...),
    ggplot2.continuous.colour = function(...) scale_colour_zinc_c(mode, ...),
    ggplot2.continuous.fill   = function(...) scale_fill_zinc_c(mode, ...)
  )
  invisible(mode)
}
