# Infographic: 2027 health insurance premiums (aca-infographic.png, 1080 x 1350)
# Run from this folder:  source("aca-infographic.R")
source("../R/fred.R")
source("../R/aca_data.R")
library(ragg)
library(grid)

txt <- function(label, x, y, size, color = brand$white, face = "plain", just = "center") {
  grid.text(label, x = x, y = y, just = just,
            gp = gpar(fontfamily = brand$font, fontsize = size, col = color, fontface = face, lineheight = 1))
}

agg_png("aca-infographic.png", width = 1080, height = 1350, res = 144)
grid.newpage(); grid.rect(gp = gpar(fill = brand$navy, col = NA))
txt("BUYING YOUR OWN HEALTH\nINSURANCE FOR 2027?", 0.5, 0.92, 24, face = "bold")
grid.lines(x = c(0.4, 0.6), y = c(0.862, 0.862), gp = gpar(col = brand$amber, lwd = 4))
txt("What's changing on the ACA Marketplace (HealthCare.gov and state exchanges).", 0.5, 0.835, 10.5, brand$mint)

txt(paste0("+", bench_change_2027, "%"), 0.5, 0.75, 52, brand$red, "bold")
txt("average increase in the full price of a benchmark plan for 2027", 0.5, 0.69, 11, brand$white, "bold")
txt(paste0("On top of +", bench_change_2026, "% last year. That's +", bench_change_2025_2027, "% in two years."), 0.5, 0.66, 10.5, brand$muted)

tiles <- tribble(~x, ~value, ~label, ~col,
  0.2, paste0(subsidized_share, "%"), "of enrollees get help\npaying (subsidies rise\nwith premiums)", brand$mint,
  0.5, "$12,000", "new yearly out-of-pocket\nmax for one person\n(was $10,600)", brand$amber,
  0.8, "Nearly half", "of states are losing\nat least one insurer", brand$amber)
for (i in 1:3) {
  txt(tiles$value[i], tiles$x[i], 0.58, 24, tiles$col[i], "bold")
  txt(tiles$label[i], tiles$x[i], 0.51, 9.3, brand$muted)
}

grid.rect(x = 0.5, y = 0.355, width = 0.88, height = 0.15, gp = gpar(fill = brand$band, col = NA))
txt("WHO GETS HIT HARDEST", 0.5, 0.405, 11.5, brand$amber, "bold")
txt("People earning more than 4x the poverty line (roughly $63,000+ for one person,\n$129,000+ for a family of four) get no subsidy and pay the full price.",
    0.5, 0.35, 9.5, brand$white)
txt(paste0("Full-price changes range from ", state_low, " to ", state_high, "."), 0.5, 0.3, 9.3, brand$muted)

txt("DON'T MISS IT", 0.5, 0.235, 12, brand$red, "bold")
txt(paste0("Sign up by ", deadline_jan1, " for coverage that starts January 1."), 0.5, 0.2, 12, brand$white, "bold")
txt(paste0("Open enrollment ends ", oe_end, " in most HealthCare.gov states. Some state exchanges differ."), 0.5, 0.17, 9.3, brand$muted)
txt("Even if you're happy with your plan, log in and compare. Your plan may be leaving.", 0.5, 0.125, 9.8, brand$mint, "bold")

grid.rect(x = 0.5, y = 0.04, width = 1, height = 0.08, gp = gpar(fill = brand$band, col = NA))
txt("SixtyEight95", 0.05, 0.048, 15, brand$white, "bold", just = "left")
txt("Full story: sixtyeight95.github.io", 0.95, 0.048, 12, brand$mint, just = "right")
txt("Data: KFF (Nov 2026); healthinsurance.org; HHS poverty guidelines", 0.5, 0.012, 7.5, brand$muted)
dev.off(); message("Saved aca-infographic.png")
