# Infographic: real vs. fake Christmas tree (tree-infographic.png, 1080 x 1350)
# Run from this folder:  source("tree-infographic.R")
source("../R/fred.R")
source("../R/tree_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}
pine <- "#3FA66B"

agg_png("tree-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("REAL TREE OR FAKE TREE?", 0.5, 0.93, 25, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.895, 0.895), gp = gpar(col = brand$amber, lwd = 4))
txt("The great holiday debate, settled (mostly) with data. 🎄", 0.5, 0.865, 11, brand$mint)

# cost
txt("WHICH IS CHEAPER?", 0.5, 0.815, 12, brand$amber, "bold")
txt(paste0("Real trees start around $", real_tree_price, " this year. A fake one pays for itself after:"), 0.5, 0.785, 10, brand$white)
for (i in 1:3) {
  x <- c(0.2, 0.5, 0.8)[i]
  grid.roundrect(x, 0.705, width = 0.26, height = 0.11, r = unit(0.015, "npc"), gp = gpar(fill = "#16263D", col = NA))
  txt(paste0("$", breakeven$price[i], " fake tree"), x, 0.735, 10, brand$muted)
  txt(paste0(formatC(breakeven$years[i], format = "f", digits = 1), " years"), x, 0.695, 22, brand$white, "bold")
}
txt(paste0("Real tree prices are holding steady. Fake tree prices are up ", fake_price_increase, " in two years."), 0.5, 0.63, 9.5, brand$muted)

# environment
txt("WHICH IS GREENER?", 0.5, 0.575, 12, brand$amber, "bold")
txt(paste0("Keep a fake tree at least ", lca_breakeven_yrs, " years and it comes out ahead."), 0.5, 0.535, 13, brand$white, "bold")
txt(paste0("That's from a life-cycle study paid for by the artificial tree industry, so take it with a\n",
           "grain of salt. The same study says a fake tree is used about ", avg_fake_life_yrs, " years on average."), 0.5, 0.495, 9, brand$muted)

# real tree facts
grid.rect(x = 0.5, y = 0.355, width = 0.88, height = 0.17, gp = gpar(fill = brand$band, col = NA))
txt("IN DEFENSE OF THE REAL TREE", 0.5, 0.42, 11.5, pine, "bold")
facts <- tribble(~x, ~value, ~label,
  0.2, paste0(real_sold_m, "M"), "real trees sold\nevery year",
  0.5, format(farms, big.mark = ","), "Christmas tree farms\nin the U.S.",
  0.8, seedlings_per_tree, "seedlings planted for\nevery tree cut")
for (i in 1:3) {
  txt(facts$value[i], facts$x[i], 0.375, 20, brand$white, "bold")
  txt(facts$label[i], facts$x[i], 0.32, 9, brand$muted)
}

txt("WHAT AMERICA PICKS", 0.5, 0.235, 12, brand$amber, "bold")
txt(paste0(share_artificial, "%"), 0.5, 0.185, 32, brand$white, "bold")
txt("of homes with a tree will put up an artificial one this year", 0.5, 0.14, 10, brand$muted)
txt("The verdict: buy fake and keep it for years, or buy real and recycle it. Both are fine. 🎄", 0.5, 0.105, 9.5, brand$mint, "bold")

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: ACTA & Ipsos (2026); ACTA life-cycle study (2018); National Christmas Tree Assn.; ABC News", 0.5, 0.012, 7.3, brand$muted)
dev.off(); message("Saved tree-infographic.png")
