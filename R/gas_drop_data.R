# ---------------------------------------------------------------------------
# Gas just fell to its lowest price since early March 2026.
#   FRED GASREGW: EIA U.S. regular gasoline, all formulations, weekly (Mondays), $/gallon
# ---------------------------------------------------------------------------
gas <- get_fred("GASREGW")
gas_now   <- tail(gas, 1)                                    # latest week
gas_2026  <- gas %>% filter(date >= as.Date("2026-01-01"))
gas_peak  <- gas_2026 %>% slice_max(value, n = 1, with_ties = FALSE)
gas_year_ago <- gas %>% filter(date <= gas_now$date - 364) %>% tail(1)
# last week at or below today's price, before the recent slide
gas_last_this_low <- gas %>% filter(value <= gas_now$value, date < gas_now$date - 60) %>% tail(1)

# consecutive weekly declines up to the latest week
streak <- local({
  v <- rev(gas$value); n <- 0
  for (i in seq_len(length(v) - 1)) if (v[i] < v[i + 1]) n <- n + 1 else break
  n
})

tank <- 15                                                   # gallons in a typical fill-up
fill_now  <- gas_now$value * tank
fill_peak <- gas_peak$value * tank
fill_year <- gas_year_ago$value * tank
drop_from_peak <- gas_peak$value - gas_now$value
vs_year        <- gas_now$value - gas_year_ago$value

# The slide started from a second peak in late September, so measure the drop from there.
recent_high      <- gas[nrow(gas) - streak, ]                # week before the streak of declines began
drop_from_recent <- recent_high$value - gas_now$value
fill_recent      <- recent_high$value * tank
