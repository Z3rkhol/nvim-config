Write-Host "🚀 Starting Neovim Windows Setup..." -ForegroundColor Cyan

# 1. Install Scoop if missing
if (-not (Get-Command "scoop" -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Scoop..." -ForegroundColor Yellow
    Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
    Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
}

# 2. Install Dependencies
Write-Host "Installing dependencies via Scoop..." -ForegroundColor Yellow
scoop bucket add extras
scoop install neovim git ripgrep fd lazygit gcc make gzip 7zip fzf ast-grep nodejs python pwsh

# 3. Install Provider Bridges
Write-Host "Setting up Python and Node.js bridges..." -ForegroundColor Yellow
pip install neovim
npm install -g neovim prettier

# 4. Create the Junction (Symlink)
Write-Host "Linking configuration to AppData..." -ForegroundColor Yellow
$link = "$env:LOCALAPPDATA\nvim"
if (Test-Path $link) {
    Remove-Item -Recurse -Force $link -ErrorAction SilentlyContinue
}
New-Item -ItemType Junction -Path $link -Target $PWD | Out-Null

Write-Host "✅ Setup Complete! You can now launch 'nvim'." -ForegroundColor Green
