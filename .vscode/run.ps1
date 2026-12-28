# run.ps1
# Finds .csproj nearest to $FileDir, builds it, optionally runs it.
# Does NOT touch launch.json.
param(
    [string]$FileDir,
    [string]$Mode = "build"
)

$ErrorActionPreference = "Stop"

# ── Find .csproj ──────────────────────────────────────────────────────────────
$csproj = Get-ChildItem $FileDir -Filter "*.csproj" -ErrorAction SilentlyContinue |
          Select-Object -First 1
if (-not $csproj) {
    $csproj = Get-ChildItem (Split-Path $FileDir -Parent) -Filter "*.csproj" -ErrorAction SilentlyContinue |
              Select-Object -First 1
}
if (-not $csproj) { Write-Error "No .csproj found near: $FileDir"; exit 1 }

$projDir  = $csproj.DirectoryName
$projName = $csproj.BaseName

# ── Build ─────────────────────────────────────────────────────────────────────
Write-Host "==> Building: $projName"
dotnet build $csproj.FullName /property:GenerateFullPaths=true /consoleloggerparameters:NoSummary
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if ($Mode -eq "build") { exit 0 }

# ── Run in external terminal ──────────────────────────────────────────────────
Write-Host ""
Write-Host "==> Running: $projName"
Write-Host "--------------------------------------"
dotnet run --project $csproj.FullName --no-build
Write-Host "--------------------------------------"
Write-Host "Press any key to close..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
