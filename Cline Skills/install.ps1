param(
    [ValidateSet("global", "project")]
    [string]$Scope = "global"
)

$ErrorActionPreference = "Stop"
$source = $PSScriptRoot
if ($Scope -eq "global") {
    $target = Join-Path $HOME ".cline\skills"
} else {
    $target = Join-Path (Get-Location) ".cline\skills"
}
New-Item -ItemType Directory -Force -Path $target | Out-Null
Get-ChildItem -Path $source -Directory | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") } | ForEach-Object {
    Copy-Item -Path $_.FullName -Destination $target -Recurse -Force
    Write-Host "Installed $($_.Name) -> $target"
}
Write-Host "Done. Enable Skills in Cline and check the Skills panel."
