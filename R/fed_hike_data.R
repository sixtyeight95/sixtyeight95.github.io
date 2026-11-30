# ---------------------------------------------------------------------------
# The Fed is expected to RAISE rates on Dec 9. What it means for you.
#   FRED: FEDFUNDS (effective fed funds), MORTGAGE30US (Freddie Mac 30-yr),
#         TERMCBAUTO48NS (48-month new car loan, banks), TERMCBCCINTNS (credit cards),
#         TB3MS (3-month Treasury bill)
#   FDIC National Rates (Nov 16, 2026): savings 0.39%, 12-month CD 1.81%
#   Top online savings rates "up to 4.70%" (Fortune, Nov 26, 2026)
#   Market odds: CME FedWatch via news reports, Nov 30, 2026 (~99% chance of a 0.25-point hike)
# ---------------------------------------------------------------------------
ff        <- get_fred("FEDFUNDS");       ff_now <- tail(ff, 1)
mortgage  <- tail(get_fred("MORTGAGE30US"), 1)
car       <- tail(get_fred("TERMCBAUTO48NS"), 1)
card      <- tail(get_fred("TERMCBCCINTNS"), 1)
tbill     <- tail(get_fred("TB3MS"), 1)

target_now  <- "3.75%–4.00%"
target_next <- "4.00%–4.25%"
fed_meeting <- "Wednesday, December 9"
hike_odds   <- 99
savings_avg <- 0.39
cd12_avg    <- 1.81
top_savings <- 4.5        # a typical top online savings rate (top offers reach ~4.7%)

stash <- 10000
interest_avg <- stash * savings_avg / 100
interest_top <- stash * top_savings / 100
card_balance <- 5000
hike_cost_card <- card_balance * 0.25 / 100     # extra interest per year from a 0.25-point hike
