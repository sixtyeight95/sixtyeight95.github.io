# Reel for the economy post: economy-reel.mp4 (1080 x 1920, ~24 s)
# Run from this folder:  source("economy-reel.R")
source("../R/fred.R")
source("../R/economy_data.R")
source("../R/reel_helpers.R")
f1 <- function(x) formatC(x, format = "f", digits = 1)

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("The economy is\nbooming.", 0.5, 0.62, 52, brand$white, "bold", a)
  txt("So why does it feel\nso tight?", 0.5, 0.45, 42, brand$amber, "bold", a * appear(t, 1.6))

  a <- fade(t, 3.5, 9.5)
  txt("ON PAPER", 0.5, 0.74, 36, brand$mint, "bold", a)
  txt(paste0("+", f1(gdp_now$value), "% growth"), 0.5, 0.63, 60, brand$white, "bold", a * appear(t, 4))
  txt(paste0(f1(unrate_now$value), "% unemployment"), 0.5, 0.53, 50, brand$white, "bold", a * appear(t, 5))
  txt(paste0("+", jobs_now$chg, "K jobs in October"), 0.5, 0.44, 50, brand$white, "bold", a * appear(t, 6))

  a <- fade(t, 9.5, 15.5)
  txt("AT HOME", 0.5, 0.74, 36, brand$red, "bold", a)
  txt("Spending after inflation:\nflat in October", 0.5, 0.63, 40, brand$white, "bold", a * appear(t, 10))
  txt(paste0("Paychecks after inflation:\n", f1(real_wage_yoy), "% over the year"), 0.5, 0.5, 40, brand$white, "bold", a * appear(t, 11.2))
  txt("Consumer mood: near\nthe lowest ever", 0.5, 0.37, 40, brand$white, "bold", a * appear(t, 12.4))

  a <- fade(t, 15.5, 21)
  txt("Why?", 0.5, 0.7, 56, brand$amber, "bold", a)
  txt(paste0("Prices: +", f1(cpi_yoy), "%\nPaychecks: +", f1(nominal_wage_yoy), "%"), 0.5, 0.57, 50, brand$white, "bold", a * appear(t, 16))
  txt("Growth is real.\nIt just isn't reaching\neveryone's wallet.", 0.5, 0.4, 38, brand$mint, "bold", a * appear(t, 17.6))

  end_card(t, 21)
  txt("Data: BEA, BLS, U. of Michigan via FRED", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "economy-reel.mp4", seconds = 24)
