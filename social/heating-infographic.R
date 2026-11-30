# Infographic: what it costs to heat your home this winter (heating-infographic.png, 1080 x 1350)
# Run from this folder:  source("heating-infographic.R")
source("../R/fred.R")
source("../R/heating_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}
usd <- function(x) paste0("$", formatC(round(x), format = "d", big.mark = ","))
sg  <- function(x) paste0(ifelse(x > 0, "+", ""), round(x), "%")

agg_png("heating-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("WHAT IT COSTS TO HEAT\nYOUR HOME THIS WINTER", 0.5, 0.92, 24, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.862, 0.862), gp = gpar(col = brand$amber, lwd = 4))
txt("It depends a LOT on how you heat. One fuel is up 65% in a year.", 0.5, 0.835, 10.5, brand$mint)

cols <- c(brand$mint, brand$amber, brand$red)
who  <- c(paste(share_gas, "of homes"), paste(share_elec, "homes"), paste(share_oil, "homes,\nmostly Northeast"))
for (i in 1:3) {
  y <- 0.735 - (i - 1) * 0.175
  grid.roundrect(0.5, y, width = 0.88, height = 0.155, r = unit(0.015, "npc"), gp = gpar(fill = "#16263D", col = NA))
  txt(toupper(heat$fuel[i]), 0.1, y + 0.045, 14, cols[i], "bold", just = "left")
  txt(who[i], 0.1, y + 0.005, 9, brand$muted, just = "left")
  txt(sg(heat$yoy[i]), 0.1, y - 0.045, 22, if (i == 3) brand$red else brand$white, "bold", just = "left")
  txt("vs. a year ago", 0.27, y - 0.047, 9, brand$muted, just = "left")
  txt(paste0("Cost of ", heat$qty_label[i]), 0.72, y + 0.045, 9.5, brand$muted)
  txt(usd(heat$cost_now[i]), 0.72, y, 26, brand$white, "bold")
  txt(paste0("was ", usd(heat$cost_last[i])), 0.72, y - 0.045, 10, brand$muted)
}

grid.rect(x = 0.5, y = 0.2, width = 0.88, height = 0.15, gp = gpar(fill = brand$band, col = NA))
txt("THE BIGGER PICTURE", 0.5, 0.25, 11.5, brand$amber, "bold")
txt(paste0("Since winter 2019–20: gas ", sg(heat$since_2019[1]), ", electricity ", sg(heat$since_2019[2]),
           ", heating oil ", sg(heat$since_2019[3]), "."), 0.5, 0.215, 10, brand$white, "bold")
txt("Some good news: wholesale natural gas is expected to be cheaper than forecast this\nwinter, and November started mild. A cold January can still change everything.",
    0.5, 0.165, 9, brand$white)

txt("Tip: ask your utility about budget billing, and seal drafts around doors and windows.", 0.5, 0.105, 9.5, brand$mint, "bold")

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: BLS average prices (Sept 2026 vs Sept 2025); EIA; Census. Your rates will vary.", 0.5, 0.012, 7.5, brand$muted)
dev.off(); message("Saved heating-infographic.png")
