# ---------------------------------------------------------------------------
# What it costs to heat your home this winter.
#   BLS average retail prices (U.S. city average) via FRED:
#     APU000072620  utility (piped) natural gas, $ per therm
#     APU000072610  electricity, $ per kWh
#     APU000072511  fuel oil #2 (heating oil), $ per gallon
#   EIA Short-Term Energy Outlook, Nov 10, 2026 (wholesale natural gas outlook)
#   Household shares of heating fuel: U.S. Census Bureau, American Community Survey (approximate)
# Year-over-year uses September vs September (October 2025 was never published).
# ---------------------------------------------------------------------------
heat_ids <- tribble(~fuel, ~id, ~unit, ~qty, ~qty_label,
  "Natural gas", "APU000072620", "therm", 100, "100 therms",
  "Electricity", "APU000072610", "kWh", 1000, "1,000 kWh",
  "Heating oil", "APU000072511", "gallon", 200, "a 200-gallon fill-up")

heat <- heat_ids %>% mutate(stats = map(id, function(s) {
  d <- get_fred(s)
  w <- d %>% mutate(winter = ifelse(month(date) >= 10, year(date), year(date) - 1)) %>%
    filter(month(date) %in% c(10, 11, 12, 1, 2, 3))
  tibble(now = tail(d$value, 1), now_date = tail(d$date, 1),
         sep_now = d$value[d$date == as.Date("2026-09-01")],
         sep_last = d$value[d$date == as.Date("2025-09-01")],
         winter_2019 = mean(w$value[w$winter == 2019]))
})) %>% unnest(stats) %>%
  mutate(yoy = (sep_now / sep_last - 1) * 100,
         since_2019 = (now / winter_2019 - 1) * 100,
         cost_now = qty * sep_now, cost_last = qty * sep_last)    # September vs September

heat_history <- heat_ids %>% mutate(d = map(id, get_fred)) %>% unnest(d) %>%
  mutate(winter = ifelse(month(date) >= 10, year(date), year(date) - 1)) %>%
  filter(month(date) %in% c(10, 11, 12, 1, 2, 3), winter >= 2015, winter <= 2025) %>%
  group_by(fuel, winter) %>% summarise(price = mean(value), .groups = "drop")

share_gas <- "about half"; share_elec <- "about 4 in 10"; share_oil <- "about 1 in 25"
henry_hub_winter <- 2.87      # EIA: $/MMBtu wholesale, Nov-Mar, 16% below last month's forecast
