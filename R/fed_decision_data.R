# ---------------------------------------------------------------------------
# The Fed raised rates on Dec 9, 2026. What it means in plain English.
#   Federal Reserve FOMC statement and implementation note (Dec 9, 2026)
#   Federal Reserve Summary of Economic Projections, Table 1 medians (Dec 9, 2026)
#   CNBC live coverage (Dec 9, 2026): second hike of 2026, first in September
#   FRED: MORTGAGE30US, TERMCBCCINTNS, TERMCBAUTO48NS, UNRATE, PAYEMS
#   Savings rates: FDIC national rates (Nov 16, 2026); top online savings ~4.5% (Fortune, Nov 26, 2026)
# ---------------------------------------------------------------------------
mortgage <- tail(get_fred("MORTGAGE30US"), 1)
card     <- tail(get_fred("TERMCBCCINTNS"), 1)
car      <- tail(get_fred("TERMCBAUTO48NS"), 1)
unrate   <- tail(get_fred("UNRATE"), 1)
jobs     <- get_fred("PAYEMS") %>% mutate(chg = value - lag(value)) %>% tail(1)

range_old  <- "3.75%–4.00%"
range_new  <- "4.00%–4.25%"
hike       <- 0.25
hikes_2026 <- 2            # September and December
vote       <- "12-0"
prime_new  <- 7.25         # banks' prime rate is conventionally the top of the Fed range + 3 points

# Fed officials' median projections (SEP, Dec 9, 2026)
proj <- tibble::tribble(~year, ~rate,
  "End of 2026", 4.1,
  "End of 2027", 4.6,
  "End of 2028", 4.1,
  "Long run",    3.4)
pce_2026_proj <- 3.7       # PCE inflation, 2026 median projection
inflation_goal <- 2

# Everyday math
card_balance   <- 5000
card_cost_hike <- card_balance * hike / 100          # extra interest per year from this hike
card_cost_year <- card_balance * hike * hikes_2026 / 100
savings_avg <- 0.39; top_savings <- 4.5; stash <- 10000
interest_avg <- stash * savings_avg / 100
interest_top <- stash * top_savings / 100
