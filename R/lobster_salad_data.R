# Facts for the Nicky Hilton lobster salad post. Checked Dec 11, 2026.
# Story: Good Morning America and E! News (Dec 10, 2026). Told on "The Bossticks" podcast, Nov 30, 2026.
# Salad price: GMA says "a little over $50" on The Ivy's website; E! says $48. We use $50.
salad        <- 50
# Typical childcare worker pay: BLS OEWS May 2025 national median, via O*NET (39-9011)
nanny_wage   <- 16.82
# Nicky Hilton's estimated net worth: Celebrity Net Worth ($100 million, an estimate)
net_worth    <- 100e6
return_rate  <- 0.05       # our assumption: a typical 5% a year return

nanny_hours      <- salad / nanny_wage                       # ~3.0 hours of work per salad
earn_per_min     <- net_worth * return_rate / (365 * 24 * 60) # ~$9.51 a minute, around the clock
minutes_per_sal  <- salad / earn_per_min                     # ~5.3 minutes
salads_in_shift  <- round(nanny_hours * 60 * earn_per_min / salad)  # salads her money earns while the nanny works for one
