$source = Join-Path $PSScriptRoot "web"
$destination = "C:\Tomcat\webapps\StudentManagementSystem"

if (-not (Test-Path $source)) {
    Write-Host "Error: Web source folder not found."
    exit 1
}

if (-not (Test-Path $destination)) {
    Write-Host "Error: Tomcat deployment folder not found."
    exit 1
}

try {
    Get-ChildItem -Path $source -File |
        Copy-Item -Destination $destination -Force -ErrorAction Stop

    Write-Host "Web files deployed successfully!" -ForegroundColor Green
} catch {
    Write-Host "Deployment failed: $_" -ForegroundColor Red
    exit 1
}