# Infographic: the Fed raised rates, explained (fed-explained-infographic.png, 1080 x 1350)
# Run from this folder:  source("fed-explained-infographic.R")
source("../R/fred.R")
source("../R/fed_decision_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}

agg_png("fed-explained-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("THE FED JUST RAISED RATES.\nWHAT DOES THAT MEAN?", 0.5, 0.92, 22, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.865, 0.865), gp = gpar(col = brand$amber, lwd = 4))
txt("December 9, 2026: up 0.25 points, the second hike this year", 0.5, 0.84, 10.5, brand$mint)

txt(range_old, 0.28, 0.785, 17, brand$white, "bold")
txt("→", 0.5, 0.785, 20, brand$muted)
txt(range_new, 0.72, 0.785, 17, brand$red, "bold")

grid.rect(x = 0.5, y = 0.705, width = 0.88, height = 0.09, gp = gpar(fill = brand$band, col = NA))
txt("IN PLAIN ENGLISH", 0.5, 0.735, 10.5, brand$amber, "bold")
txt("The Fed raised the \"wholesale price\" of money to slow rising prices.", 0.5, 0.705, 10.3, brand$white)
txt("Banks pass it on: borrowing costs more, saving pays more.", 0.5, 0.677, 10.3, brand$white)

txt("GOES UP SOON", 0.27, 0.615, 12, brand$red, "bold")
txt("DOESN'T CHANGE", 0.73, 0.615, 12, brand$mint, "bold")
up <- c("Credit cards", "Home equity lines", "Other variable loans", "Savings & CD rates (good!)")
no <- c("Fixed-rate mortgages", "Car loans you already have", "Federal student loans", "Mortgage rates: not directly")
for (i in 1:4) {
  y <- 0.575 - (i - 1) * 0.037
  txt(up[i], 0.27, y, 10.8, if (i == 4) brand$mint else brand$white)
  txt(no[i], 0.73, y, 10.8, if (i == 4) brand$muted else brand$white)
}
grid.lines(x = c(0.5, 0.5), y = c(0.45, 0.635), gp = gpar(col = brand$grid, lwd = 2))

txt("FOR A TYPICAL HOUSEHOLD", 0.5, 0.405, 12, brand$amber, "bold")
tiles <- tribble(~x, ~value, ~label, ~col,
  0.2, paste0("+$", formatC(card_cost_hike, format = "f", digits = 2)), "a year on a $5,000\ncard balance\n(from this hike)", brand$red,
  0.5, paste0("$", interest_avg, " vs $", interest_top), "a year on $10,000:\naverage bank vs.\ntop savings account", brand$mint,
  0.8, "Slower", "price increases is\nthe goal, not lower\nprices (takes months)", brand$amber)
for (i in 1:3) {
  txt(tiles$value[i], tiles$x[i], 0.355, 17, tiles$col[i], "bold")
  txt(tiles$label[i], tiles$x[i], 0.29, 9.2, brand$white)
}

txt("WHAT'S NEXT", 0.5, 0.215, 11.5, brand$amber, "bold")
txt("Fed officials expect about two more hikes in 2027 (to ~4.6%), then cuts in 2028.", 0.5, 0.183, 10, brand$white)
txt("Do this: pay down cards first, move savings to a high-yield account.", 0.5, 0.135, 10.3, brand$mint, "bold")

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: Federal Reserve statement & projections (Dec 9, 2026); FRED; FDIC", 0.5, 0.012, 7.5, brand$muted)
dev.off(); message("Saved fed-explained-infographic.png")
