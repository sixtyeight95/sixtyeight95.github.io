# Reel for the health insurance deadline post: aca-deadline-reel.mp4 (1080 x 1920, ~22 s)
# Run from this folder:  source("aca-deadline-reel.R")
source("../R/fred.R")
source("../R/aca_data.R")
source("../R/reel_helpers.R")

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 4)
  txt("Buy your own\nhealth insurance?", 0.5, 0.62, 50, brand$white, "bold", a)
  txt("You have until:", 0.5, 0.5, 34, brand$muted, "plain", a * appear(t, 1.4))
  txt("DEC 15", 0.5, 0.41, 110, brand$red, "bold", a * appear(t, 2))

  a <- fade(t, 4, 11)
  txt("Don't just auto-renew.", 0.5, 0.74, 42, brand$amber, "bold", a)
  txt(paste0("Prices: +", bench_change_2027, "% for 2027"), 0.5, 0.63, 40, brand$white, "bold", a * appear(t, 4.8))
  txt(paste0(carriers_exiting, " insurers leaving\nat least one state"), 0.5, 0.53, 40, brand$white, "bold", a * appear(t, 6.2))
  txt("Out-of-pocket max:\n$12,000", 0.5, 0.41, 40, brand$white, "bold", a * appear(t, 7.6))

  a <- fade(t, 11, 18.5)
  txt("Before Dec 15:", 0.5, 0.74, 42, brand$mint, "bold", a)
  steps <- c("Log in", "Update your income", "Compare total cost", "Check your doctors", "Pick a plan")
  for (i in 1:5) txt(paste0(i, ". ", steps[i]), 0.5, 0.65 - (i - 1) * 0.065, 40, brand$white, "bold", a * appear(t, 11.5 + i * 0.7))

  end_card(t, 18.5)
  txt("Data: KFF; HealthCare.gov", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "aca-deadline-reel.mp4", seconds = 22)
