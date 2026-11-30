# Infographic: is the economy good or bad? (economy-infographic.png, 1080 x 1350)
# Run from this folder:  source("economy-infographic.R")
source("../R/fred.R")
source("../R/economy_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}
f1 <- function(x) formatC(x, format = "f", digits = 1)
sg <- function(x, d = 1) paste0(ifelse(x > 0, "+", ""), formatC(x, format = "f", digits = d), "%")

agg_png("economy-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("IS THE ECONOMY\nGOOD OR BAD?", 0.5, 0.92, 26, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.857, 0.857), gp = gpar(col = brand$amber, lwd = 4))
txt("Yes. It depends on whether you're reading the headlines or your bank statement.", 0.5, 0.83, 10.5, brand$mint)

grid.roundrect(0.27, 0.56, width = 0.43, height = 0.47, r = unit(0.015, "npc"), gp = gpar(fill = "#16263D", col = NA))
grid.roundrect(0.73, 0.56, width = 0.43, height = 0.47, r = unit(0.015, "npc"), gp = gpar(fill = "#16263D", col = NA))
txt("ON PAPER", 0.27, 0.765, 15, brand$mint, "bold")
txt("AT HOME", 0.73, 0.765, 15, brand$red, "bold")

left <- tribble(~value, ~label,
  sg(gdp_now$value), "economic growth, July–Sept\n(annual rate). Strong.",
  paste0(f1(unrate_now$value), "%"), "unemployment.\nStill low.",
  paste0("+", jobs_now$chg, "K"), "jobs added in October,\nmore than expected")
right <- tribble(~value, ~label,
  sg(pce_now$chg, 2), "spending in October after\ninflation. Flat.",
  sg(real_wage_yoy), "paychecks after inflation\nover the past year",
  f1(sent_now$value), "consumer mood, near the\nlowest ever recorded")
for (i in 1:3) {
  y <- 0.69 - (i - 1) * 0.135
  txt(left$value[i], 0.27, y, 26, brand$white, "bold")
  txt(left$label[i], 0.27, y - 0.05, 9.3, brand$muted)
  txt(right$value[i], 0.73, y, 26, brand$white, "bold")
  txt(right$label[i], 0.73, y - 0.05, 9.3, brand$muted)
}

grid.rect(x = 0.5, y = 0.245, width = 0.88, height = 0.12, gp = gpar(fill = brand$band, col = NA))
txt("WHY THE GAP?", 0.5, 0.285, 11.5, brand$amber, "bold")
txt(paste0("Prices are up ", f1(cpi_yoy), "% in a year and paychecks up ", f1(nominal_wage_yoy), "%, so the average\n",
           "worker is falling slightly behind. Growth is real, but it isn't reaching\n",
           "everyone's wallet. And with core inflation at ", f1(core_yoy$yoy), "%, the Fed is raising rates."),
    0.5, 0.23, 9.6, brand$white)

txt(paste0("Consumer mood index: ", round(sent_2019), " in 2019, ", f1(sent_now$value), " now. The all-time low was ",
           f1(sent_low$value), " in ", format(sent_low$date, "%B %Y"), "."), 0.5, 0.135, 9.3, brand$muted)

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: BEA, BLS, University of Michigan via FRED. Paychecks: production workers, Sept vs Sept.", 0.5, 0.012, 7.3, brand$muted)
dev.off(); message("Saved economy-infographic.png")
