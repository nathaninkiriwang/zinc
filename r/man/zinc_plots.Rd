\name{zinc_plots}
\alias{zinc_plots}
\alias{zinc_ink}
\title{Session-wide Zinc plotting}
\usage{
zinc_plots(mode = c("night", "noon", "midnight", "off"), base_size = 12,
  base_family = "Dank Mono")

zinc_ink
}
\arguments{
\item{mode}{\code{"night"} (dark), \code{"noon"} (light), \code{"midnight"}
(super-contrast dark), or \code{"off"} to restore ggplot2 defaults.}

\item{base_size}{Base font size passed to the theme.}

\item{base_family}{Base font family passed to the theme and annotations.}
}
\value{The selected mode, invisibly.}
\description{
Opt a whole session into the system: sets the theme, gives unmapped geoms the
strong ink (with fills separated by a ground hairline), sets annotation
defaults, and installs the discrete, sequential and diverging Zinc scales as
ggplot2's session defaults. \code{zinc_ink} is the token list the system
draws from, exported for direct use.
}
\examples{
library(zinctheme)
zinc_plots("noon")
library(ggplot2)
ggplot(mpg, aes(class, fill = drv)) + geom_bar()
zinc_plots("off")
}
