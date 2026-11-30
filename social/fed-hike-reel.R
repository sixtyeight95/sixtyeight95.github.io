# Reel for the Fed rate hike post: fed-hike-reel.mp4 (1080 x 1920, ~24 s)
# Run from this folder:  source("fed-hike-reel.R")
source("../R/fred.R")
source("../R/fed_hike_data.R")
source("../R/reel_helpers.R")
usd <- function(x) paste0("$", formatC(round(x), format = "d", big.mark = ","))
count_to <- function(final, t, start, len = 1.4) final * ease((t - start) / len)

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("The Fed is about to\nRAISE interest rates.", 0.5, 0.6, 46, brand$white, "bold", a)
  txt("Here's what it means\nfor your money.", 0.5, 0.45, 38, brand$amber, "bold", a * appear(t, 1.6))

  a <- fade(t, 3.5, 8.5)
  txt(paste0(hike_odds, "%"), 0.5, 0.62, 130, brand$red, "bold", a)
  txt("market odds of a hike\non December 9", 0.5, 0.5, 36, brand$white, "bold", a * appear(t, 4.2))
  txt(paste0(target_now, " → ", target_next), 0.5, 0.4, 34, brand$muted, "bold", a * appear(t, 5.4))

  a <- fade(t, 8.5, 13.5)
  txt("Borrowing gets pricier", 0.5, 0.72, 40, brand$red, "bold", a)
  txt(paste0("Credit cards: ", formatC(card$value, format = "f", digits = 1), "%"), 0.5, 0.61, 44, brand$white, "bold", a * appear(t, 9))
  txt(paste0("Car loans: ", formatC(car$value, format = "f", digits = 2), "%"), 0.5, 0.53, 44, brand$white, "bold", a * appear(t, 9.6))
  txt(paste0("Mortgages: ", formatC(mortgage$value, format = "f", digits = 2), "%"), 0.5, 0.45, 44, brand$white, "bold", a * appear(t, 10.2))

  a <- fade(t, 13.5, 21)
  txt("But saving pays more.", 0.5, 0.74, 42, brand$mint, "bold", a)
  txt(paste0(usd(stash), " in savings earns:"), 0.5, 0.66, 34, brand$white, "bold", a)
  txt(paste0(usd(count_to(interest_avg, t, 14.3)), "/yr"), 0.5, 0.57, 60, brand$muted, "bold", a * appear(t, 14.3))
  txt("at the average bank", 0.5, 0.52, 28, brand$muted, "plain", a * appear(t, 14.3))
  txt(paste0(usd(count_to(interest_top, t, 16)), "/yr"), 0.5, 0.42, 80, brand$mint, "bold", a * appear(t, 16))
  txt("in a top high-yield account", 0.5, 0.36, 28, brand$white, "plain", a * appear(t, 16))

  end_card(t, 21)
  txt("Data: Federal Reserve, Freddie Mac, FDIC", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "fed-hike-reel.mp4", seconds = 24)
