# Reel for the unused gift cards post: gift-cards-reel.mp4 (1080 x 1920, ~23 s)
# Run from this folder:  source("gift-cards-reel.R")
source("../R/fred.R")
source("../R/gift_card_data.R")
source("../R/reel_helpers.R")
count_to <- function(final, t, start, len = 1.4) final * ease((t - start) / len)

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("Check your\njunk drawer.", 0.5, 0.6, 64, brand$white, "bold", a)
  txt("You might have free money. 💳", 0.5, 0.46, 36, brand$amber, "bold", a * appear(t, 1.4))

  a <- fade(t, 3.5, 9)
  txt(paste0(round(count_to(unused_share, t, 3.7)), "%"), 0.5, 0.62, 130, brand$amber, "bold", a)
  txt("of adults have at least\none unused gift card", 0.5, 0.5, 38, brand$white, "bold", a * appear(t, 4.5))
  txt(paste0("worth $", unused_avg, " on average"), 0.5, 0.4, 44, brand$mint, "bold", a * appear(t, 6))

  a <- fade(t, 9, 14.5)
  txt("1 in 3 have lost\nmoney on one:", 0.5, 0.7, 44, brand$red, "bold", a)
  items <- c(paste0("Expired: ", lost_expired, "%"), paste0("Lost the card: ", lost_lost, "%"), paste0("Store closed: ", lost_closed, "%"))
  for (i in 1:3) txt(items[i], 0.5, 0.57 - (i - 1) * 0.07, 42, brand$white, "bold", a * appear(t, 9.6 + i * 0.7))

  a <- fade(t, 14.5, 20)
  txt("Good news:", 0.5, 0.72, 42, brand$mint, "bold", a)
  txt("The money can't\nexpire for 5 years", 0.5, 0.6, 46, brand$white, "bold", a * appear(t, 15))
  txt("No inactivity fees\nfor 12 months", 0.5, 0.46, 46, brand$white, "bold", a * appear(t, 16.3))
  txt("(federal law)", 0.5, 0.37, 28, brand$muted, "plain", a * appear(t, 16.3))

  end_card(t, 20)
  txt("Data: Bankrate/YouGov (2024); CFPB", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "gift-cards-reel.mp4", seconds = 23)
