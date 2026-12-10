# Image post: government shutdown deadline (shutdown-infographic.png, 1080 x 1350)
# Photo: U.S. Capitol, Architect of the Capitol (public domain), via Wikimedia Commons.
# Run from this folder:  source("shutdown-infographic.R")
source("../R/fred.R")
source("../R/news_style.R")
source("../R/shutdown_data.R")
library(ragg)

photo <- as.raster(png::readPNG("photos/capitol-4x5.png"))
stxt <- function(label, x, y, size, color = news$white, face = "bold", just = "center") {
  ntxt(label, x + 0.002, y - 0.002, size, "#000000", face, just, 0.7)
  ntxt(label, x, y, size, color, face, just)
}
comma <- function(x) format(x, big.mark = ",")

agg_png("shutdown-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage()
grid.raster(photo, interpolate = TRUE)
grid.rect(gp = gpar(fill = "#05070A", col = NA, alpha = 0.25))
grid.rect(y = 0, height = 0.72, just = "bottom",
          gp = gpar(col = NA, fill = linearGradient(c("#05070AFF", "#05070AE0", "#05070A00"), stops = c(0, 0.45, 1), x1 = 0.5, y1 = 0, x2 = 0.5, y2 = 1)))

# Deadline pill + CLOSED? stamp
grid.roundrect(0.5, 0.93, 0.7, 0.05, r = unit(0.5, "snpc"), gp = gpar(fill = news$red, col = NA))
ntxt("DEADLINE: FRIDAY AT MIDNIGHT", 0.5, 0.93, 15)
pushViewport(viewport(0.5, 0.75, width = 0.62, height = 0.11, angle = -10))
grid.roundrect(width = 0.98, height = 0.92, r = unit(0.08, "snpc"), gp = gpar(fill = NA, col = news$red, lwd = 7))
ntxt("CLOSED?", 0.5, 0.5, 44, news$red)
popViewport()

stxt("THE GOVERNMENT", 0.5, 0.505, 30)
stxt("COULD SHUT DOWN", 0.5, 0.45, 30, news$yellow)

stxt(sprintf("Senate vote: %d yes, %d no. It needed %d.", senate_yes, senate_no, senate_needed), 0.5, 0.375, 14, face = "plain")
stxt(sprintf("%s TSA officers + %s air traffic controllers", comma(tsa_officers), comma(controllers)), 0.5, 0.325, 14, face = "plain")
stxt("would work without pay, right before holiday travel", 0.5, 0.29, 14, news$grey, "plain")
stxt("It would be the 4th shutdown since October 2025", 0.5, 0.235, 15, news$yellow)

grid.lines(c(0.06, 0.94), c(0.175, 0.175), gp = gpar(col = "#FFFFFF40", lwd = 1.5))
ntxt("Would a shutdown hit your paycheck or trip? 👇", 0.5, 0.135, 14)
ntxt("SixtyEight95", 0.06, 0.07, 14, just = "left")
ntxt("Real numbers on what life costs", 0.94, 0.07, 10, news$grey, "plain", just = "right")
ntxt("Sources: Senate & House votes Dec 9, 2026; Anadolu Agency; The Independent. Photo: Architect of the Capitol (public domain)",
     0.5, 0.03, 7.5, news$grey, "plain")
dev.off()
message("Saved shutdown-infographic.png")
