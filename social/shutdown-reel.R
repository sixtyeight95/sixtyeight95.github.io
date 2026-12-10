# Reel: government shutdown deadline (shutdown-reel.mp4, 1080 x 1920, 30 s) + shutdown-cover.png
# Photo background: U.S. Capitol, Architect of the Capitol (public domain), via Wikimedia Commons.
# Run from this folder:  source("shutdown-reel.R")
source("../R/fred.R")
source("../R/reel_helpers.R")
source("../R/news_style.R")
source("../R/shutdown_data.R")

photo <- as.raster(png::readPNG("photos/capitol-portrait.png"))
SECONDS <- 30

# text with a soft drop shadow so it reads on top of the photo
stxt <- function(label, x, y, size, color = news$white, face = "bold", just = "center", alpha = 1) {
  if (alpha <= 0) return(invisible())
  off <- 0.0025
  ntxt(label, x + off, y - off * 0.56, size, "#000000", face, just, alpha * 0.7)
  ntxt(label, x, y, size, color, face, just, alpha)
}
pill <- function(label, x, y, w, h, fill, size, alpha = 1, color = news$white) {
  if (alpha <= 0) return(invisible())
  grid.roundrect(x, y, w, h, r = unit(0.5, "snpc"), gp = gpar(fill = fill, col = NA, alpha = alpha))
  ntxt(label, x, y, size, color, alpha = alpha)
}
stamp <- function(label, x, y, scale, alpha, angle = -10) {
  if (alpha <= 0) return(invisible())
  pushViewport(viewport(x, y, width = 0.74 * scale, height = 0.1 * scale, angle = angle))
  grid.roundrect(width = 0.98, height = 0.92, r = unit(0.08, "snpc"),
                 gp = gpar(fill = NA, col = news$red, lwd = 9 * scale, alpha = alpha))
  ntxt(label, 0.5, 0.5, 64 * scale, news$red, alpha = alpha)
  popViewport()
}
comma <- function(x) format(x, big.mark = ",")

