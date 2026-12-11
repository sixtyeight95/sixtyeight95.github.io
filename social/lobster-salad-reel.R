# Reel: Nicky Hilton's $50 lobster salad, by the numbers (lobster-salad-reel.mp4, 1080 x 1920, ~47 s) + cover
# Slow pacing on purpose: ~7 s per screen, few words, so people can read it.
# Photo: Myles Kalus Anak Jihem, Wikimedia Commons, CC BY-SA 4.0 (cropped, text added).
# Run from this folder:  source("lobster-salad-reel.R")
source("../R/fred.R")
source("../R/reel_helpers.R")
source("../R/news_style.R")
source("../R/lobster_salad_data.R")

photo <- as.raster(png::readPNG("photos/nicky-portrait.png"))
SECONDS <- 46
money <- function(x) sprintf("$%.2f", x)
sc <- function(t, s, e) fade(t, s, e, len = 0.6)   # slower fades than usual

draw_frame <- function(t, cover = FALSE) {
  photo_bg(photo, t, SECONDS, dark = if (cover) 0.1 else 0.1 + 0.55 * appear(t, 6.5, 0.8))

  # 1. Hook (0-7)
  a <- if (cover) 1 else sc(t, -1, 7)
  pill("THE $50 LOBSTER SALAD", 0.5, 0.9, 0.62, 0.042, news$red, 24, a)
  stxt("NICKY HILTON WAS", 0.5, 0.31, 44, alpha = a)
  stxt("\"EMBARRASSED\"", 0.5, 0.26, 50, news$yellow, alpha = a)
  stxt("by what her nanny ordered", 0.5, 0.21, 32, face = "plain", alpha = a * (if (cover) 1 else appear(t, 1)))
  if (cover) { stxt("SixtyEight95", 0.5, 0.07, 22, news$grey); return(invisible()) }

  # 2. What happened (7-14)
  a <- sc(t, 7, 14)
  stxt("WHAT HAPPENED", 0.5, 0.74, 34, news$yellow, alpha = a)
  stxt("She offered to bring\nher nanny lunch\nfrom The Ivy.", 0.5, 0.62, 44, alpha = a * appear(t, 7.4))
  stxt("The nanny picked\nthe lobster salad.", 0.5, 0.46, 44, news$yellow, alpha = a * appear(t, 9))
  stxt("Hilton told it on a podcast\nas a story about manners.", 0.5, 0.33, 30, news$grey, "plain", alpha = a * appear(t, 10.6))

  # 3. Nanny math (14-21)
  a <- sc(t, 14, 21)
  stxt("A TYPICAL CHILDCARE WORKER", 0.5, 0.74, 28, news$yellow, alpha = a)
  stxt(paste0(money(nanny_wage), " an hour"), 0.5, 0.66, 48, alpha = a * appear(t, 14.4))
  stxt("works about", 0.5, 0.57, 32, face = "plain", alpha = a * appear(t, 15.6))
  stxt(sprintf("%.0f HOURS", nanny_hours), 0.5, 0.49, 110, news$red, alpha = a * appear(t, 16))
  stxt("to pay for that salad", 0.5, 0.41, 36, alpha = a * appear(t, 16.6))

  # 4. Her math (21-29)
  a <- sc(t, 21, 29)
  stxt("NICKY HILTON'S NET WORTH", 0.5, 0.74, 32, news$yellow, alpha = a)
  stxt("$100 MILLION", 0.5, 0.67, 64, alpha = a * appear(t, 21.4))
  stxt("(estimate)", 0.5, 0.62, 24, news$grey, "plain", alpha = a * appear(t, 21.4))
  stxt("At a normal 5% a year, that money\nearns about this much on its own:", 0.5, 0.54, 30, face = "plain", alpha = a * appear(t, 22.8))
  stxt(paste0(money(earn_per_min), " A MINUTE"), 0.5, 0.45, 64, news$green, alpha = a * appear(t, 24.4))
  stxt("Day and night. Even while she sleeps.", 0.5, 0.39, 28, news$grey, "plain", alpha = a * appear(t, 25.6))

  # 5. The comparison (29-36): 34 salads appear
  a <- sc(t, 29, 36)
  stxt("WHILE THE NANNY WORKS", 0.5, 0.76, 34, alpha = a)
  stxt("3 hours for ONE salad...", 0.5, 0.715, 34, news$yellow, alpha = a)
  for (i in seq_len(salads_in_shift) - 1) {
    cx <- 0.5 + ((i %% 6) - 2.5) * 0.12; cy <- 0.63 - (i %/% 6) * 0.05
    stxt("🥗", cx, cy, 34, alpha = a * appear(t, 30 + i * 0.06, 0.2))
  }
  stxt(paste0("...her money earns ", salads_in_shift), 0.5, 0.29, 40, news$green, alpha = a * appear(t, 32.6))
  stxt("One lobster salad about every 5 minutes", 0.5, 0.245, 26, news$grey, "plain", alpha = a * appear(t, 33.4))

  # 6. The apology (36-41)
  a <- sc(t, 36, 41)
  stxt("AFTER DAYS OF BACKLASH...", 0.5, 0.66, 32, news$yellow, alpha = a)
  stxt("She apologized,\ncalling her story\n\"insensitive.\"", 0.5, 0.54, 48, alpha = a * appear(t, 36.5))

  # 7. CTA (41+)
  a <- appear(t, 41, 0.5)
  stxt("Fair backlash,\nor overblown?", 0.5, 0.62, 56, alpha = a)
  stxt("Tell us below 👇", 0.5, 0.5, 42, news$yellow, alpha = a * appear(t, 41.6))
  stxt("Follow SixtyEight95 for real numbers on what life costs", 0.5, 0.43, 20, news$grey, "plain", alpha = a * appear(t, 42.2))

  stxt("Sources: GMA, E! News, BLS, Celebrity Net Worth (est.)\nPhoto: Myles Kalus Anak Jihem, Wikimedia Commons, CC BY-SA 4.0",
       0.5, 0.035, 14, news$grey, "plain")
}

agg_png("lobster-salad-cover.png", width = 1080, height = 1920, res = 144); draw_frame(0, cover = TRUE); dev.off()
if (!identical(Sys.getenv("COVER_ONLY"), "1")) render_reel(draw_frame, "lobster-salad-reel.mp4", seconds = SECONDS + 1.5)
