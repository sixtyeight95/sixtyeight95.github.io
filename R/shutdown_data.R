# Facts for the Dec 2026 shutdown post. Checked Dec 10, 2026 (late morning ET).
# Sources: Anadolu Agency via anews.com.tr (Dec 10), The Independent via Yahoo News (Dec 9),
#          Wikipedia "2026 United States federal government shutdowns".
deadline_text   <- "Friday at midnight"          # funding runs out end of Fri Dec 11; lapse would start Sat Dec 12
senate_yes      <- 45; senate_no <- 50; senate_needed <- 60   # Dec 9 cloture vote on the stopgap (H.R. 2913)
house_yes       <- 344; house_no <- 74                        # House-passed stopgap, Dec 9
stopgap_through <- "March 19"                                 # 2027
tsa_officers    <- 50000                                      # keep working without regular pay
controllers     <- 11000                                      # air traffic controllers, same

# Shutdowns since fall 2025 (start, end, label)
shutdowns <- tibble::tribble(
  ~start,                 ~end,                   ~label,           ~days, ~partial,
  as.Date("2025-10-01"),  as.Date("2025-11-12"),  "Oct 2025",        43,   FALSE,
  as.Date("2026-01-31"),  as.Date("2026-02-03"),  "Jan 2026",         4,   FALSE,
  as.Date("2026-02-14"),  as.Date("2026-04-30"),  "Feb 2026",        76,   TRUE    # Homeland Security only
)
