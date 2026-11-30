# ---------------------------------------------------------------------------
# Is the economy good or bad? The "on paper" numbers vs. the "at home" numbers.
# All from FRED:
#   A191RL1Q225SBEA  real GDP growth (quarterly, annualized)
#   UNRATE           unemployment rate
#   PCEC96           real (inflation-adjusted) consumer spending, monthly
#   PCEPILFE         core PCE price index (the Fed's preferred inflation gauge)
#   UMCSENT          University of Michigan consumer sentiment
#   AHETPI, CPIAUCSL average hourly earnings vs consumer prices (real wages)
# ---------------------------------------------------------------------------
gdp      <- get_fred("A191RL1Q225SBEA")
gdp_now  <- tail(gdp, 1)
unrate   <- get_fred("UNRATE");  unrate_now <- tail(unrate, 1)
real_pce <- get_fred("PCEC96") %>% mutate(chg = (value / lag(value) - 1) * 100)
pce_now  <- tail(real_pce, 1)
core     <- get_fred("PCEPILFE")
core_yoy <- core %>% mutate(yoy = (value / lag(value, 12) - 1) * 100) %>% tail(1)

sent     <- get_fred("UMCSENT")
sent_now <- tail(sent, 1)
sent_low <- sent %>% slice_min(value, n = 1, with_ties = FALSE)
sent_2019 <- sent %>% filter(year(date) == 2019) %>% summarise(mean(value)) %>% pull()
sent_low_before_2026 <- sent %>% filter(date < as.Date("2026-01-01")) %>% slice_min(value, n = 1, with_ties = FALSE)

wages <- inner_join(get_fred("AHETPI"), get_fred("CPIAUCSL"), by = "date", suffix = c("_wage", "_cpi")) %>%
  mutate(real = value_wage / value_cpi)
wage_pair <- wages %>% filter(date %in% as.Date(c("2025-09-01", "2026-09-01")))   # Oct 2025 CPI missing
real_wage_yoy <- (wage_pair$real[2] / wage_pair$real[1] - 1) * 100
nominal_wage_yoy <- (wage_pair$value_wage[2] / wage_pair$value_wage[1] - 1) * 100
cpi_yoy <- (wage_pair$value_cpi[2] / wage_pair$value_cpi[1] - 1) * 100
jobs <- get_fred("PAYEMS") %>% mutate(chg = value - lag(value))
jobs_now <- tail(jobs, 1)                                    # thousands of jobs added
