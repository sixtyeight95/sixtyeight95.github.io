# Infographic: the Fed is about to raise rates (fed-hike-infographic.png, 1080 x 1350)
# Run from this folder:  source("fed-hike-infographic.R")
source("../R/fred.R")
source("../R/fed_hike_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}
f2 <- function(x) formatC(x, format = "f", digits = 2)
usd <- function(x) paste0("$", formatC(round(x), format = "d", big.mark = ","))

agg_png("fed-hike-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("THE FED IS ABOUT TO\nRAISE RATES. NOW WHAT?", 0.5, 0.92, 24, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.862, 0.862), gp = gpar(col = brand$amber, lwd = 4))
txt(paste0("Markets put the odds of a hike on ", fed_meeting, " at about ", hike_odds, "%."), 0.5, 0.835, 10.5, brand$mint)

txt(target_now, 0.3, 0.765, 20, brand$white, "bold")
txt("today", 0.3, 0.73, 9.5, brand$muted)
txt("→", 0.5, 0.765, 22, brand$muted)
txt(target_next, 0.7, 0.765, 20, brand$red, "bold")
txt("expected Dec 9", 0.7, 0.73, 9.5, brand$muted)

txt("BORROWING GETS PRICIER", 0.27, 0.665, 11.5, brand$red, "bold")
txt("SAVING PAYS MORE", 0.73, 0.665, 11.5, brand$mint, "bold")
rates <- tribble(~label, ~value,
  "Credit cards", paste0(formatC(card$value, format = "f", digits = 1), "%"),
  "New car loans", paste0(f2(car$value), "%"),
  "30-year mortgage", paste0(f2(mortgage$value), "%"))
for (i in 1:3) {
  y <- 0.615 - (i - 1) * 0.06
  txt(rates$label[i], 0.08, y, 11, brand$white, just = "left")
  txt(rates$value[i], 0.46, y, 14, brand$white, "bold", just = "right")
}
save <- tribble(~label, ~value,
  "Avg. savings account", paste0(savings_avg, "%"),
  "Avg. 1-year CD", paste0(cd12_avg, "%"),
  "Top online savings", paste0("~", top_savings, "%"))
for (i in 1:3) {
  y <- 0.615 - (i - 1) * 0.06
  txt(save$label[i], 0.54, y, 11, brand$white, just = "left")
  txt(save$value[i], 0.92, y, 14, if (i == 3) brand$mint else brand$white, "bold", just = "right")
}
grid.lines(x = c(0.5, 0.5), y = c(0.47, 0.69), gp = gpar(col = brand$grid, lwd = 2))

grid.rect(x = 0.5, y = 0.355, width = 0.88, height = 0.16, gp = gpar(fill = brand$band, col = NA))
txt(paste0("THE EASIEST WIN: ", usd(stash), " IN SAVINGS EARNS..."), 0.5, 0.41, 11.5, brand$amber, "bold")
txt(paste0(usd(interest_avg), " a year"), 0.3, 0.36, 22, brand$white, "bold")
txt("at the average bank rate", 0.3, 0.32, 9.5, brand$muted)
txt(paste0(usd(interest_top), " a year"), 0.7, 0.36, 22, brand$mint, "bold")
txt("at a top online savings rate", 0.7, 0.32, 9.5, brand$muted)

txt("WHAT TO DO", 0.5, 0.235, 12, brand$amber, "bold")
txt("1. Move savings to a high-yield account (FDIC-insured).", 0.12, 0.2, 10.5, brand$white, just = "left")
txt("2. Pay down credit cards first. Their rates rise with the Fed.", 0.12, 0.17, 10.5, brand$white, just = "left")
txt("3. Fixed-rate loans you already have won't change.", 0.12, 0.14, 10.5, brand$white, just = "left")
txt("Mortgages track longer-term rates, so they don't move in lockstep with the Fed.", 0.5, 0.1, 8.8, brand$muted)

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: Federal Reserve & Freddie Mac via FRED; FDIC national rates (Nov 2026); CME FedWatch", 0.5, 0.012, 7.3, brand$muted)
dev.off(); message("Saved fed-hike-infographic.png")
