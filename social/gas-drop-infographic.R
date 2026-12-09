# Infographic, NEW news-style design (test B): gas at its lowest since March (gas-drop-infographic.png, 1080 x 1350)
# Run from this folder:  source("gas-drop-infographic.R")
source("../R/fred.R")
source("../R/gas_drop_data.R")
source("../R/news_style.R")
library(ragg)

agg_png("gas-drop-infographic.png", width = 1080, height = 1350, res = 144)
news_background()
just_in_bar("GAS PRICES", y = 0.965, h = 0.05, size = 15)

ntxt("GAS JUST HIT ITS", 0.5, 0.885, 25, news$white)
ntxt("LOWEST PRICE SINCE MARCH", 0.5, 0.84, 25, news$yellow)

price_sign(0.5, 0.6, 0.66, 0.27, sprintf("$%.2f", gas_now$value), "REGULAR  ·  U.S. AVERAGE", digit_size = 84)
sticker(sprintf("▼ $%.2f SINCE SEPTEMBER", drop_from_recent), 0.74, 0.735, 0.44, 0.055, news$green, size = 14, angle = -6)

ntxt(paste0(streak, " straight weeks of drops"), 0.5, 0.33, 17, news$yellow)
ntxt(sprintf("A 15-gallon fill-up: $%.0f  (was $%.0f in September)", fill_now, fill_recent), 0.5, 0.275, 14, news$white, "plain")
ntxt(sprintf("Still %.0f¢ more than a year ago", vs_year * 100), 0.5, 0.225, 14, news$grey, "plain")

grid.lines(x = c(0.06, 0.94), y = c(0.12, 0.12), gp = gpar(col = news$sign_edge, lwd = 2))
ntxt("Where's gas in your town? 👇", 0.5, 0.155, 14, news$white)
news_footer(paste0("Data: U.S. Energy Information Administration via FRED (GASREGW), week of ",
                   sub(" 0", " ", format(gas_now$date, "%b %d, %Y"))))
dev.off(); message("Saved gas-drop-infographic.png")
