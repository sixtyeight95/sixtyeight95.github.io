# Reel for the shipping + returns post: shipping-reel.mp4 (1080 x 1920, ~22 s)
# Run from this folder:  source("shipping-reel.R")
source("../R/fred.R")
source("../R/shipping_data.R")
source("../R/reel_helpers.R")
day <- function(d) sub(" 0", " ", format(d, "%a %b %d"))
speed_col <- c(slowest = brand$mint, medium = brand$amber, fastest = brand$red)

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("Mailing gifts?", 0.5, 0.62, 60, brand$white, "bold", a)
  txt("Here's your last day\nto ship for Christmas. 📦", 0.5, 0.5, 40, brand$amber, "bold", a * appear(t, 1.2))

  a <- fade(t, 3.5, 12)
  txt("Send by:", 0.5, 0.77, 40, brand$mint, "bold", a)
  s <- ship[order(ship$date), ]
  for (i in seq_len(nrow(s))) {
    y <- 0.68 - (i - 1) * 0.085
    aa <- a * appear(t, 4 + i * 0.8)
    txt(day(s$date[i]), 0.5, y + 0.018, 44, speed_col[s$speed[i]], "bold", aa)
    txt(paste0(s$carrier[i], " ", s$service[i]), 0.5, y - 0.02, 28, brand$white, "plain", aa)
  }

  a <- fade(t, 12, 19)
  txt("Got a gift you\ndon't love?", 0.5, 0.74, 44, brand$white, "bold", a)
  for (i in seq_len(nrow(returns))) {
    y <- 0.6 - (i - 1) * 0.09
    aa <- a * appear(t, 12.8 + i * 0.8)
    txt(returns$store[i], 0.5, y + 0.02, 40, brand$amber, "bold", aa)
    txt(paste0("return by ", returns$return_by[i]), 0.5, y - 0.018, 32, brand$white, "plain", aa)
  }

  end_card(t, 19)
  txt("Data: USPS; UPS/FedEx & store policies as reported", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "shipping-reel.mp4", seconds = 22)
