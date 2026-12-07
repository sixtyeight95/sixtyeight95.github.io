# Infographic: health insurance deadline reminder (aca-deadline-infographic.png, 1080 x 1350)
# Run from this folder:  source("aca-deadline-infographic.R")
source("../R/fred.R")
source("../R/aca_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}

agg_png("aca-deadline-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("BUY YOUR OWN\nHEALTH INSURANCE?", 0.5, 0.92, 24, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.862, 0.862), gp = gpar(col = brand$amber, lwd = 4))
txt("HealthCare.gov and state Marketplace plans", 0.5, 0.835, 10.5, brand$mint)

txt("DEC 15", 0.5, 0.75, 54, brand$red, "bold")
txt("Pick a plan by then for coverage that starts January 1.", 0.5, 0.685, 12, brand$white, "bold")

grid.rect(x = 0.5, y = 0.545, width = 0.88, height = 0.18, gp = gpar(fill = brand$band, col = NA))
txt("WHY YOU SHOULDN'T JUST AUTO-RENEW", 0.5, 0.61, 11.5, brand$amber, "bold")
lines <- c(paste0("Full prices are up ", bench_change_2027, "% for 2027, after +", bench_change_2026, "% this year."),
           paste0(carriers_exiting, " insurers are leaving at least one state. Your plan may be gone."),
           "Your subsidy is based on your income. Update it if it changed.",
           "The out-of-pocket max rises to $12,000 (was $10,600).")
for (i in 1:4) txt(lines[i], 0.5, 0.575 - (i - 1) * 0.033, 9.8, brand$white)

txt("DO THIS BEFORE DEC 15", 0.5, 0.405, 12, brand$mint, "bold")
steps <- c("1. Log in to HealthCare.gov or your state's exchange",
           "2. Update your income and household",
           "3. Compare total cost, not just the monthly price",
           "4. Check your doctors and prescriptions",
           "5. Pick a plan")
for (i in 1:5) txt(steps[i], 0.18, 0.365 - (i - 1) * 0.035, 10.5, brand$white, just = "left")

txt(paste0("Missed it? Most HealthCare.gov states stay open until ", oe_end, ", but coverage starts later."), 0.5, 0.17, 9.3, brand$muted)
txt("Some state-run exchanges use different dates. Free help: 1-800-318-2596.", 0.5, 0.145, 9.3, brand$muted)

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: KFF (Nov 2026); HealthCare.gov; healthinsurance.org", 0.5, 0.012, 7.5, brand$muted)
dev.off(); message("Saved aca-deadline-infographic.png")
