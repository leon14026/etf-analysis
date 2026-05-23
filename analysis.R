library(quantmod)
library(PerformanceAnalytics)
library(tidyverse)
library(corrplot)

tickers <- c("XIC.TO", "VFV.TO", "XEF.TO", "XBB.TO", "XEQT.TO", "XGRO.TO")
getSymbols(tickers, from = "2021-01-01", to = "2026-05-01")

# Pull adjusted closes, compute daily returns
prices <- do.call(merge, lapply(tickers, function(t) Ad(get(t))))
colnames(prices) <- tickers
returns <- na.omit(Return.calculate(prices, method = "discrete"))

# Risk-adjusted metrics (use 4% Canadian risk-free proxy)
rf_daily <- (1.04)^(1/252) - 1
metrics <- data.frame(
  AnnRet  = Return.annualized(returns) * 100,
  AnnVol  = StdDev.annualized(returns) * 100,
  Sharpe  = SharpeRatio.annualized(returns, Rf = rf_daily),
  MaxDD   = maxDrawdown(returns) * 100
)
print(round(metrics, 2))

# Equal-weight diversified portfolio
weights <- rep(1/ncol(returns), ncol(returns))
port_ret <- Return.portfolio(returns, weights = weights, rebalance_on = "quarters")

# Charts
chart.CumReturns(merge(returns, port_ret), legend.loc = "topleft", main = "Cumulative Returns")
corrplot(cor(returns), method = "color", addCoef.col = "black")
chart.Drawdown(port_ret, main = "Diversified Portfolio Drawdown")
write.csv(metrics, "metrics.csv")
maxDrawdown(port_ret) * 100
Return.annualized(port_ret) * 100
StdDev.annualized(port_ret) * 100