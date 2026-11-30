# Reel for the 2027 health insurance post: aca-reel.mp4 (1080 x 1920, ~24 s)
# Run from this folder:  source("aca-reel.R")
source("../R/fred.R")
source("../R/aca_data.R")
source("../R/reel_helpers.R")
count_to <- function(final, t, start, len = 1.2) final * ease((t - start) / len)

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("Buy your own\nhealth insurance?", 0.5, 0.6, 50, brand$white, "bold", a)
  txt("2027 is going to cost more.", 0.5, 0.46, 36, brand$amber, "bold", a * appear(t, 1.5))

  a <- fade(t, 3.5, 9)
  txt(paste0("+", round(count_to(bench_change_2027, t, 3.9)), "%"), 0.5, 0.6, 130, brand$red, "bold", a)
  txt("average full-price jump\nfor 2027", 0.5, 0.48, 36, brand$white, "bold", a * appear(t, 4.6))
  txt(paste0("+", bench_change_2025_2027, "% in just two years"), 0.5, 0.38, 32, brand$amber, "bold", a * appear(t, 6.2))

  a <- fade(t, 9, 14.5)
  txt("The good news:", 0.5, 0.68, 38, brand$mint, "bold", a)
  txt(paste0(subsidized_share, "% of enrollees\nget subsidies, and\nthose rise too."), 0.5, 0.55, 40, brand$white, "bold", a * appear(t, 9.6))
  txt("The bad news:", 0.5, 0.4, 38, brand$red, "bold", a * appear(t, 11.4))
  txt("earn over ~4x poverty,\nyou pay full price.", 0.5, 0.32, 34, brand$white, "bold", a * appear(t, 11.9))

  a <- fade(t, 14.5, 21)
  txt("Sign up by", 0.5, 0.68, 40, brand$white, "bold", a)
  txt(deadline_jan1, 0.5, 0.6, 76, brand$amber, "bold", a)
  txt("for coverage on January 1", 0.5, 0.53, 32, brand$white, "bold", a)
  txt("Nearly half of states are\nlosing an insurer. Log in\nand compare, even if you\nlike your plan.", 0.5, 0.38, 32, brand$mint, "bold", a * appear(t, 16.3))

  end_card(t, 21)
  txt("Data: KFF; healthinsurance.org", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "aca-reel.mp4", seconds = 24)
