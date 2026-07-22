# Zinc for CiteKick Slides

Three Looks: `zinc-night`, `zinc-noon` and `zinc-midnight`, on the same tokens
as every other port.

Drop the CSS files into a vault's `slides/looks/` folder and they appear in
the deck look picker. The dark Looks run the top bar in the mode's text ink
and switch the logo to its dark variant.

One caveat: user Looks resolve fonts from local installs (the CK faces are
embedded only in the built-in Looks), so the stacks fall back gracefully if
Roca, Instrument Sans or Dank Mono are not installed.
