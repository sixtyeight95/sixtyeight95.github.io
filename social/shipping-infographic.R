# Infographic: holiday shipping deadlines + return windows (shipping-infographic.png, 1080 x 1350)
# Run from this folder:  source("shipping-infographic.R")
source("../R/fred.R")
source("../R/shipping_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}
day <- function(d) sub(" 0", " ", format(d, "%a, %b %d"))
speed_col <- c(slowest = brand$mint, medium = brand$amber, fastest = brand$red)

agg_png("shipping-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("LAST DAYS TO SHIP\nFOR CHRISTMAS", 0.5, 0.92, 24, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.862, 0.862), gp = gpar(col = brand$amber, lwd = 4))
txt("Send-by dates for delivery by Christmas (lower 48 states)", 0.5, 0.835, 10.5, brand$mint)

s <- ship[order(ship$date), ]
for (i in seq_len(nrow(s))) {
  y <- 0.77 - (i - 1) * 0.055
  grid.circle(x = 0.09, y = y, r = 0.012, gp = gpar(fill = speed_col[s$speed[i]], col = NA))
  txt(day(s$date[i]), 0.13, y, 13, brand$white, "bold", just = "left")
  txt(paste0(s$carrier[i], " ", s$service[i]), 0.42, y, 11, brand$white, just = "left")
}
leg <- c("cheapest", "pricier", "most expensive"); lx <- c(0.25, 0.45, 0.63)
grid.circle(x = lx, y = 0.44, r = 0.007, gp = gpar(fill = c(brand$mint, brand$amber, brand$red), col = NA))
for (i in 1:3) txt(leg[i], lx[i] + 0.02, 0.44, 9.5, brand$muted, just = "left")
txt("The longer you wait, the more you pay. Mail early to save.", 0.5, 0.405, 10.5, brand$amber, "bold")

grid.rect(x = 0.5, y = 0.265, width = 0.88, height = 0.2, gp = gpar(fill = brand$band, col = NA))
txt("HOW LONG YOU HAVE TO RETURN IT", 0.5, 0.345, 11.5, brand$amber, "bold")
for (i in seq_len(nrow(returns))) {
  y <- 0.3 - (i - 1) * 0.04
  txt(returns$store[i], 0.12, y, 12, brand$white, "bold", just = "left")
  txt(paste0("bought ", returns$bought[i]), 0.32, y, 10, brand$muted, just = "left")
  txt(returns$return_by[i], 0.9, y, 12, brand$mint, "bold", just = "right")
}
txt("Target's extended windows cover electronics and some other items. Policies as reported; check before you buy.", 0.5, 0.18, 8.5, brand$muted)

txt("Tip: ask for a gift receipt, and watch for return or restocking fees.", 0.5, 0.135, 10, brand$white)

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: USPS; UPS & FedEx dates as reported by news outlets; retailer policies as reported (Nov 2026)", 0.5, 0.012, 7, brand$muted)
dev.off(); message("Saved shipping-infographic.png")
