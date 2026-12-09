# Reel, NEW news-style design (test B): gas at its lowest since March (gas-drop-reel.mp4, 1080 x 1920, ~23 s)
# Also saves gas-drop-cover.png: the custom thumbnail to upload with the Reel.
# Run from this folder:  source("gas-drop-reel.R")
source("../R/fred.R")
source("../R/gas_drop_data.R")
source("../R/reel_helpers.R")
source("../R/news_style.R")

hist26 <- gas %>% filter(date >= as.Date("2026-01-01"))
hx <- as.numeric(hist26$date); hy <- hist26$value
box <- list(x = 0.55, y = 0.5, w = 0.76, h = 0.3)
money <- function(x) sprintf("$%.2f", x)

draw_frame <- function(t, cover = FALSE) {
  news_background()
  just_in_bar("GAS PRICES", y = 0.965, h = 0.04, size = 30)

  # 1. Hook (0-5): headline and sign are on screen from the very first frame
  a <- if (cover) 1 else fade(t, -1, 5)
  ntxt("GAS JUST DROPPED", 0.5, 0.82, 46, news$white, alpha = a)
  ntxt("to its lowest price since March", 0.5, 0.78, 32, news$yellow, alpha = a)
  p <- if (cover) gas_now$value else recent_high$value - drop_from_recent * ease((t - 0.3) / 2)
  price_sign(0.5, 0.58, 0.82, 0.2, money(p), "REGULAR  ·  U.S. AVERAGE", digit_size = 140, label_size = 24, alpha = a)
  sticker(sprintf("▼ $%.2f SINCE SEPTEMBER", drop_from_recent), 0.62, 0.685, 0.62, 0.042, news$green, size = 24,
          alpha = a * (if (cover) 1 else appear(t, 2.5)), angle = -5)
  ntxt(paste0(streak, " straight weeks of drops"), 0.5, 0.405, 34, news$white, alpha = a * (if (cover) 1 else appear(t, 3)))
  if (cover) return(invisible())

  # 2. Streak + chart (5-11)
  a <- fade(t, 5, 11)
  ntxt(paste0(streak, " WEEKS IN A ROW"), 0.5, 0.79, 50, news$yellow, alpha = a)
  ntxt("of falling gas prices", 0.5, 0.75, 32, news$white, "plain", alpha = a)
  draw_line_chart(hx, hy, progress = (t - 5.4) / 3.5, alpha = a, box = box, y_max = 5,
                  y_breaks = c(0, 1, 2, 3, 4, 5), y_label = function(b) paste0("$", b),
                  x_breaks = c(), color = news$yellow)
  for (m in c("Jan", "Apr", "Jul", "Oct")) {
    d <- as.numeric(as.Date(paste0("2026-", match(m, month.abb), "-01")))
    pt <- chart_point(d, 0, hx, 5, box)
    ntxt(m, pt$x, pt$y - 0.02, 22, news$grey, "plain", alpha = a)
  }
  hi <- chart_point(as.numeric(recent_high$date), recent_high$value, hx, 5, box)
  ntxt(paste0("Sept: ", money(recent_high$value)), hi$x, hi$y + 0.035, 26, news$red, alpha = a * appear(t, 8))
  nw <- chart_point(tail(hx, 1), gas_now$value, hx, 5, box)
  ntxt(paste0("Now: ", money(gas_now$value)), nw$x, nw$y - 0.04, 26, news$green, just = "right", alpha = a * appear(t, 9))

  # 3. The fill-up (11-16)
  a <- fade(t, 11, 16)
  ntxt("A 15-GALLON FILL-UP", 0.5, 0.76, 44, news$white, alpha = a)
  ntxt(paste0("Sept: ", money(fill_recent)), 0.5, 0.66, 54, news$grey, "plain", alpha = a * appear(t, 11.5))
  grid.lines(x = c(0.26, 0.74), y = c(0.66, 0.66), gp = gpar(col = news$red, lwd = 8, alpha = a * appear(t, 12.3)))
  ntxt(paste0("Now: ", money(fill_now)), 0.5, 0.56, 80, news$green, alpha = a * appear(t, 12.8))
  ntxt(sprintf("≈ $%.0f back in your pocket\nevery single tank", fill_recent - fill_now), 0.5, 0.44, 40, news$white, alpha = a * appear(t, 13.8))

  # 4. The catch (16-20)
  a <- fade(t, 16, 20)
  ntxt("THE CATCH", 0.5, 0.72, 48, news$red, alpha = a)
  ntxt(sprintf("Still %.0f¢ more\nthan a year ago", vs_year * 100), 0.5, 0.6, 60, news$white, alpha = a * appear(t, 16.4))
  ntxt(sprintf("(%s last December)", money(gas_year_ago$value)), 0.5, 0.49, 32, news$grey, "plain", alpha = a * appear(t, 17.4))

  # 5. Call to action (20-23)
  a <- appear(t, 20)
  ntxt("What are you paying\nin YOUR town?", 0.5, 0.64, 56, news$white, alpha = a)
  ntxt("Comment below 👇", 0.5, 0.53, 44, news$yellow, alpha = a * appear(t, 20.8))
  ntxt("Follow SixtyEight95 for real numbers\non what life costs", 0.5, 0.42, 30, news$grey, "plain", alpha = a * appear(t, 21.4))

  ntxt("Data: U.S. Energy Information Administration, weekly regular gas", 0.5, 0.04, 15, news$grey, "plain")
}

agg_png("gas-drop-cover.png", width = 1080, height = 1920, res = 144); draw_frame(0, cover = TRUE); dev.off()
render_reel(draw_frame, "gas-drop-reel.mp4", seconds = 23)
