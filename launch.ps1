
# GitHub raw HTML URL
$url = "https://raw.githubusercontent.com/yassinbenmansour/test_image_hmmmmmmmmmm/main/hello.html"

# Temporary download location
$file = Join-Path $env:TEMP "hello.html"

try {
    # Download HTML
    Invoke-WebRequest -Uri $url -OutFile $file -ErrorAction Stop

    # Verify download
    if (Test-Path $file) {
        # Open HTML in default browser
        Start-Process "msedge.exe" -ArgumentList "`"$file`""
    }
}
catch {
    Write-Host "Download failed: $($_.Exception.Message)" -ForegroundColor Red
}
