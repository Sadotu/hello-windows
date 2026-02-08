# Hello World Windows Application

A native Windows desktop application built with WPF (.NET 6) that displays an interactive "Hello World" message with beautiful gradients and animations.

## Features

- Clean, modern UI with gradient backgrounds
- Animated emoji, title, and container
- Interactive button that cycles through different greetings in multiple languages
- Smooth animations (fade-in, pulse, bounce)
- Resizable window (default 800x600)
- Centered content with shadow effects

## Prerequisites

- Windows 10/11
- .NET 6 SDK or later

### Installing .NET 6 SDK

If you don't have .NET 6 SDK installed:

1. Download from: https://dotnet.microsoft.com/download/dotnet/6.0
2. Run the installer
3. Verify installation by opening a terminal and running:
   ```
   dotnet --version
   ```

## Application Icon

The project includes files to help you create a custom icon:

### Quick Icon Setup (Recommended):

1. Open `generate-icon.html` in your web browser
2. Click "Generate Icon" to create icon images
3. Click "Download All Sizes" to download PNG files
4. Go to https://convertico.com/ or https://convertio.co/png-ico/
5. Upload the PNGs and convert to ICO
6. Save as `icon.ico` in the project directory
7. Rebuild: `dotnet build`

### Alternative Methods:

- **Use PowerShell Build Script**: Run `build.ps1` (requires ImageMagick for best results)
- **Use Python Script**: Run `python3 generate_icon.py` to create an SVG, then convert it
- **Manual Creation**: Use Paint.NET, GIMP, or Photoshop to create a 256x256 icon

The application will build and run without an icon, but having one provides a better experience in the taskbar and window title bar.

## Building the Application

### Option 1: Using Command Line

1. Open a terminal (Command Prompt, PowerShell, or Windows Terminal)

2. Navigate to the project directory:
   ```
   cd "C:\Users\nickd\DevProjects\hello windows"
   ```

3. Build the project:
   ```
   dotnet build
   ```

4. Run the application:
   ```
   dotnet run
   ```

### Option 2: Using Visual Studio

1. Open Visual Studio 2022 (or later)
2. Click "Open a project or solution"
3. Navigate to the project folder and select `HelloWorld.csproj`
4. Press F5 to build and run

### Option 3: Create an Executable

To create a standalone executable:

```
dotnet publish -c Release -r win-x64 --self-contained false
```

The executable will be located in:
```
bin\Release\net6.0-windows\win-x64\publish\HelloWorld.exe
```

For a fully self-contained executable (no .NET runtime required):
```
dotnet publish -c Release -r win-x64 --self-contained true
```

## Project Structure

```
hello windows/
├── HelloWorld.csproj       # Project file
├── App.xaml                # Application definition
├── App.xaml.cs             # Application code-behind
├── MainWindow.xaml         # Main window UI definition
├── MainWindow.xaml.cs      # Main window logic
└── README.md               # This file
```

## Dependencies

This project uses only built-in .NET 6 WPF libraries. No additional NuGet packages are required.

## How It Works

- The application displays a centered white container on a purple gradient background
- The "Hello World!" title has a gradient color effect
- An emoji bounces continuously above the title
- The title pulses (scales) continuously
- Clicking the "Click Me!" button cycles through 8 different greetings:
  - Hello World! (English)
  - Greetings! (English)
  - Hi There! (English)
  - Howdy! (English)
  - Bonjour! (French)
  - Hola! (Spanish)
  - Ciao! (Italian)
  - Namaste! (Hindi)

## Customization

You can customize the application by editing:

- **MainWindow.xaml**: Change colors, sizes, animations, and layout
- **MainWindow.xaml.cs**: Modify the messages array to add/remove greetings
- **App.xaml**: Add global styles and resources

## Troubleshooting

### "dotnet command not found"
- Make sure .NET 6 SDK is installed and added to your PATH
- Restart your terminal after installing .NET SDK

### Build errors
- Ensure you're using .NET 6 or later: `dotnet --version`
- Try cleaning the build: `dotnet clean` then `dotnet build`

### Application doesn't start
- Check if you have Windows 10/11
- Verify .NET 6 desktop runtime is installed

## License

Free to use and modify.
