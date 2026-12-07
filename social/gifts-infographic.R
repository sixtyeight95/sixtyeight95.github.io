# Infographic: holiday gift spending (gifts-infographic.png, 1080 x 1350)
# Run from this folder:  source("gifts-infographic.R")
source("../R/fred.R")
source("../R/gift_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}
usd <- function(x) paste0("$", formatC(round(x), format = "d", big.mark = ","))

agg_png("gifts-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("HOW MUCH IS EVERYONE\nSPENDING ON GIFTS?", 0.5, 0.92, 24, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.862, 0.862), gp = gpar(col = brand$amber, lwd = 4))
txt("What Americans say they plan to spend this holiday season", 0.5, 0.835, 10.5, brand$mint)

txt(usd(gallup_avg), 0.5, 0.755, 52, brand$amber, "bold")
txt("average planned gift spending per adult", 0.5, 0.695, 11, brand$white, "bold")
txt(paste0("About the same as the last two years. But prices are up ~", cpi_yoy, "%, so it buys a bit less."), 0.5, 0.665, 9.8, brand$muted)

# Distribution bars
b <- gallup_buckets
for (i in seq_len(nrow(b))) {
  y <- 0.6 - (i - 1) * 0.048
  txt(b$bucket[i], 0.08, y, 10.5, brand$white, just = "left")
  w <- b$share[i] / 100 * 0.9
  grid.rect(x = 0.42, y = y, width = w, height = 0.03, just = "left", gp = gpar(fill = brand$teal, col = NA))
  txt(paste0(b$share[i], "%"), 0.43 + w, y, 11, brand$white, "bold", just = "left")
}

grid.rect(x = 0.5, y = 0.31, width = 0.88, height = 0.17, gp = gpar(fill = brand$band, col = NA))
tiles <- tribble(~x, ~value, ~label, ~col,
  0.2, usd(self_gift), "the average shopper\nplans to spend on\ngifts for THEMSELVES", brand$mint,
  0.5, paste0(experience_share["2026"], "%"), "plan to give an\nexperience (up from\n39% in 2024)", brand$amber,
  0.8, "$1 trillion+", "holiday sales forecast,\na first (partly from\nhigher prices)", brand$amber)
for (i in 1:3) {
  txt(tiles$value[i], tiles$x[i], 0.345, 20, tiles$col[i], "bold")
  txt(tiles$label[i], tiles$x[i], 0.275, 9, brand$white)
}

txt(paste0("Households: ", usd(deloitte_goods), " on gifts & goods (+", deloitte_goods_chg, "%), ", usd(deloitte_activ),
           " on outings & travel (", deloitte_activ_chg, "%)."), 0.5, 0.18, 9.8, brand$white)
txt("Surveys measure different things: Gallup = one adult's gifts; Deloitte = a whole household.", 0.5, 0.145, 8.8, brand$muted)

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: Gallup (Nov 2026); Deloitte 2026 holiday survey; NRF; BLS", 0.5, 0.012, 7.5, brand$muted)
dev.off(); message("Saved gifts-infographic.png")