draw_frame <- function(t, cover = FALSE) {
  grid.newpage()
  # Background: the Capitol, slowly pushing in; darker once the facts start
  z <- 1 + 0.12 * min(t, SECONDS) / SECONDS
  grid.raster(photo, x = 0.5, y = 0.5 + 0.03 * (z - 1), width = z, height = z, interpolate = TRUE)
  dark <- if (cover) 0.25 else 0.25 + 0.33 * appear(t, 4.3, 0.6)
  grid.rect(gp = gpar(fill = "#05070A", col = NA, alpha = dark))
  grid.rect(y = 0, height = 0.55, just = "bottom",
            gp = gpar(col = NA, fill = linearGradient(c("#05070AF2", "#05070A00"), x1 = 0.5, y1 = 0, x2 = 0.5, y2 = 1)))
  grid.rect(y = 1, height = 0.25, just = "top",
            gp = gpar(col = NA, fill = linearGradient(c("#05070AB0", "#05070A00"), x1 = 0.5, y1 = 1, x2 = 0.5, y2 = 0)))

  # 1. Hook (0-4.5): CLOSED stamp slams onto the Capitol
  a <- if (cover) 1 else fade(t, -1, 4.5)
  pill(paste0("DEADLINE: ", toupper(deadline_text)), 0.5, 0.88, 0.78, 0.042, news$red, 24, a)
  s <- if (cover) 1 else 1 + 0.6 * (1 - ease((t - 0.3) / 0.35))
  stamp("CLOSED?", 0.5, 0.62, s, a * (if (cover) 1 else appear(t, 0.3, 0.15)))
  stxt("THE GOVERNMENT", 0.5, 0.42, 48, alpha = a)
  stxt("COULD SHUT DOWN", 0.5, 0.375, 48, news$yellow, alpha = a)
  stxt("Here's what it means for you.", 0.5, 0.325, 24, face = "plain",
       alpha = a * (if (cover) 1 else appear(t, 1.4)))
  if (cover) { stxt("SixtyEight95", 0.5, 0.06, 22, news$grey); return(invisible()) }
  pushViewport(viewport(y = 0.44))   # facts scenes sit a little lower, centred in the safe area

  # 2. What happened (4.5-10)
  a <- fade(t, 4.5, 10)
  stxt("WHAT HAPPENED", 0.5, 0.80, 30, news$red, alpha = a)
  stxt("The Senate voted on a bill to\nkeep the government open", 0.5, 0.735, 30, face = "plain", alpha = a)
  k <- ease((t - 5.2) / 1.2)
  stxt(round(senate_yes * k), 0.3, 0.58, 110, news$green, alpha = a)
  stxt(round(senate_no * k), 0.7, 0.58, 110, news$red, alpha = a)
  stxt("YES", 0.3, 0.51, 30, alpha = a); stxt("NO", 0.7, 0.51, 30, alpha = a)
  pill(paste0("It needed ", senate_needed, " yes votes. It failed."), 0.5, 0.42, 0.8, 0.045, news$white, 26,
       a * appear(t, 7), color = "#05070A")

  # 3. Working without pay (10-15.5)
  a <- fade(t, 10, 15.5)
  stxt("WORKING WITHOUT PAY", 0.5, 0.80, 40, news$yellow, alpha = a)
  k <- ease((t - 10.5) / 1.3)
  stxt(comma(round(tsa_officers * k, -2)), 0.5, 0.68, 96, alpha = a)
  stxt("TSA airport security officers", 0.5, 0.62, 28, news$grey, "plain", alpha = a)
  stxt(comma(round(controllers * k, -2)), 0.5, 0.52, 96, alpha = a * appear(t, 11.2))
  stxt("air traffic controllers", 0.5, 0.46, 28, news$grey, "plain", alpha = a * appear(t, 11.2))
  stxt("...right before holiday travel", 0.5, 0.38, 34, news$yellow, alpha = a * appear(t, 12.8))

  # 4. Everyone else (15.5-20.5)
  a <- fade(t, 15.5, 20.5)
  stxt("WHAT ELSE HAPPENS", 0.5, 0.80, 40, news$yellow, alpha = a)
  rows <- list(c("✗", "Most other federal workers", "sent home without pay", news$red),
               c("✓", "Back pay", "usually comes after it ends", news$green),
               c("✓", "Social Security checks", "keep coming", news$green))
  for (i in seq_along(rows)) {
    r <- rows[[i]]; y <- 0.69 - (i - 1) * 0.105; ai <- a * appear(t, 15.9 + (i - 1) * 0.8)
    stxt(r[1], 0.12, y, 60, r[4], alpha = ai)
    stxt(r[2], 0.2, y + 0.017, 32, just = "left", alpha = ai)
    stxt(r[3], 0.2, y - 0.02, 28, news$grey, "plain", just = "left", alpha = ai)
  }

  # 5. Fourth in 14 months (20.5-25.5): timeline
  a <- fade(t, 20.5, 25.5)
  stxt("IT WOULD BE THE", 0.5, 0.80, 34, alpha = a)
  stxt("4TH SHUTDOWN", 0.5, 0.745, 64, news$red, alpha = a)
  stxt("since October 2025", 0.5, 0.69, 30, news$grey, "plain", alpha = a)
  x0 <- as.numeric(as.Date("2025-09-15")); x1 <- as.numeric(as.Date("2027-01-15"))
  px <- function(d) 0.08 + 0.84 * (as.numeric(d) - x0) / (x1 - x0)
  ty <- 0.53
  grid.lines(c(0.08, 0.92), c(ty, ty), gp = gpar(col = news$grey, lwd = 3, alpha = a))
  for (i in seq_len(nrow(shutdowns))) {
    sd <- shutdowns[i, ]; ai <- a * appear(t, 21 + (i - 1) * 0.6)
    w <- max(px(sd$end) - px(sd$start), 0.012)
    grid.rect(px(sd$start), ty, w, 0.05, just = "left",
              gp = gpar(fill = news$red, col = NA, alpha = ai * (if (sd$partial) 0.55 else 1)))
    lab_y <- if (i == 2) ty - 0.06 else ty + 0.06
    stxt(sd$label, px(sd$start) + w / 2, lab_y + 0.012, 28, alpha = ai)
    stxt(paste0(sd$days, " days", if (sd$partial) "*" else ""), px(sd$start) + w / 2, lab_y - 0.016, 22, news$grey, "plain", alpha = ai)
  }
  pulse <- 0.6 + 0.4 * sin(t * 8)
  ai <- a * appear(t, 23)
  grid.rect(px(as.Date("2026-12-12")), ty, 0.03, 0.05, gp = gpar(fill = news$yellow, col = NA, alpha = ai * pulse))
  stxt("Dec 2026?", px(as.Date("2026-12-12")) + 0.01, ty + 0.072, 28, news$yellow, just = "right", alpha = ai)
  stxt("*Homeland Security only", 0.5, 0.40, 20, news$grey, "plain", alpha = a * appear(t, 22.2))

  # 6. The way out (25.5-29)
  a <- fade(t, 25.5, 29)
  stxt("THE WAY OUT", 0.5, 0.80, 40, news$green, alpha = a)
  stxt(sprintf("The House already passed\na fix, %d to %d", house_yes, house_no), 0.5, 0.68, 40, alpha = a)
  stxt(paste0("It funds the government to ", stopgap_through, "."), 0.5, 0.57, 30, news$grey, "plain", alpha = a * appear(t, 26.3))
  stxt("Now the Senate has to pass it\nbefore Friday at midnight.", 0.5, 0.48, 32, news$yellow, alpha = a * appear(t, 27))

  # 7. CTA (29-30+, also held on the last frame)
  a <- appear(t, 29, 0.3)
  stxt("Would a shutdown hit\nyour paycheck or trip?", 0.5, 0.66, 44, alpha = a)
  stxt("Tell us below 👇", 0.5, 0.55, 40, news$yellow, alpha = a)
  stxt("Follow SixtyEight95 for real numbers on what life costs", 0.5, 0.47, 22, news$grey, "plain", alpha = a)

  popViewport()
  stxt("Sources: Anadolu Agency, The Independent  ·  Photo: Architect of the Capitol",
       0.5, 0.03, 16, news$grey, "plain")
}

agg_png("shutdown-cover.png", width = 1080, height = 1920, res = 144); draw_frame(0, cover = TRUE); dev.off()
render_reel(draw_frame, "shutdown-reel.mp4", seconds = SECONDS + 1.5)
