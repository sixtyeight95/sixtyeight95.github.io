# ---------------------------------------------------------------------------
# Real vs. fake Christmas tree: cost and environment. Typed in from:
#   - ABC News (via iHeartRadio, Nov 24, 2026): real trees "starting at around $90";
#     Real Christmas Tree Board: 90%+ of growers not raising wholesale prices
#   - American Christmas Tree Association (ACTA): artificial prices up 10-15% over two seasons;
#     Ipsos survey for ACTA, Oct 23-25, 2026 (n = 1,017)
#   - ACTA 2018 life cycle assessment landing page (industry-funded): artificial tree comes out
#     ahead on environmental impact if reused at least 5 years; average use is about 10 years
#   - National Christmas Tree Association, Quick Tree Facts
# ---------------------------------------------------------------------------
real_tree_price     <- 90      # $ per year, typical starting price (2026)
growers_holding     <- 90      # % of growers not raising wholesale prices
fake_price_increase <- "10–15%" # over the past two seasons
fake_prices <- c(150, 300, 500) # example artificial tree prices
breakeven <- tibble(price = fake_prices, years = price / real_tree_price)

share_artificial   <- 83   # % of tree-displaying households with an artificial tree (incl. 5% with both)
share_both         <- 5
lca_breakeven_yrs  <- 5    # years of reuse for artificial to beat real (ACTA-funded LCA)
avg_fake_life_yrs  <- 10
keep_5_yrs <- 13; keep_6_10_yrs <- 27   # % of artificial-tree owners (Ipsos for ACTA)

real_sold_m       <- "25–30"  # million real trees sold per year
farms             <- 15000
years_to_grow     <- 7
seedlings_per_tree <- "1 to 3"
trees_growing_m   <- 350
