# ---------------------------------------------------------------------------
# Unused gift cards. Typed in from:
#   - Bankrate, "Survey: 43% of Americans Have At Least One Unused Gift Card" (Sep 23, 2024;
#     YouGov, Aug 19-21, 2024, n = 2,373 adults). This is Bankrate's latest published gift card survey.
#   - NRF Thanksgiving weekend survey release (Nov 19, 2026; Prosper, Oct 30 - Nov 9, n = 7,956)
#   - CFPB, "Giving or receiving gift cards? Know the terms" (federal CARD Act gift card rules)
# ---------------------------------------------------------------------------
unused_share   <- 43      # % of U.S. adults with at least one unused gift card, voucher or store credit
unused_avg     <- 244     # average unused value among those who have one
unused_median  <- 100
unused_history <- tibble::tribble(~year, ~avg,
  2021, 116,
  2022, 175,
  2023, 187,
  2024, 244)
lost_money     <- 34      # % who have lost money on a gift card
lost_expired   <- 20
lost_lost      <- 17
lost_closed    <- 12
gen_avg        <- c(Millennials = 332, `Gen X` = 255, Boomers = 227, `Gen Z` = 142)

nrf_give_share   <- 39    # % of holiday shoppers planning to give gift cards, 2026 (record low)
nrf_give_last    <- 43    # 2025
nrf_giftcard_bn  <- 26.8  # $ billions, lowest since 2015
top_card_type    <- "restaurants"; top_card_share <- 26
