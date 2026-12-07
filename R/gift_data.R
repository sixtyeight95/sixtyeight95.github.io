# ---------------------------------------------------------------------------
# Holiday gift spending, 2026. Typed in from:
#   - Gallup, "Americans' Buying Plans Steady as Holiday Season Progresses" (Dec 4, 2026; Nov 4-19 survey, n = 1,002, +/- $82)
#   - Gallup, "Holiday Shopping Plans Point to Average Retail Year" (Nov 6, 2026; Oct 1-19 survey)
#   - Deloitte, 2026 holiday retail survey press release (Oct 15, 2026; n = 4,000, Aug 26 - Sep 10)
#   - NRF holiday forecast (Nov 2026)
# ---------------------------------------------------------------------------
gallup_avg      <- 1011   # average planned gift spending per adult, Nov 2026 (same as Oct)
gallup_moe      <- 82
gallup_buckets  <- tibble::tribble(
  ~bucket,                         ~share,
  "$1,000 or more",                 35,
  "$500 to $999",                   20,
  "Under $500",                     30,   # Gallup: "about three in 10"
  "Nothing / don't celebrate",       8)
vs_last_year    <- c(same = 55, less = 24, more = 19)   # % of adults, Nov 2026

deloitte_hh       <- 1654   # avg household holiday spending, 2026
deloitte_hh_2025  <- 1595
deloitte_goods    <- 988;  deloitte_goods_chg <- 10    # retail goods, % change
deloitte_activ    <- 666;  deloitte_activ_chg <- -4    # holiday activities, % change
experience_share  <- c(`2024` = 39, `2025` = 47, `2026` = 50)  # % planning to give an experience
self_gift         <- 299    # avg spending on gifts for yourself
rich_hh           <- 3607   # households earning $200K+

nrf_total_trn   <- 1.013    # NRF forecast, Nov-Dec retail sales, $ trillions
nrf_growth      <- 4.2
nrf_2025_bn     <- 972

cpi_yoy         <- 3.7      # CPI-U, Sep 2025 -> Sep 2026 (see economy_data.R)
