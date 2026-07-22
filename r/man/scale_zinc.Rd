\name{scale_colour_zinc}
\alias{scale_colour_zinc}
\alias{scale_color_zinc}
\alias{scale_fill_zinc}
\alias{scale_colour_zinc_c}
\alias{scale_color_zinc_c}
\alias{scale_fill_zinc_c}
\alias{scale_colour_zinc_div}
\alias{scale_color_zinc_div}
\alias{scale_fill_zinc_div}
\title{Zinc scales}
\usage{
scale_colour_zinc(mode = "night", ...)

scale_fill_zinc(mode = "night", ...)

scale_colour_zinc_c(mode = "night", ...)

scale_fill_zinc_c(mode = "night", ...)

scale_colour_zinc_div(mode = "night", ...)

scale_fill_zinc_div(mode = "night", ...)
}
\arguments{
\item{mode}{\code{"night"}, \code{"noon"} or \code{"midnight"}: pick the
ramp built for your ground.}

\item{...}{Passed on to the underlying ggplot2 scale. A \code{guide} argument
overrides the slim default colourbar.}
}
\value{A ggplot2 scale object.}
\description{
Three scale families in one grey ink. Discrete: a lightness-stepped ramp (the
system is strictly monochrome, so identity is carried by lightness alone;
four greys is the ceiling, with the cherry and slate-gold status inks tailing
the pool as last resorts. Facet or fold categories past that). Sequential
(\code{_c}): a three-stop grey ramp toward the strong ink. Diverging
(\code{_div}): gold through a neutral midpoint to the strong ink, for signed
values: polarity is semantic, so it earns the one borrowed hue.
}
