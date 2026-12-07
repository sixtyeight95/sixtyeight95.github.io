# ---------------------------------------------------------------------------
# 2026 holiday shipping deadlines (for delivery by Dec 24/25) and holiday return windows.
# Typed in from:
#   - USPS, "2026 Holiday Shipping Deadlines" (usps.com/holiday/holiday-shipping-dates.htm), read Dec 7, 2026
#   - UPS and FedEx dates as reported by news outlets (NBC Washington, Yahoo, LiveNow Fox), Dec 2026;
#     the carriers' own pages could not be read, so these are labeled "as reported"
#   - Return policies as reported by retail news (TheStreet, Yahoo Finance), Nov 2026
# ---------------------------------------------------------------------------
ship <- tibble::tribble(
  ~carrier, ~service,                         ~date,                     ~speed,
  "USPS",   "Ground Advantage / First-Class", as.Date("2026-12-17"),     "slowest",
  "USPS",   "Priority Mail",                  as.Date("2026-12-18"),     "medium",
  "USPS",   "Priority Mail Express",          as.Date("2026-12-19"),     "fastest",
  "UPS",    "3 Day Select",                   as.Date("2026-12-21"),     "medium",
  "UPS / FedEx", "2-day air",                 as.Date("2026-12-22"),     "medium",
  "UPS / FedEx", "Overnight",                 as.Date("2026-12-23"),     "fastest")
intl_deadline         <- "December 9"    # USPS First-Class & Priority Mail International (already passed by Dec 13)
intl_express_deadline <- "December 16"   # USPS Priority Mail Express International
military_deadline     <- "December 9"    # USPS First-Class / Priority to most APO/FPO/DPO

returns <- tibble::tribble(
  ~store,    ~bought,              ~return_by,       ~note,
  "Amazon",  "Nov 1 - Dec 31",     "Jan 31, 2027",   "Apple products: Jan 15",
  "Walmart", "Oct 1 - Dec 31",     "Jan 31, 2027",   "Marketplace sellers may differ",
  "Target",  "Nov 1 - Dec 24",     "Jan 8 - 24, 2027", "Extended for electronics and some other items; varies by category")
