
# GitHub raw file URL
$url = "https://raw.githubusercontent.com/yassinbenmansour/test_image_hmmmmmmmmmm/main/hello.html"

# Temporary download location
$file = Join-Path $env:TEMP "hello.html"

try {
    # Download HTML from GitHub
    Invoke-WebRequest -Uri $url -OutFile $file -ErrorAction Stop

    # Open in default browser
    Start-Process $file
}
catch {
    Write-Error "Download failed: $_"
}
