# Reel for the Christmas tree post: tree-reel.mp4 (1080 x 1920, ~24 s)
# Run from this folder:  source("tree-reel.R")
source("../R/fred.R")
source("../R/tree_data.R")
source("../R/reel_helpers.R")
pine <- "#3FA66B"

draw_frame <- function(t) {
  background()
  a <- fade(t, 0, 3.5)
  txt("Real tree", 0.5, 0.64, 64, pine, "bold", a)
  txt("or", 0.5, 0.56, 40, brand$white, "plain", a)
  txt("fake tree?", 0.5, 0.48, 64, brand$amber, "bold", a * appear(t, 1))
  txt("Let's settle it with data.", 0.5, 0.38, 32, brand$white, "bold", a * appear(t, 2))

  a <- fade(t, 3.5, 10)
  txt("CHEAPER?", 0.5, 0.74, 40, brand$amber, "bold", a)
  txt(paste0("Real trees start\naround $", real_tree_price, " a year"), 0.5, 0.64, 40, brand$white, "bold", a)
  txt("A fake tree pays for itself in:", 0.5, 0.53, 30, brand$muted, "plain", a * appear(t, 4.8))
  for (i in 1:3) txt(paste0("$", breakeven$price[i], " tree → ", formatC(breakeven$years[i], format = "f", digits = 1), " years"),
                     0.5, 0.46 - (i - 1) * 0.06, 38, brand$white, "bold", a * appear(t, 5.2 + i * 0.6))

  a <- fade(t, 10, 15.5)
  txt("GREENER?", 0.5, 0.72, 40, brand$amber, "bold", a)
  txt(paste0("Keep a fake tree\n", lca_breakeven_yrs, "+ years and it\ncomes out ahead"), 0.5, 0.58, 46, brand$white, "bold", a * appear(t, 10.5))
  txt("(per a study paid for by\nthe fake tree industry 👀)", 0.5, 0.43, 30, brand$muted, "plain", a * appear(t, 12.2))

  a <- fade(t, 15.5, 21)
  txt("Team Real Tree:", 0.5, 0.72, 40, pine, "bold", a)
  txt(paste0(format(farms, big.mark = ","), " U.S. farms\n", seedlings_per_tree, " seedlings planted\nfor every tree cut"), 0.5, 0.59, 40, brand$white, "bold", a * appear(t, 16))
  txt(paste0("But ", share_artificial, "% of homes\ngo fake."), 0.5, 0.42, 44, brand$amber, "bold", a * appear(t, 17.8))

  end_card(t, 21)
  txt("Data: ACTA & Ipsos; NCTA; ABC News", 0.5, 0.05, 18, brand$muted)
}
render_reel(draw_frame, "tree-reel.mp4", seconds = 24)
