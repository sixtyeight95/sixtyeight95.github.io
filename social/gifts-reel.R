# Reel for the gift spending post: gifts-reel.mp4 (1080 x 1920, ~23 s)
# Run from this folder:  source("gifts-reel.R")
source("../R/fred.R")
source("../R/gift_data.R")
source("../R/reel_helpers.R")
usd <- function(x) paste0("$", formatC(round(x), format = "d", big.mark = ","))
count_to <- function(final, t, start, len = 1.4) final * ease((t - start) / len)

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("How much is\neveryone spending\non gifts this year?", 0.5, 0.56, 50, brand$white, "bold", a)

  a <- fade(t, 3.5, 9)
  txt(usd(count_to(gallup_avg, t, 3.7)), 0.5, 0.6, 120, brand$amber, "bold", a)
  txt("average per adult", 0.5, 0.5, 36, brand$white, "bold", a * appear(t, 4.5))
  txt("Same as last year.\nBut prices are up, so\nit buys a little less.", 0.5, 0.38, 32, brand$muted, "plain", a * appear(t, 6))

  a <- fade(t, 9, 14.5)
  txt("Where people land:", 0.5, 0.74, 40, brand$mint, "bold", a)
  b <- gallup_buckets
  for (i in seq_len(nrow(b))) {
    y <- 0.64 - (i - 1) * 0.07
    aa <- a * appear(t, 9.5 + i * 0.6)
    txt(b$bucket[i], 0.08, y, 30, brand$white, "bold", aa, just = "left")
    txt(paste0(b$share[i], "%"), 0.92, y, 40, brand$amber, "bold", aa, just = "right")
  }

  a <- fade(t, 14.5, 20)
  txt("And the best part:", 0.5, 0.7, 40, brand$white, "bold", a)
  txt(usd(count_to(self_gift, t, 15.3)), 0.5, 0.57, 110, brand$mint, "bold", a * appear(t, 15.3))
  txt("on gifts for\nTHEMSELVES 🎁", 0.5, 0.45, 44, brand$white, "bold", a * appear(t, 16.3))

  end_card(t, 20)
  txt("Data: Gallup; Deloitte", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "gifts-reel.mp4", seconds = 23)
