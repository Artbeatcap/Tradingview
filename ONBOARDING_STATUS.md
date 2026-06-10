# TradingView MCP — Windows Onboarding Status

Generated: 2026-06-06

## Completed

| Item | Location |
|------|----------|
| MCP repo cloned + npm install | `C:\Users\Art\VScode\Tradingview` |
| Cursor MCP config | `C:\Users\Art\.cursor\mcp.json` |
| Strategy 1 rules (daily calls) | `rules_daily_calls.json` |
| Strategy 2 rules (intraday futures) | `rules_intraday_futures.json` |
| Telegram sender | `scripts\send_telegram.ps1` + `.env` (gitignored) |
| Morning brief runner | `scripts\run_morning_brief.ps1` |
| Chart setup guide | `CHART_SETUP.md` |
| Telegram test | Sent successfully (message_id: 5) |

## Action required (you)

1. **Restart Cursor** so the `tradingview` MCP server loads from `.cursor\mcp.json`.

2. **Install TradingView Desktop** if not on this PC:
   - https://www.tradingview.com/desktop/
   - TradingView was not found at any standard Windows path during setup.

3. **Launch with debug port:**
   ```powershell
   cd C:\Users\Art\VScode\Tradingview
   .\scripts\launch_tv_debug.bat
   ```

4. **Configure charts** per `CHART_SETUP.md` (indicators + watchlists).

5. **Run your first live brief:**
   ```powershell
   .\scripts\run_morning_brief.ps1
   ```
   Or in Cursor chat after restart: *"Run morning_brief with rules_daily_calls.json"*

6. **Rotate Telegram bot token** via @BotFather (token was previously shared in chat).

## Verify

```powershell
npm run tv -- status          # expect cdp_connected: true
npm run tv -- brief -r rules_daily_calls.json
npm run tv -- brief -r rules_intraday_futures.json
```
