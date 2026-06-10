# Runs both strategy briefs, saves session, and sends to Telegram.
# Requires TradingView Desktop running with --remote-debugging-port=9222.

$ErrorActionPreference = "Stop"
$Root = Split-Path $PSScriptRoot -Parent
Set-Location $Root

Write-Host "Checking TradingView CDP connection..."
try {
    Invoke-RestMethod -Uri "http://localhost:9222/json/version" -TimeoutSec 5 | Out-Null
} catch {
    Write-Error "TradingView CDP not available on port 9222. Run scripts\launch_tv_debug.bat first."
}

Write-Host "Running Strategy 1 brief (daily calls)..."
$callsRaw = node src/cli/index.js brief --rules rules_daily_calls.json 2>&1
if ($LASTEXITCODE -ne 0) { Write-Error $callsRaw }

Write-Host "Running Strategy 2 brief (intraday futures)..."
$futuresRaw = node src/cli/index.js brief --rules rules_intraday_futures.json 2>&1
if ($LASTEXITCODE -ne 0) { Write-Error $futuresRaw }

$calls = $callsRaw | ConvertFrom-Json
$futures = $futuresRaw | ConvertFrom-Json

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm ET"
$briefText = @"
Morning Brief — $timestamp

=== STRATEGY 1: Daily Call Accumulation ===
Rules: rules_daily_calls.json
Symbols scanned: $($calls.symbols_scanned.Count)

=== STRATEGY 2: Intraday Futures (10m) ===
Rules: rules_intraday_futures.json
Symbols scanned: $($futures.symbols_scanned.Count)

Raw scan data saved locally. Apply bias_criteria in Cursor chat for full narrative, or paste JSON from:
  node src/cli/index.js brief --rules rules_daily_calls.json
  node src/cli/index.js brief --rules rules_intraday_futures.json
"@

$briefJson = @{
    generated_at = (Get-Date).ToUniversalTime().ToString("o")
    strategy_1 = $calls
    strategy_2 = $futures
} | ConvertTo-Json -Depth 20 -Compress

node src/cli/index.js session save --brief $briefJson
Write-Host "Session saved."

& "$PSScriptRoot\send_telegram.ps1" -Message $briefText
Write-Host "Morning brief workflow complete."
