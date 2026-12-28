# Install medical-guidelines-apac skill for Codex / Muse / Agent Skills tools (Windows PowerShell)
# Usage: powershell -ExecutionPolicy Bypass -File install.ps1 [-Target codex|Muse|agents]
param([ValidateSet("codex","Muse","agents")][string]$Target = "codex")

$ErrorActionPreference = "Stop"
$repoUrl = "https://github.com/v22jasonh/medical-guidelines-apac.git"
$tmp = Join-Path $env:TEMP ("medical-guidelines-apac-" + [guid]::NewGuid().ToString("N"))

switch ($Target) {
    "codex"  { $skillsDir = Join-Path $HOME ".agents\skills" }
    "agents" { $skillsDir = Join-Path $HOME ".agents\skills" }
    "Muse" { $skillsDir = Join-Path $HOME ".Muse\skills" }
}

try {
    git clone --depth 1 $repoUrl $tmp
    if ($LASTEXITCODE -ne 0) { throw "git clone failed. Check network / proxy and retry." }

    $src = Join-Path $tmp "skills\medical-guidelines-apac"
    if (-not (Test-Path (Join-Path $src "SKILL.md"))) { throw "SKILL.md not found in clone: $src" }

    New-Item -ItemType Directory -Force -Path $skillsDir | Out-Null
    $dest = Join-Path $skillsDir "medical-guidelines-apac"
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Path $src -Destination $dest -Recurse

    Write-Host "Installed to $dest"
    Get-ChildItem $dest -Recurse | ForEach-Object { Write-Host "  $($_.FullName)" }
    Write-Host "Restart Codex / Muse to load the skill."
}
finally {
    if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue }
}
