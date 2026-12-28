# Install medical-guidelines-apac skill for Codex / Muse / Agent Skills tools (Windows PowerShell)
# Usage: powershell -ExecutionPolicy Bypass -File install.ps1 [-Target codex|Muse|agents]
param([ValidateSet("codex","Muse","agents")][string]$Target = "codex")

$ErrorActionPreference = "Stop"
$repoUrl = "https://github.com/v22jasonh/medical-guidelines-apac.git"
$tmp = Join-Path $env:TEMP ("medical-guidelines-apac-" + [guid]::NewGuid().ToString("N"))

# Codex discovers user skills in $CODEX_HOME\skills (default %USERPROFILE%\.codex\skills).
# Some tools use %USERPROFILE%\.agents\skills, so "codex" installs to both.
switch ($Target) {
    "codex"  { $skillsDirs = @((Join-Path $HOME ".codex\skills"), (Join-Path $HOME ".agents\skills")) }
    "agents" { $skillsDirs = @((Join-Path $HOME ".agents\skills")) }
    "Muse" { $skillsDirs = @((Join-Path $HOME ".Muse\skills")) }
}

try {
    git clone --depth 1 $repoUrl $tmp
    if ($LASTEXITCODE -ne 0) { throw "git clone failed. Check network / proxy and retry." }

    $src = Join-Path $tmp "skills\medical-guidelines-apac"
    if (-not (Test-Path (Join-Path $src "SKILL.md"))) { throw "SKILL.md not found in clone: $src" }

    foreach ($skillsDir in $skillsDirs) {
        New-Item -ItemType Directory -Force -Path $skillsDir | Out-Null
        $dest = Join-Path $skillsDir "medical-guidelines-apac"
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        Copy-Item -Path $src -Destination $dest -Recurse
        Write-Host "Installed to $dest"
        Get-ChildItem $dest -Recurse | ForEach-Object { Write-Host "  $($_.FullName)" }
    }
    Write-Host "Restart Codex / Muse to load the skill."
}
finally {
    if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue }
}
