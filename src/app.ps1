# app.ps1 – CursorChatConsistencyTest
# Commit B: Zweite Funktion + Logikänderung

function Get-Greeting {
    param(
        [string]$Name = "Welt",
        [string]$Language = "de"
    )
    switch ($Language) {
        "de" { return "Hallo, $Name!" }
        "en" { return "Hello, $Name!" }
        default { return "Hi, $Name!" }
    }
}

function Get-Farewell {
    param(
        [string]$Name = "Welt",
        [string]$Language = "de"
    )
    switch ($Language) {
        "de" { return "Auf Wiedersehen, $Name!" }
        "en" { return "Goodbye, $Name!" }
        default { return "Bye, $Name!" }
    }
}

# Einstiegspunkt
$greeting = Get-Greeting -Name "Cursor" -Language "de"
$farewell = Get-Farewell -Name "Cursor" -Language "en"
Write-Host $greeting
Write-Host $farewell
