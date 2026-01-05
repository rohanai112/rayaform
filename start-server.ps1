# Refresh PATH
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Navigate to project directory
Set-Location "C:\Users\Rohan\Documents\Raya form"

Write-Host "Starting RayaForm AI development server..." -ForegroundColor Green
Write-Host ""

# Start the server
npm run dev

