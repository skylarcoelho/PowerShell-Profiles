function prompt
{
    "PS: $(Get-Date -Format 'h:mm:ss tt') $(Get-Location) > "
}


Invoke-Expression (&starship init powershell)

function gb
{
    & "C:\Users\smcoelho\AppData\Local\Programs\Git\usr\bin\bash.exe" --login -i
}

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


# Run git status automatically when PowerShell starts inside a Git repo
if (Get-Command git -ErrorAction SilentlyContinue) {
    git rev-parse --is-inside-work-tree 2>$null | Out-Null

    if ($LASTEXITCODE -eq 0) {
        git status
    }
}

