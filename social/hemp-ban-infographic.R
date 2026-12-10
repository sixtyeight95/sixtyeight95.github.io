# Image post: federal hemp THC ban starts Friday (hemp-ban-infographic.png, 1080 x 1350)
# Photo: "Close-Up of Cannabis Plant in Sunlight", Wikimedia Commons, CC0.
# Run from this folder:  source("hemp-ban-infographic.R")
source("../R/fred.R")
source("../R/news_style.R")
source("../R/hemp_ban_data.R")
library(ragg)

photo <- as.raster(png::readPNG("photos/hemp-4x5.png"))
agg_png("hemp-ban-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage()
grid.raster(photo, interpolate = TRUE)
grid.rect(gp = gpar(fill = "#05070A", col = NA, alpha = 0.3))
grid.rect(y = 0, height = 0.72, just = "bottom",
          gp = gpar(col = NA, fill = linearGradient(c("#05070AFF", "#05070AE0", "#05070A00"), stops = c(0, 0.45, 1),
                                                     x1 = 0.5, y1 = 0, x2 = 0.5, y2 = 1)))

grid.roundrect(0.5, 0.93, 0.6, 0.05, r = unit(0.5, "snpc"), gp = gpar(fill = news$red, col = NA))
ntxt("STARTS FRIDAY, DEC. 11", 0.5, 0.93, 15)
pushViewport(viewport(0.5, 0.75, width = 0.6, height = 0.11, angle = -10))
grid.roundrect(width = 0.98, height = 0.92, r = unit(0.08, "snpc"), gp = gpar(fill = "#05070A99", col = news$red, lwd = 7))
ntxt("BANNED", 0.5, 0.5, 40, news$red)
popViewport()

stxt("THC GUMMIES, DRINKS", 0.5, 0.505, 27)
stxt("& VAPES", 0.5, 0.45, 27, news$yellow)

stxt(sprintf("New federal limit: %s mg of THC per CONTAINER", limit_mg), 0.5, 0.375, 14, face = "plain")
stxt(sprintf("One typical %d mg gummy = %d× the limit for the whole bag", gummy_mg, round(gummy_mg / limit_mg)), 0.5, 0.325, 14, face = "plain")
stxt("Even some CBD with trace THC could be over", 0.5, 0.29, 14, news$grey, "plain")
stxt(sprintf("A $%.1f billion industry (industry estimate)", market_bn), 0.5, 0.235, 15, news$yellow)

grid.lines(c(0.06, 0.94), c(0.175, 0.175), gp = gpar(col = "#FFFFFF40", lwd = 1.5))
ntxt("Good call or government overreach? 👇", 0.5, 0.135, 14)
ntxt("SixtyEight95", 0.06, 0.07, 14, just = "left")
ntxt("Real numbers on what life costs", 0.94, 0.07, 10, news$grey, "plain", just = "right")
ntxt("Sources: CNBC, WRAL, Marijuana Moment (Dec 9-10, 2026); Whitney Economics. Photo: Wikimedia Commons (CC0)",
     0.5, 0.03, 7.5, news$grey, "plain")
dev.off()
message("Saved hemp-ban-infographic.png")
