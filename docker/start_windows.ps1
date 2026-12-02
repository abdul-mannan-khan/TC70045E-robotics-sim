# TC70045E - start the lab environment on Windows (PowerShell).
# Usage:  right-click -> Run with PowerShell, or:  powershell -ExecutionPolicy Bypass -File start_windows.ps1
$ErrorActionPreference = 'Stop'
Set-Location -Path $PSScriptRoot

Write-Host "Checking Docker..." -ForegroundColor Cyan
docker --version
docker compose version

Write-Host "Starting the ROS 2 lab container (first run downloads several GB)..." -ForegroundColor Cyan
docker compose up -d ros2

Write-Host ""
Write-Host "Open this address in your browser:  http://localhost:6080" -ForegroundColor Green
Write-Host "Inside the desktop, open a terminal and try:  ros2 topic list"
Write-Host ""
Write-Host "Drone (Weeks 9, 10, 12), no GPU:  docker compose --profile nogpu up -d drone-nogpu   (then: drone-sim start --no-gpu)"
Write-Host "Drone and car with AirSim/CARLA need Linux + NVIDIA or a rented GPU:  see docs/RUN_ON_VAST.md"
Write-Host "Stop everything:              docker compose --profile gpu --profile nogpu down"
