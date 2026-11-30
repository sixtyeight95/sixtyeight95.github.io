# Reel for the heating post: heating-reel.mp4 (1080 x 1920, ~24 s)
# Run from this folder:  source("heating-reel.R")
source("../R/fred.R")
source("../R/heating_data.R")
source("../R/reel_helpers.R")
usd <- function(x) paste0("$", formatC(round(x), format = "d", big.mark = ","))
sg  <- function(x) paste0(ifelse(x > 0, "+", ""), round(x), "%")
count_to <- function(final, t, start, len = 1.4) final * ease((t - start) / len)

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("How much will it cost\nto heat your home\nthis winter?", 0.5, 0.6, 46, brand$white, "bold", a)
  txt("Depends how you heat.", 0.5, 0.43, 36, brand$amber, "bold", a * appear(t, 1.6))

  cols <- c(brand$mint, brand$amber, brand$red)
  starts <- c(3.5, 8, 12.5)
  for (i in 1:3) {
    a <- fade(t, starts[i], starts[i] + 4.5)
    txt(heat$fuel[i], 0.5, 0.72, 50, cols[i], "bold", a)
    txt(sg(count_to(heat$yoy[i], t, starts[i] + 0.4)), 0.5, 0.6, 110, if (i == 3) brand$red else brand$white, "bold", a)
    txt("vs. a year ago", 0.5, 0.52, 30, brand$muted, "plain", a)
    txt(paste0(heat$qty_label[i], ":\n", usd(heat$cost_now[i]), " (was ", usd(heat$cost_last[i]), ")"), 0.5, 0.41, 34, brand$white, "bold",
        a * appear(t, starts[i] + 1.4))
  }

  a <- fade(t, 17, 21)
  txt("Since winter 2019–20", 0.5, 0.7, 38, brand$white, "bold", a)
  for (i in 1:3) txt(paste(heat$fuel[i], sg(heat$since_2019[i])), 0.5, 0.6 - (i - 1) * 0.07, 42, cols[i], "bold", a * appear(t, 17.3 + i * 0.5))
  txt("Ask about budget billing.\nSeal the drafts.", 0.5, 0.32, 32, brand$mint, "bold", a * appear(t, 19))

  end_card(t, 21)
  txt("Data: BLS average prices; EIA", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "heating-reel.mp4", seconds = 24)
