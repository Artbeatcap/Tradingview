# TradingView Chart Setup

Complete these steps once TradingView Desktop is installed and running with CDP (debug port 9222).

## Launch with debug port

```powershell
cd C:\Users\Art\VScode\Tradingview
.\scripts\launch_tv_debug.bat
```

If the script cannot find TradingView, install from https://www.tradingview.com/desktop/ then run manually:

```powershell
& "C:\path\to\TradingView.exe" --remote-debugging-port=9222
```

Verify CDP:

```powershell
Invoke-RestMethod http://localhost:9222/json/version
```

## Watchlist 1 — Daily call accumulation

Symbols: `AAPL`, `NVDA`, `MSFT`, `GOOGL`, `TSLA`

Timeframe: **Daily (D)**

Indicators on chart:

- Exponential Moving Average (20, 50, 200)
- Relative Strength Index (14)
- MACD (12, 26, 9)
- Volume

Save as layout: **Daily Calls**

## Watchlist 2 — Intraday futures

Symbols: `CME:ES1!`, `CME:NQ1!`, `CBOT:YM1!`, `ICE:Z1!`, `COMEX:GC1!`

Timeframe: **10 minutes**

Indicators on chart:

- Exponential Moving Average (10, 20)
- Relative Strength Index (14)
- Volume
- Optional: add daily 50 EMA via higher timeframe or separate pane for bias

Save as layout: **Futures 10m**

## Verify connection

```powershell
npm run tv -- status
```

Expect `cdp_connected: true`.
