# AI Weekender — Quick Setup (Windows)
# Run in PowerShell (as regular user, NOT admin — winget handles elevation):
#   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
#   .\setup-windows.ps1

$ErrorActionPreference = "Stop"

function Write-Section($msg) { Write-Host "`n$msg" -ForegroundColor Yellow }
function Write-Ok($msg)      { Write-Host "OK  $msg" -ForegroundColor Green }
function Write-Info($msg)    { Write-Host $msg -ForegroundColor Blue }

function Has-Command($name) {
    $null -ne (Get-Command $name -ErrorAction SilentlyContinue)
}

# Refresh PATH within this session after winget installs
function Refresh-Path {
    $machine = [Environment]::GetEnvironmentVariable("Path","Machine")
    $user    = [Environment]::GetEnvironmentVariable("Path","User")
    $env:Path = "$machine;$user"
}

function Add-PathIfExists($path) {
    if ((Test-Path $path) -and ($env:Path -notlike "*$path*")) {
        $env:Path = "$env:Path;$path"
    }
}

Write-Host ""
Write-Info "========================================"
Write-Info "   AI WEEKENDER SETUP (Windows)"
Write-Info "========================================"

# Track installs
$installed = @{
    Winget = $false; Git = $false; Node = $false; Python = $false
    Gh = $false; Claude = $false; Vercel = $false
}

# ----------------------------
# [1/8] winget availability
# ----------------------------
Write-Section "[1/8] Checking winget..."
if (-not (Has-Command "winget")) {
    Write-Host "winget is missing. On Windows 10/11, install 'App Installer' from the Microsoft Store, then re-run this script." -ForegroundColor Red
    Write-Host "Store link: ms-windows-store://pdp/?productid=9NBLGGH4NNS1"
    exit 1
} else {
    Write-Ok "winget available"
}

# ----------------------------
# [2/8] Git
# ----------------------------
Write-Section "[2/8] Checking Git..."
if (-not (Has-Command "git")) {
    winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements
    $installed.Git = $true
    Refresh-Path
    Write-Ok "Git installed"
} else {
    Write-Ok "Git already installed ($(git --version))"
}

# ----------------------------
# [3/8] Node.js (LTS)
# ----------------------------
Write-Section "[3/8] Checking Node.js..."
if (-not (Has-Command "node")) {
    winget install --id OpenJS.NodeJS.LTS -e --accept-source-agreements --accept-package-agreements
    $installed.Node = $true
    Refresh-Path
    Write-Ok "Node.js installed"
} else {
    Write-Ok "Node.js already installed ($(node --version))"
}

# ----------------------------
# [4/8] Python
# ----------------------------
Write-Section "[4/8] Checking Python..."
if (-not (Has-Command "python")) {
    winget install --id Python.Python.3.12 -e --accept-source-agreements --accept-package-agreements
    $installed.Python = $true
    Refresh-Path
    Write-Ok "Python installed"
} else {
    Write-Ok "Python already installed ($(python --version))"
}

# ----------------------------
# [5/8] GitHub CLI
# ----------------------------
Write-Section "[5/8] Checking GitHub CLI..."
if (-not (Has-Command "gh")) {
    winget install --id GitHub.cli -e --accept-source-agreements --accept-package-agreements
    $installed.Gh = $true
    Refresh-Path
    Write-Ok "GitHub CLI installed"
} else {
    Write-Ok "GitHub CLI already installed"
}

# ----------------------------
# [6/8] Claude Code
# ----------------------------
Write-Section "[6/8] Checking Claude Code..."
if (-not (Has-Command "claude")) {
    Write-Host "Installing Claude Code (native installer)..."
    Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression
    Refresh-Path
    # Pick up claude in this session even before a fresh PowerShell window.
    Add-PathIfExists "$env:USERPROFILE\.claude\local\bin"
    $installed.Claude = $true
    Write-Ok "Claude Code installed"
} else {
    Write-Ok "Claude Code already installed"
}

# ----------------------------
# [7/8] Vercel CLI
# ----------------------------
Write-Section "[7/8] Checking Vercel CLI..."
if (-not (Has-Command "vercel")) {
    npm install -g vercel
    $installed.Vercel = $true
    Refresh-Path
    try {
        $npmPrefix = npm config get prefix
        Add-PathIfExists $npmPrefix
    } catch {}
    Write-Ok "Vercel CLI installed"
} else {
    Write-Ok "Vercel CLI already installed"
}

# ----------------------------
# [8/8] Git config
# ----------------------------
Write-Section "[8/8] Checking Git configuration..."
$gitName  = (git config --global user.name)  2>$null
$gitEmail = (git config --global user.email) 2>$null

if ([string]::IsNullOrWhiteSpace($gitName)) {
    $inputName = Read-Host "Enter your name (for git commits)"
    git config --global user.name "$inputName"
    Write-Ok "Git name set to: $inputName"
} else {
    Write-Ok "Git name: $gitName"
}

if ([string]::IsNullOrWhiteSpace($gitEmail)) {
    $inputEmail = Read-Host "Enter your email (for git commits)"
    git config --global user.email "$inputEmail"
    Write-Ok "Git email set to: $inputEmail"
} else {
    Write-Ok "Git email: $gitEmail"
}

git config --global init.defaultBranch main | Out-Null

# ----------------------------
# Summary
# ----------------------------
Write-Host ""
Write-Info "========================================"
Write-Info "   SETUP COMPLETE"
Write-Info "========================================"
Write-Host ""

Write-Host "Installed versions:" -ForegroundColor Green
try { Write-Host "  Node.js:  $(node --version)" } catch {}
try { Write-Host "  npm:      $(npm --version)" } catch {}
try { Write-Host "  Python:   $(python --version)" } catch {}
try { Write-Host "  Git:      $(git --version)" } catch {}
try { Write-Host "  gh:       $(gh --version | Select-Object -First 1)" } catch {}
if (Has-Command "claude") {
    try { Write-Host "  claude:   $(claude --version)" } catch { Write-Host "  claude:   found, version check failed" }
} else {
    Write-Host "  claude:   not found on PATH - reopen PowerShell and run claude --version" -ForegroundColor Yellow
}
if (Has-Command "vercel") {
    try { Write-Host "  vercel:   $(vercel --version)" } catch { Write-Host "  vercel:   found, version check failed" }
} else {
    Write-Host "  vercel:   not found on PATH - reopen PowerShell and run vercel --version" -ForegroundColor Yellow
}

Write-Host ""
if ($installed.Values -contains $true) {
    Write-Host "New installs this run:" -ForegroundColor Yellow
    foreach ($k in $installed.Keys) {
        if ($installed[$k]) { Write-Host "  - $k" }
    }
}

Write-Host ""
Write-Host "Git config:" -ForegroundColor Green
Write-Host "  Name:  $(git config --global user.name)"
Write-Host "  Email: $(git config --global user.email)"

Write-Host ""
Write-Info "Next: account linking"
Write-Host "  Open quick-setup.md in the repo and follow the 'Link your accounts' section."
Write-Host "  You'll log into: GitHub (SSH), Claude Code, Vercel, Convex."
Write-Host ""
Write-Host "You're ready to build." -ForegroundColor Green
Write-Host ""

# Note: if any `npm i -g` installs happened, you may need to open a fresh
# PowerShell window for `claude` / `vercel` to appear on PATH.
