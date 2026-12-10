# ---------------------------------------------------------------------------
# "News style" design (test design B, Dec 2026): built to stop the scroll.
#   - a real-world object as the main picture (here: a gas station price sign)
#   - a red "JUST IN" bar so it reads as fresh news
#   - one giant number, max 3 short lines of text
#   - dark, high-contrast background that changes accent color with the story
# ---------------------------------------------------------------------------
library(grid)

news <- list(
  bg_top = "#1B1F27", bg_bottom = "#05070A",
  red    = "#E63946", yellow = "#FFD23F", green = "#2ECC71",
  white  = "#FFFFFF", grey = "#AAB2BF", sign = "#111111", sign_edge = "#3A3F47"
)

ntxt <- function(label, x, y, size, color = news$white, face = "bold", just = "center", alpha = 1, font = brand$font) {
  if (alpha <= 0) return(invisible())
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = font, fontsize = size, col = color, fontface = face, alpha = alpha, lineheight = 0.95))
}

news_background <- function() {
  grid.newpage()
  grid.rect(gp = gpar(col = NA, fill = linearGradient(c(news$bg_top, news$bg_bottom),
                                                       x1 = 0.5, y1 = 1, x2 = 0.5, y2 = 0)))
}

# Red "JUST IN" bar across the top. y = center of the bar, h = its height.
just_in_bar <- function(topic, y = 0.955, h = 0.06, size = 16, alpha = 1) {
  grid.rect(y = y, height = h, gp = gpar(fill = news$red, col = NA, alpha = alpha))
  ntxt(paste0("JUST IN  |  ", topic), 0.5, y, size, news$white, alpha = alpha)
}

# A gas station price sign. Center (x, y), width w, height h (page fractions).
price_sign <- function(x, y, w, h, price, label = "REGULAR", digit_size = 120, alpha = 1, glow = news$yellow,
                       label_size = digit_size * 0.22) {
  if (alpha <= 0) return(invisible())
  # pole
  grid.rect(x = x, y = y - h / 2, width = w * 0.06, height = h * 0.2, just = "top",
            gp = gpar(fill = news$sign_edge, col = NA, alpha = alpha))
  # board
  grid.roundrect(x = x, y = y, width = w, height = h, r = unit(0.03, "snpc"),
                 gp = gpar(fill = news$sign, col = news$sign_edge, lwd = 6, alpha = alpha))
  # label strip
  grid.rect(x = x, y = y + h * 0.34, width = w * 0.92, height = h * 0.2,
            gp = gpar(fill = news$white, col = NA, alpha = alpha))
  ntxt(label, x, y + h * 0.34, label_size, news$sign, alpha = alpha)
  ntxt(price, x, y - h * 0.1, digit_size, glow, alpha = alpha)
}

# Rounded "sticker" with text, e.g. "DOWN $1.04 SINCE MAY"
sticker <- function(label, x, y, w, h, fill = news$green, color = news$white, size = 16, alpha = 1, angle = 0) {
  if (alpha <= 0) return(invisible())
  pushViewport(viewport(x = x, y = y, width = w, height = h, angle = angle))
  grid.roundrect(r = unit(0.25, "snpc"), gp = gpar(fill = fill, col = NA, alpha = alpha))
  ntxt(label, 0.5, 0.5, size, color, alpha = alpha)
  popViewport()
}

news_footer <- function(source_line, y = 0.035) {
  ntxt("SixtyEight95", 0.06, y + 0.012, 14, news$white, just = "left")
  ntxt("Real numbers on what life costs", 0.94, y + 0.012, 10, news$grey, "plain", just = "right")
  ntxt(source_line, 0.5, y - 0.02, 7.5, news$grey, "plain")
}

# ---------------------------------------------------------------------------
# Photo-led design (Dec 2026, the version the user liked): a real photo behind everything,
# shadowed text, a red pill for the deadline, and a rubber-stamp hook.
# ---------------------------------------------------------------------------
stxt <- function(label, x, y, size, color = news$white, face = "bold", just = "center", alpha = 1) {
  if (alpha <= 0) return(invisible())
  off <- 0.0025
  ntxt(label, x + off, y - off * 0.56, size, "#000000", face, just, alpha * 0.7)
  ntxt(label, x, y, size, color, face, just, alpha)
}
pill <- function(label, x, y, w, h, fill, size, alpha = 1, color = news$white) {
  if (alpha <= 0) return(invisible())
  grid.roundrect(x, y, w, h, r = unit(0.5, "snpc"), gp = gpar(fill = fill, col = NA, alpha = alpha))
  ntxt(label, x, y, size, color, alpha = alpha)
}
stamp <- function(label, x, y, scale, alpha, angle = -10, w = 0.74, h = 0.1, size = 64) {
  if (alpha <= 0) return(invisible())
  pushViewport(viewport(x, y, width = w * scale, height = h * scale, angle = angle))
  grid.roundrect(width = 0.98, height = 0.92, r = unit(0.08, "snpc"),
                 gp = gpar(fill = "#05070A99", col = news$red, lwd = 9 * scale, alpha = alpha))
  ntxt(label, 0.5, 0.5, size * scale, news$red, alpha = alpha)
  popViewport()
}
# Photo background with a slow push-in; `dark` = overlay strength (0-1)
photo_bg <- function(photo, t, seconds, dark) {
  grid.newpage()
  z <- 1 + 0.12 * min(t, seconds) / seconds
  grid.raster(photo, x = 0.5, y = 0.5 + 0.03 * (z - 1), width = z, height = z, interpolate = TRUE)
  grid.rect(gp = gpar(fill = "#05070A", col = NA, alpha = dark))
  grid.rect(y = 0, height = 0.55, just = "bottom",
            gp = gpar(col = NA, fill = linearGradient(c("#05070AF2", "#05070A00"), x1 = 0.5, y1 = 0, x2 = 0.5, y2 = 1)))
  grid.rect(y = 1, height = 0.25, just = "top",
            gp = gpar(col = NA, fill = linearGradient(c("#05070AB0", "#05070A00"), x1 = 0.5, y1 = 1, x2 = 0.5, y2 = 0)))
}
