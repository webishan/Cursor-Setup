# ============================================
# CURSOR & ANTIGRAVITY DUAL RESTORE SCRIPT
# Run this on any new account or machine
# Usage: powershell -File RESTORE.ps1
# ============================================

Write-Host "Starting Dual Restore (Cursor + Antigravity)..." -ForegroundColor Cyan

# Fix execution policy
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force

# --- SECURITY & CONFIGURATION CHECK ---
Write-Host "Checking configurations..." -ForegroundColor Cyan

function Ensure-Config($file, $template) {
    if (-not (Test-Path "$PSScriptRoot\$file")) {
        Write-Host "Creating $file from template..." -ForegroundColor Yellow
        Copy-Item "$PSScriptRoot\$template" "$PSScriptRoot\$file"
        Write-Host "ACTION REQUIRED: Please fill in your API tokens in $file" -ForegroundColor Red
    }
}

Ensure-Config "mcp.json" "mcp.example.json"
Ensure-Config "mcp-fintech.json" "mcp-fintech.example.json"
Ensure-Config "hooks.json" "hooks.example.json"
# --------------------------------------

# Create all folders
mkdir -Force $HOME\.cursor\skills
mkdir -Force $HOME\.cursor\rules
mkdir -Force $HOME\.gemini\antigravity\skills
mkdir -Force $HOME\.gemini\antigravity\rules

# Copy skills to Cursor
Write-Host "Installing skills..." -ForegroundColor Yellow
Copy-Item -Recurse -Force "$PSScriptRoot\skills\*\*" "$HOME\.cursor\skills\"

# Copy skills to Antigravity too
Copy-Item -Recurse -Force "$PSScriptRoot\skills\*\*" "$HOME\.gemini\antigravity\skills\"

# Copy rules
Write-Host "Installing rules..." -ForegroundColor Yellow
Copy-Item -Force "$PSScriptRoot\rules\*\*" "$HOME\.cursor\rules\"
Copy-Item -Force "$PSScriptRoot\rules\*\*" "$HOME\.gemini\antigravity\rules\"

# Copy agents
Write-Host "Installing agents..." -ForegroundColor Yellow
Copy-Item -Force "$PSScriptRoot\agents\*\*" "$HOME\.cursor\agents\"
Copy-Item -Force "$PSScriptRoot\agents\*\*" "$HOME\.gemini\antigravity\agents\"

# Copy commands
Write-Host "Installing commands..." -ForegroundColor Yellow
Copy-Item -Force "$PSScriptRoot\commands\*\*" "$HOME\.cursor\commands\"
Copy-Item -Force "$PSScriptRoot\commands\*\*" "$HOME\.gemini\antigravity\commands\"

# Copy MCP config
Write-Host "Installing MCP servers..." -ForegroundColor Yellow
Copy-Item -Force "$PSScriptRoot\mcp.json" "$HOME\.cursor\mcp.json"
Copy-Item -Force "$PSScriptRoot\mcp.json" "$HOME\.gemini\antigravity\mcp.json"

# Copy hooks
Write-Host "Installing hooks..." -ForegroundColor Yellow
Copy-Item -Force "$PSScriptRoot\hooks.json" "$HOME\.cursor\hooks.json"
Copy-Item -Force "$PSScriptRoot\hooks.json" "$HOME\.gemini\antigravity\hooks.json"

# Install VS Code extensions
Write-Host "Installing VS Code extensions..." -ForegroundColor Yellow
Get-Content "$PSScriptRoot\extensions\extensions.txt" | ForEach-Object {
    cursor --install-extension $_
}

# Install global skills via npx
Write-Host "Installing npm skills..." -ForegroundColor Yellow
cmd /c "npm install -g graphify-ts"
cmd /c "npm install -g ruflo"
cmd /c "npx -y skills add JuliusBrussee/caveman --global --yes"
cmd /c "npx get-shit-done-cc --cursor --global"
cmd /c "npx skills add spencerpauly/awesome-cursor-skills --global"
cmd /c "npm install -g uipro-cli"
cmd /c "uipro init --ai cursor"
cmd /c "uipro init --ai antigravity"

Write-Host ""
Write-Host "Restore complete! Restart Cursor and Antigravity now." -ForegroundColor Green
Write-Host "Remember to update API keys in mcp.json" -ForegroundColor Red