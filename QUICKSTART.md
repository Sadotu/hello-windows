# Quick Start Guide

## ⚡ Fast Track to Running the App

### Step 1: Install .NET 6 SDK (5 minutes)

1. Open browser and go to: **https://dotnet.microsoft.com/download/dotnet/6.0**
2. Click **"Download .NET SDK x64"** for Windows
3. Run the downloaded installer (accept defaults)
4. **Restart your command prompt or PowerShell**

### Step 2: Verify Installation (10 seconds)

Open a new terminal and run:
```cmd
dotnet --version
```

You should see something like: `6.0.425` or `8.0.x` (both work)

### Step 3: Build & Run (30 seconds)

```cmd
cd "C:\Users\nickd\DevProjects\hello windows"
dotnet run
```

That's it! The app should launch immediately.

---

## 🎨 Adding a Custom Icon (Optional - 2 minutes)

### Option 1: Browser-Based (No Install Required)

1. **Open:** `generate-icon.html` in any browser (Chrome, Edge, Firefox)
2. **Click:** "Download All Sizes" button
3. **Go to:** https://convertico.com/
4. **Upload:** All downloaded PNG files
5. **Convert:** Click convert to ICO
6. **Download:** Save as `icon.ico`
7. **Move:** Place `icon.ico` in the project folder
8. **Rebuild:** Run `dotnet build` again

### Option 2: Automated (Requires ImageMagick)

```powershell
# If you have ImageMagick installed
powershell -ExecutionPolicy Bypass -File build.ps1
```

This will auto-generate the icon and build.

### Option 3: Skip It

The app works perfectly without a custom icon! Windows will use a default icon.

---

## 🚀 Running Options

After building, you can run in several ways:

```cmd
# Method 1: Using dotnet (always works)
dotnet run

# Method 2: Direct executable
bin\Debug\net6.0-windows\HelloWorld.exe

# Method 3: Using build script
build.cmd
```

---

## 🎯 What You'll See

When the app launches:
- **Window:** 800x600, centered on screen
- **Background:** Purple gradient
- **Content:** White rounded container with:
  - Bouncing 👋 emoji
  - "Hello World!" gradient title
  - Interactive "Click Me!" button
  - Smooth animations

**Click the button** to cycle through greetings in 8 languages!

---

## ❓ Quick Troubleshooting

| Problem | Solution |
|---------|----------|
| `dotnet: command not found` | Install .NET SDK (Step 1) and restart terminal |
| Nothing happens after build | Run: `bin\Debug\net6.0-windows\HelloWorld.exe` |
| Icon doesn't show | That's OK! App works fine without it |
| Build errors | Run: `dotnet clean` then `dotnet build` |

---

## 📁 Project Files Reference

```
hello windows/
├── HelloWorld.csproj          ← Project configuration
├── App.xaml / App.xaml.cs     ← Application entry
├── MainWindow.xaml / .cs      ← Main UI and logic
├── build.cmd / build.ps1      ← Build scripts
├── generate-icon.html         ← Icon generator
└── README.md                  ← Full documentation
```

---

## 🎓 Next Steps

1. **Modify the code:** Open `MainWindow.xaml.cs` to add more greetings
2. **Change colors:** Edit `MainWindow.xaml` gradient values
3. **Create executable:** Run `dotnet publish -c Release`
4. **Learn WPF:** Check out Microsoft's WPF tutorials

---

**Need help?** See `README.md` for detailed documentation or `BUILD_STATUS.md` for current project status.
