param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Message,

    [string]$EnvFile = (Join-Path $PSScriptRoot "..\.env")
)

function Get-EnvValue {
    param([string]$Name)
    foreach ($line in Get-Content $EnvFile -ErrorAction Stop) {
        if ($line -match '^\s*#' -or $line -match '^\s*$') { continue }
        $parts = $line -split '=', 2
        if ($parts.Count -eq 2 -and $parts[0].Trim() -eq $Name) {
            return $parts[1].Trim()
        }
    }
    throw "Missing $Name in $EnvFile"
}

$token = Get-EnvValue -Name "TELEGRAM_BOT_TOKEN"
$chatId = Get-EnvValue -Name "TELEGRAM_CHAT_ID"

$body = @{
    chat_id = $chatId
    text    = $Message
    parse_mode = "HTML"
} | ConvertTo-Json -Compress

$uri = "https://api.telegram.org/bot$token/sendMessage"
$response = Invoke-RestMethod -Uri $uri -Method Post -ContentType "application/json; charset=utf-8" -Body $body

if (-not $response.ok) {
    Write-Error "Telegram API error: $($response | ConvertTo-Json -Compress)"
    exit 1
}

Write-Output "Telegram message sent (message_id: $($response.result.message_id))"
