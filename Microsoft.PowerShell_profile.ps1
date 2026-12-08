. "$HOME\.local\bin\codex_auto.ps1"


# Activate a virtual environment in the current directory when one is present.
$projectDir = Get-Location
$venvDir = Join-Path $projectDir ".venv"
if (-not (Test-Path (Join-Path $venvDir "pyvenv.cfg"))) {
    $venvDir = Get-ChildItem -Path $projectDir -Directory -ErrorAction SilentlyContinue |
        Where-Object { Test-Path (Join-Path $_.FullName "pyvenv.cfg") } |
        Select-Object -First 1 -ExpandProperty FullName
}

if ($venvDir) {
    $venvActivate = Join-Path $venvDir "Scripts\Activate.ps1"
    if (Test-Path $venvActivate) {
        . $venvActivate
    }
}

Import-Module PSReadLine

# Use Helix as the external command-line editor
$env:VISUAL = 'hx'
$env:EDITOR = 'hx'

# Enable Vi editing
Set-PSReadLineOption -EditMode Vi
Set-PSReadLineOption -ViModeIndicator Cursor

# Open current command in Helix with Ctrl+G
Set-PSReadLineKeyHandler -ViMode Command `
    -Chord 'Ctrl+g' -Function ViEditVisually

Set-PSReadLineKeyHandler -ViMode Insert `
    -Chord 'Ctrl+g' -Function ViEditVisually

Set-Alias -Name delta-cli -Value "C:\Users\smcoelho\AppData\Local\Programs\Delta\bin\delta.exe"

# Keep at the bottom of your profile
Invoke-Expression (&starship init powershell)
