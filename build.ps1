# PowerShell script to generate icon and build the application

Write-Host "Hello World App - Build Script" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if .NET is installed
Write-Host "Checking for .NET SDK..." -ForegroundColor Yellow
$dotnetVersion = & dotnet --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: .NET SDK not found!" -ForegroundColor Red
    Write-Host "Please install .NET 6 SDK from: https://dotnet.microsoft.com/download/dotnet/6.0" -ForegroundColor Red
    exit 1
}
Write-Host "Found .NET SDK version: $dotnetVersion" -ForegroundColor Green
Write-Host ""

# Generate icon if it doesn't exist
if (-not (Test-Path "icon.ico")) {
    Write-Host "Icon file not found. Generating a simple icon..." -ForegroundColor Yellow

    # Create a simple icon using .NET System.Drawing
    Add-Type -AssemblyName System.Drawing

    $sizes = @(16, 32, 48, 256)
    $icons = @()

    foreach ($size in $sizes) {
        $bitmap = New-Object System.Drawing.Bitmap($size, $size)
        $graphics = [System.Drawing.Graphics]::FromImage($bitmap)

        # Create gradient background
        $rect = New-Object System.Drawing.Rectangle(0, 0, $size, $size)
        $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
            $rect,
            [System.Drawing.Color]::FromArgb(102, 126, 234),
            [System.Drawing.Color]::FromArgb(118, 75, 162),
            45
        )
        $graphics.FillRectangle($brush, $rect)

        # Draw text
        $font = New-Object System.Drawing.Font("Arial", ($size * 0.5), [System.Drawing.FontStyle]::Bold)
        $stringFormat = New-Object System.Drawing.StringFormat
        $stringFormat.Alignment = [System.Drawing.StringAlignment]::Center
        $stringFormat.LineAlignment = [System.Drawing.StringAlignment]::Center

        $textBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
        $graphics.DrawString("H", $font, $textBrush, ($size / 2), ($size / 2), $stringFormat)

        # Save temporary PNG
        $tempFile = "temp_icon_$size.png"
        $bitmap.Save($tempFile, [System.Drawing.Imaging.ImageFormat]::Png)

        $graphics.Dispose()
        $bitmap.Dispose()
        $font.Dispose()
        $brush.Dispose()
        $textBrush.Dispose()
    }

    Write-Host "Icon images created. Converting to ICO format..." -ForegroundColor Yellow

    # Try to use magick or convert if available
    $hasMagick = Get-Command magick -ErrorAction SilentlyContinue
    $hasConvert = Get-Command convert -ErrorAction SilentlyContinue

    if ($hasMagick) {
        & magick convert temp_icon_16.png temp_icon_32.png temp_icon_48.png temp_icon_256.png icon.ico
        Write-Host "Icon created successfully using ImageMagick!" -ForegroundColor Green
    } elseif ($hasConvert) {
        & convert temp_icon_16.png temp_icon_32.png temp_icon_48.png temp_icon_256.png icon.ico
        Write-Host "Icon created successfully using ImageMagick!" -ForegroundColor Green
    } else {
        # Use the largest PNG as a fallback and rename to .ico
        Write-Host "ImageMagick not found. Using PNG as fallback..." -ForegroundColor Yellow
        Copy-Item "temp_icon_256.png" "icon.ico"
        Write-Host "Basic icon created (PNG format). For best results, install ImageMagick." -ForegroundColor Yellow
    }

    # Clean up temp files
    Remove-Item temp_icon_*.png -ErrorAction SilentlyContinue
    Write-Host ""
} else {
    Write-Host "Icon file found: icon.ico" -ForegroundColor Green
    Write-Host ""
}

# Build the application
Write-Host "Building application..." -ForegroundColor Yellow
& dotnet build
if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Build completed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "To run the application, use:" -ForegroundColor Cyan
Write-Host "  dotnet run" -ForegroundColor White
Write-Host ""
Write-Host "Or run the executable from:" -ForegroundColor Cyan
Write-Host "  bin\Debug\net6.0-windows\HelloWorld.exe" -ForegroundColor White
