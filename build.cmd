@echo off
REM Build script for Hello World Windows Application

echo.
echo Hello World App - Build Script
echo ================================
echo.

REM Check if .NET is installed
echo Checking for .NET SDK...
dotnet --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: .NET SDK not found!
    echo Please install .NET 6 SDK from: https://dotnet.microsoft.com/download/dotnet/6.0
    pause
    exit /b 1
)

echo .NET SDK found!
echo.

REM Check for icon file
if not exist icon.ico (
    echo WARNING: icon.ico not found!
    echo The application will build without a custom icon.
    echo To add an icon:
    echo   1. Open generate-icon.html in your browser
    echo   2. Follow the instructions to create icon.ico
    echo   3. Run this script again
    echo.
)

REM Build the application
echo Building application...
dotnet build
if %errorlevel% neq 0 (
    echo.
    echo Build failed!
    pause
    exit /b 1
)

echo.
echo Build completed successfully!
echo.
echo To run the application:
echo   dotnet run
echo.
echo Or run the executable:
echo   bin\Debug\net6.0-windows\HelloWorld.exe
echo.
pause
