# ---------------------------------------------------------------------------
# 2027 ACA Marketplace health insurance: premiums and deadlines.
# Typed in from:
#   - KFF, "9 Things to Watch for the 2027 ACA Open Enrollment Period" (Nov 6, 2026)
#   - healthinsurance.org, "2027 ACA open enrollment: What's changing" (updated Nov 9, 2026)
# ---------------------------------------------------------------------------
bench_change_2027      <- 13    # % avg benchmark silver premium change, 2026 -> 2027 (KFF)
bench_change_hcgov     <- 11    # % in HealthCare.gov states
bench_change_sbm       <- 16    # % in states with their own marketplace
bench_change_2026      <- 26    # % avg benchmark change, 2025 -> 2026 (KFF)
bench_change_2025_2027 <- 42    # % cumulative, 2025 -> 2027 (KFF)
state_low  <- "Vermont (about 3%)";  state_high <- "Arizona (nearly 28%)"   # full-price changes
subsidized_share  <- 87         # % of enrollees with premium subsidies, early 2026
enrolled_2026_m   <- 19.2       # millions with coverage, Feb 2026 (KFF)
enrolled_drop_m   <- 2.6        # millions fewer than a year earlier
cbo_2027_m        <- 13.1       # CBO projected 2027 enrollment, millions
oop_max_2026 <- 10600; oop_max_2027 <- 12000   # individual out-of-pocket maximum
carriers_exiting  <- 11         # carriers leaving at least one state (as of Oct 29, 2026)
deadline_jan1     <- "December 15"   # sign up by this date for coverage starting Jan 1 (HealthCare.gov states)
oe_end            <- "January 15"    # open enrollment ends in HealthCare.gov states
