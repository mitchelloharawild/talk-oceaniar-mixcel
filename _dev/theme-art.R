# Slide artwork for the oceaniar theme, redrawn from the OceaniaR hex
# (StatSocAus/oceaniar-2026, hex/src.R): the breaking wave and Southern Cross.
# Run from the repository root: Rscript _dev/theme-art.R

out_dir <- "_extensions/oceaniar/img"
wave <- "#2EC4B6"; deep <- "#0F4A6E"

fmt <- function(v) sub("\\.?0+$", "", sprintf("%.2f", v))
svg <- function(file, w, h, body, attr = "") {
  writeLines(sprintf(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %s %s"%s>%s</svg>',
    w, h, attr, body
  ), file.path(out_dir, file))
}

# ---- Southern Cross ----------------------------------------------------------

# Positions from the hex, as a unit square (y down)
crux <- data.frame(
  x = c(1 / 2, 1 / 2 - 1 / 4, 1 / 2 + 2 / 9, 1 / 2 + 1 / 10, 1 / 2),
  y = c(1 / 6, 1 / 2 - 1 / 16, 1 / 2 - 31 / 240, 1 / 2 + 1 / 24, 5 / 6),
  r = c(1, 1, 1, 0, 1) / 14 + c(0, 0, 0, 1, 0) / 24
)
star <- function(cx, cy, r, inner = 4 / 9, n = 5) {
  a <- -pi / 2 + (0:(2 * n - 1)) * pi / n
  rr <- rep(c(r, r * inner), n)
  paste0("M", paste(fmt(cx + rr * cos(a)), fmt(cy + rr * sin(a)), collapse = " "), "Z")
}
cross <- function(file, col) {
  s <- 300; size <- 1.15
  x <- (crux$x - 0.14) * s; y <- (crux$y - 0.07) * s
  d <- paste(mapply(star, x, y, crux$r * s * size), collapse = " ")
  svg(file, 210, 260, sprintf('<path fill="%s" d="%s"/>', col, d))
}
cross("cross.svg", "#FFFFFF")
cross("cross-teal.svg", wave)

# ---- Breaking wave -----------------------------------------------------------

# A strip 1600 wide along the bottom of a slide. The curl is the hex's path,
# scaled by k so its crest reaches the top, and running just off the right edge;
# a low swell leads into it from the left.
wave_art <- function(file, k) {
  h <- round(k * 350 / 3.3)
  x0 <- 1660 - 200 * k
  px <- function(x) fmt(x0 + k * x)
  py <- function(y) fmt(h - k * (190 - y))
  curve <- function(...) {
    v <- c(...); i <- seq(1, length(v), 2)
    paste0("C", paste(px(v[i]), py(v[i + 1]), collapse = " "))
  }
  crest <- paste(
    curve(30, 132, 45, 92, 88, 88), curve(124, 85, 146, 108, 140, 128),
    curve(136, 141, 120, 142, 116, 132), curve(113, 124, 120, 117, 128, 120),
    curve(124, 106, 108, 101, 94, 106), curve(70, 115, 66, 150, 104, 156),
    curve(140, 162, 168, 140, 200, 140)
  )
  # the swell, drawn for k = 3.3 and stretched to meet the curl
  at <- function(x, y) paste(fmt(x * x0 / 1000), fmt(y * h / 350))
  curl <- paste0(
    "M0 ", h, " L0 ", fmt(195 * h / 350),
    " C", at(230, 150), " ", at(430, 235), " ", at(660, 215),
    " C", at(820, 200), " ", fmt(880 * x0 / 1000), " ", py(132), " ", px(0), " ", py(132),
    " ", crest, " L1600 ", py(140), " L1600 ", h, "Z"
  )
  svg(file, 1600, h, sprintf('<path fill="%s" d="%s"/>', wave, curl),
      ' preserveAspectRatio="xMidYMax meet"')
}
wave_art("wave.svg", 3.3)       # section dividers
wave_art("wave-title.svg", 4.6) # title slide: 1600 x 488

# A quiet swell behind the footer of navy content slides
swell <- function(file, col) {
  d <- "M0 160 L0 62 C200 20 420 20 640 58 C880 100 1080 108 1300 70 C1420 50 1520 40 1600 46 L1600 160Z"
  svg(file, 1600, 160, sprintf('<path fill="%s" d="%s"/>', col, d),
      ' preserveAspectRatio="none"')
}
swell("swell.svg", deep)
