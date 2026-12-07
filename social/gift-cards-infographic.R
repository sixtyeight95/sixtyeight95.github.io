# Infographic: unused gift cards (gift-cards-infographic.png, 1080 x 1350)
# Run from this folder:  source("gift-cards-infographic.R")
source("../R/fred.R")
source("../R/gift_card_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}

agg_png("gift-cards-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("CHECK YOUR JUNK DRAWER", 0.5, 0.93, 24, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.895, 0.895), gp = gpar(col = brand$amber, lwd = 4))
txt("You might have free money on an old gift card.", 0.5, 0.865, 11, brand$mint)

txt(paste0(unused_share, "%"), 0.3, 0.775, 44, brand$amber, "bold")
txt("of adults have at least\none unused gift card", 0.3, 0.71, 10.5, brand$white)
txt(paste0("$", unused_avg), 0.7, 0.775, 44, brand$mint, "bold")
txt("average unused balance\n(among those who have one)", 0.7, 0.71, 10.5, brand$white)

# Bars: average unused balance by year
txt("FORGOTTEN BALANCES KEEP GROWING", 0.5, 0.625, 11.5, brand$amber, "bold")
h <- unused_history
for (i in seq_len(nrow(h))) {
  x <- 0.2 + (i - 1) * 0.2
  bh <- h$avg[i] / 244 * 0.14
  grid.rect(x = x, y = 0.43, width = 0.1, height = bh, just = "bottom",
            gp = gpar(fill = if (i == nrow(h)) brand$mint else brand$teal, col = NA))
  txt(paste0("$", h$avg[i]), x, 0.43 + bh + 0.018, 11, brand$white, "bold")
  txt(h$year[i], x, 0.41, 10, brand$muted)
}

grid.rect(x = 0.5, y = 0.31, width = 0.88, height = 0.13, gp = gpar(fill = brand$band, col = NA))
txt(paste0("1 IN 3 HAVE LOST MONEY ON A GIFT CARD"), 0.5, 0.355, 11.5, brand$red, "bold")
txt(paste0("Card expired: ", lost_expired, "%     Lost the card: ", lost_lost, "%     Store closed: ", lost_closed, "%"),
    0.5, 0.31, 10.5, brand$white)
txt("(share of all adults; some had more than one happen)", 0.5, 0.272, 8.8, brand$muted)

txt("YOUR RIGHTS (FEDERAL LAW)", 0.5, 0.215, 11.5, brand$mint, "bold")
txt("The money can't expire for at least 5 years.", 0.5, 0.18, 10.5, brand$white)
txt("No inactivity fees for the first 12 months. Many states go further.", 0.5, 0.15, 10.5, brand$white)
txt("Tip: snap a photo of the card number and PIN, and use cards before your own cash.", 0.5, 0.115, 9.5, brand$amber)

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: Bankrate/YouGov survey (Aug 2024, latest available); CFPB", 0.5, 0.012, 7.5, brand$muted)
dev.off(); message("Saved gift-cards-infographic.png")
