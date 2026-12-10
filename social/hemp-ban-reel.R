# Reel: federal hemp THC ban starts Friday (hemp-ban-reel.mp4, 1080 x 1920, ~30 s) + hemp-ban-cover.png
# Photo: "Close-Up of Cannabis Plant in Sunlight", Wikimedia Commons, CC0 (public domain dedication).
# Run from this folder:  source("hemp-ban-reel.R")
source("../R/fred.R")
source("../R/reel_helpers.R")
source("../R/news_style.R")
source("../R/hemp_ban_data.R")

photo <- as.raster(png::readPNG("photos/hemp-portrait.png"))
SECONDS <- 30

draw_frame <- function(t, cover = FALSE) {
  photo_bg(photo, t, SECONDS, dark = if (cover) 0.3 else 0.3 + 0.35 * appear(t, 4.3, 0.6))

  # 1. Hook (0-4.5): BANNED stamp slams onto the plant
  a <- if (cover) 1 else fade(t, -1, 4.5)
  pill("STARTS FRIDAY, DEC. 11", 0.5, 0.88, 0.66, 0.042, news$red, 24, a)
  s <- if (cover) 1 else 1 + 0.6 * (1 - ease((t - 0.3) / 0.35))
  stamp("BANNED", 0.5, 0.62, s, a * (if (cover) 1 else appear(t, 0.3, 0.15)), w = 0.7, size = 58)
  stxt("THC GUMMIES, DRINKS", 0.5, 0.42, 40, alpha = a)
  stxt("& VAPES", 0.5, 0.375, 40, news$yellow, alpha = a)
  stxt("Here's what the federal hemp ban changes.", 0.5, 0.325, 24, face = "plain",
       alpha = a * (if (cover) 1 else appear(t, 1.4)))
  if (cover) { stxt("SixtyEight95", 0.5, 0.06, 22, news$grey); return(invisible()) }
  pushViewport(viewport(y = 0.44))

  # 2. The new limit (4.5-10)
  a <- fade(t, 4.5, 10)
  stxt("THE NEW LIMIT", 0.5, 0.80, 36, news$yellow, alpha = a)
  stxt(paste0(limit_mg, " mg"), 0.5, 0.67, 120, alpha = a * appear(t, 4.9))
  stxt("of THC per CONTAINER", 0.5, 0.57, 40, alpha = a * appear(t, 5.6))
  stxt("Not per gummy or can. The whole package.", 0.5, 0.51, 26, news$grey, "plain", alpha = a * appear(t, 6.6))

  # 3. 25x (10-15.5): one gummy vs the limit
  a <- fade(t, 10, 15.5)
  stxt("ONE TYPICAL 10 mg GUMMY", 0.5, 0.80, 34, alpha = a)
  k <- ease((t - 10.4) / 1.4)
  stxt(paste0(round(gummy_mg / limit_mg * k), "×"), 0.5, 0.67, 150, news$red, alpha = a)
  stxt("the legal limit for the WHOLE bag", 0.5, 0.57, 32, alpha = a * appear(t, 11.6))
  # 25 dots = 25 legal limits in one gummy
  for (i in 0:24) {
    cx <- 0.5 + ((i %% 5) - 2) * 0.07; cy <- 0.47 - (i %/% 5) * 0.04
    grid.circle(cx, cy, r = 0.013, gp = gpar(fill = if (i == 0) news$green else news$yellow, col = NA,
                                             alpha = a * appear(t, 12 + i * 0.05, 0.2)))
  }
  stxt("Each dot = 0.4 mg, the limit for a whole container", 0.5, 0.26, 22, news$green, "plain", alpha = a * appear(t, 13.6))

  # 4. What's hit (15.5-21)
  a <- fade(t, 15.5, 21)
  stxt("WHAT'S AFFECTED", 0.5, 0.80, 40, news$yellow, alpha = a)
  rows <- list(c("✗", "THC drinks & seltzers", news$red),
               c("✗", "Gummies, edibles & vapes", news$red),
               c("!", "Some CBD with trace THC", news$yellow),
               c("✓", "Dispensaries (state law)", news$green))
  for (i in seq_along(rows)) {
    r <- rows[[i]]; y <- 0.70 - (i - 1) * 0.075; ai <- a * appear(t, 15.9 + (i - 1) * 0.7)
    stxt(r[1], 0.11, y, 52, r[3], alpha = ai)
    stxt(r[2], 0.19, y, 30, just = "left", alpha = ai)
  }
  stxt("Sold at gas stations, smoke shops,\nbars and grocery stores nationwide", 0.5, 0.36, 26, news$grey, "plain",
       alpha = a * appear(t, 18.8))

  # 5. The money (21-25.5)
  a <- fade(t, 21, 25.5)
  stxt("A BIG BUSINESS", 0.5, 0.80, 36, news$yellow, alpha = a)
  k <- ease((t - 21.3) / 1.3)
  stxt(sprintf("$%.1f BILLION", market_bn * k), 0.5, 0.69, 66, alpha = a)
  stxt("U.S. hemp products, industry estimate", 0.5, 0.62, 26, news$grey, "plain", alpha = a)
  stxt(sprintf("In North Carolina, hemp THC sales\n($%.2fB) nearly matched liquor stores", nc_sales_bn), 0.5, 0.52, 26,
       alpha = a * appear(t, 22.6))
  stxt("Some stores already stopped restocking.", 0.5, 0.42, 26, news$red, alpha = a * appear(t, 23.6))

  # 6. Can it be stopped? (25.5-29)
  a <- fade(t, 25.5, 29)
  stxt("CAN IT BE STOPPED?", 0.5, 0.80, 40, news$yellow, alpha = a)
  stxt("Not by the funding bills\nCongress is voting on now.", 0.5, 0.70, 34, alpha = a)
  stxt("Some lawmakers want a 1-year delay.\nOthers want it now, citing kids' access.", 0.5, 0.58, 28, news$grey, "plain",
       alpha = a * appear(t, 26.4))

  # 7. CTA (29+)
  a <- appear(t, 29, 0.3)
  stxt("Good call or\ngovernment overreach?", 0.5, 0.66, 46, alpha = a)
  stxt("Tell us below 👇", 0.5, 0.55, 40, news$yellow, alpha = a)
  stxt("Follow SixtyEight95 for real numbers on what life costs", 0.5, 0.47, 22, news$grey, "plain", alpha = a)
  popViewport()

  stxt("Sources: CNBC, WRAL, Marijuana Moment  ·  Photo: Wikimedia Commons (CC0)", 0.5, 0.03, 14, news$grey, "plain")
}

agg_png("hemp-ban-cover.png", width = 1080, height = 1920, res = 144); draw_frame(0, cover = TRUE); dev.off()
if (!identical(Sys.getenv("COVER_ONLY"), "1")) render_reel(draw_frame, "hemp-ban-reel.mp4", seconds = SECONDS + 1.5)
