\name{theme_zinc}
\alias{theme_zinc}
\alias{theme_zinc_noon}
\alias{theme_zinc_midnight}
\title{Zinc themes for ggplot2}
\usage{
theme_zinc(base_size = 12, base_family = "Dank Mono")

theme_zinc_noon(base_size = 12, base_family = "Dank Mono")

theme_zinc_midnight(base_size = 12, base_family = "Dank Mono")
}
\arguments{
\item{base_size}{Base font size in points.}

\item{base_family}{Base font family. Defaults to Dank Mono; any installed
monospaced or text face works.}
}
\value{A ggplot2 theme object.}
\description{
Complete themes on the three modes: \code{theme_zinc()} sets the smoked Night
ground for screens and slides, \code{theme_zinc_noon()} sets the grey Cloud
ground for manuscripts and printing, and \code{theme_zinc_midnight()} sets
the super-contrast Pitch ground for when a plot must punch. All three carry a
full type hierarchy, hairline-only grid, top-left legends and boxless
left-aligned facet strips.
}
\details{
Adding a theme to a single plot styles canvas and type only. For strong-ink
geom defaults and the Zinc scale families as session defaults, use
\code{\link{zinc_plots}}.
}
\examples{
library(ggplot2)
ggplot(mpg, aes(displ, hwy)) + geom_point() + theme_zinc()
}
