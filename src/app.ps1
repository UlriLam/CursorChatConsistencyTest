# app.ps1 – CursorChatConsistencyTest
# Commit A: Grundfunktion

function Get-Greeting {
    param(
        [string]$Name = "Welt"
    )
    return "Hallo, $Name!"
}

# Einstiegspunkt
$message = Get-Greeting -Name "Cursor"
Write-Host $message
