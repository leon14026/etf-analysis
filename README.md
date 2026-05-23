# Canadian ETF Portfolio Risk-Return Analysis

Independent project analyzing six Canadian ETFs across equity, fixed income, international, and balanced asset classes to quantify the risk-adjusted benefit of diversification using R. May 2026.

------------------------------------------------------------------------

## Question

Does equal-weighting a diversified set of Canadian ETFs deliver better risk-adjusted returns than holding any single ETF? How does the diversification benefit depend on the market regime in the analysis window?

## Approach

Pulled five years of daily adjusted closing prices for six Canadian ETFs via `quantmod` from Yahoo Finance (Jan 4, 2021 to Apr 30, 2026). Computed annualized return, annualized volatility, Sharpe ratio, and maximum drawdown for each ETF using `PerformanceAnalytics`. Constructed an equal-weight, quarterly-rebalanced portfolio of all six holdings and compared its risk-adjusted return against the individual ETFs.

Risk-free rate proxy: 4% annual (converted to daily compounded), in line with Canadian short-term rates over the window.

## ETF Universe

| Ticker  | Asset Class                                |
|---------|--------------------------------------------|
| XIC.TO  | Canadian equity (S&P/TSX Capped Composite) |
| VFV.TO  | US equity (S&P 500, CAD)                   |
| XEF.TO  | International equity (MSCI EAFE)           |
| XBB.TO  | Canadian aggregate bonds                   |
| XEQT.TO | All-equity diversified fund-of-funds       |
| XGRO.TO | 80/20 balanced fund-of-funds               |

ETFs were chosen as investable proxies for major mutual fund categories, since Canadian mutual fund data is not freely available through public APIs. The same comparative framework applies directly to mutual fund analysis.

## Individual ETF Results

| ETF     | Ann. Return | Ann. Vol | Sharpe   | Max Drawdown |
|---------|-------------|----------|----------|--------------|
| XIC.TO  | 16.29%      | 13.00%   | **0.92** | 16.24%       |
| VFV.TO  | 16.07%      | 14.81%   | 0.82     | 22.19%       |
| XEQT.TO | 13.61%      | 12.99%   | 0.75     | 19.55%       |
| XGRO.TO | 10.55%      | 10.93%   | 0.61     | 18.39%       |
| XEF.TO  | 10.36%      | 13.35%   | 0.51     | 24.58%       |
| XBB.TO  | -0.45%      | 6.50%    | -0.62    | 17.54%       |

## Equal-Weight Portfolio Result

| Metric                | Value    |
|-----------------------|----------|
| Annualized Return     | 11.11%   |
| Annualized Volatility | 10.34%   |
| Sharpe Ratio          | **0.69** |
| Maximum Drawdown      | 17.63%   |

## Key Findings

**1. Diversification beat the average single ETF but did not beat the best.** The equal-weight portfolio achieved a Sharpe of 0.69 versus an average single-ETF Sharpe of 0.50, an improvement of roughly 38%. However, Canadian equity alone (XIC.TO, Sharpe 0.92) outperformed the diversified portfolio on a risk-adjusted basis. Diversification reduced volatility from a single-ETF average of \~12% down to 10.34%, but the volatility reduction came at the cost of return because the bond and international components underperformed Canadian equity over this specific window.

**2. Bonds were the source of low correlation but also of return drag.** XBB.TO returned -0.45% annualized with a -0.62 Sharpe over the analysis window, reflecting the 2022 rate-hike cycle that produced one of the worst bond markets in decades. Bond correlations with equity holdings ranged from 0.13 to 0.20, the lowest in the universe — the textbook diversification property. The portfolio benefited from those low correlations (cutting volatility) while paying the cost of including a negative-return holding (lowering return).

**3. The 2022 drawdown is where diversification did not protect investors.** The portfolio's largest drawdown was 17.6% in late 2022, occurring during a period when both equities and bonds fell simultaneously due to rising rates and inflation. This regime breaks the typical diversification assumption (that bonds rise when equities fall) and is a useful reminder that historical correlation structures can shift under macro stress.

**4. Equity ETFs were highly correlated with each other.** Canadian, US, and international equity correlations ranged from 0.69 to 0.73, meaning equity-only diversification across geographies provided limited risk reduction in this window. The all-equity fund-of-funds (XEQT) correlated 0.92 with US equity and 0.97 with the 80/20 balanced fund, confirming that fund-of-funds construction concentrates rather than diversifies away from major global equity moves.

## Charts

-   `cumulative_returns.png` — cumulative growth of each ETF and the equal-weight portfolio over five years
-   `correlation_matrix.png` — pairwise correlations across all six ETFs
-   `portfolio_drawdown.png` — peak-to-trough drawdowns for the equal-weight portfolio over time

## Limitations and Honest Caveats

-   A 5-year window captures one rate-hike cycle but not multiple full market cycles. Results would shift meaningfully with different start and end dates.
-   The 4% risk-free rate is a single-point assumption. The actual Canadian risk-free rate moved from near-zero in 2021 to over 5% in 2023–2024. A time-varying rate would change Sharpe ratios marginally but not the ordering.
-   ETFs are not mutual funds. Management fees, distribution structure, and the role of an advisor in mutual fund leads distribution all add real-world considerations this analysis does not model.
-   Equal weighting is the simplest possible portfolio construction. Risk-parity, minimum-variance, or mean-variance optimal portfolios would likely improve risk-adjusted return and would be the natural next step.

## Files

-   `analysis.R` — full analysis script
-   `metrics.csv` — output metrics table for the six ETFs
-   `cumulative_returns.png`, `correlation_matrix.png`, `portfolio_drawdown.png` — generated charts
-   `README.md` — this file

## Reproducing

``` r
install.packages(c("quantmod", "PerformanceAnalytics", "tidyverse", "corrplot"))
source("analysis.R")
```

Requires R 4.5 or later. Data is pulled live from Yahoo Finance, so re-running on a different date will produce slightly different numbers as the window shifts.
