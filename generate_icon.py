#!/usr/bin/env python3
"""
Generate a simple icon for the Hello World application.
This creates a PNG file that can be renamed to .ico for basic use.
For proper multi-resolution icons, use a converter tool.
"""

def create_icon():
    """Create a simple SVG icon and instructions"""

    # Create an SVG icon
    svg_content = '''<?xml version="1.0" encoding="UTF-8"?>
<svg width="256" height="256" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="grad1" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" style="stop-color:#667eea;stop-opacity:1" />
      <stop offset="100%" style="stop-color:#764ba2;stop-opacity:1" />
    </linearGradient>
  </defs>
  <rect width="256" height="256" fill="url(#grad1)" rx="20"/>
  <text x="128" y="180" font-size="160" fill="white" text-anchor="middle" font-family="Arial, sans-serif" font-weight="bold">👋</text>
</svg>'''

    with open('icon.svg', 'w', encoding='utf-8') as f:
        f.write(svg_content)

    print("✓ Created icon.svg")

    # Create a simple text-based icon as fallback
    # Since we can't create a proper ICO without PIL, create instructions
    instructions = """
ICON GENERATION INSTRUCTIONS
============================

An SVG icon file has been created: icon.svg

To create a proper .ico file for your application:

METHOD 1 - Use Online Converter (Easiest):
1. Open generate-icon.html in your web browser
2. Click "Generate Icon" and "Download All Sizes"
3. Go to https://convertico.com/ or https://convertio.co/png-ico/
4. Upload the downloaded PNG files
5. Convert to ICO format
6. Save as icon.ico in this directory

METHOD 2 - Use ImageMagick (If installed):
1. Install ImageMagick: https://imagemagick.org/script/download.php
2. Run: magick convert icon.svg -define icon:auto-resize=256,48,32,16 icon.ico

METHOD 3 - Use the SVG directly (Windows 10+):
1. Some Windows apps can use SVG files directly
2. Rename icon.svg to icon.ico (basic support)

METHOD 4 - Use Paint.NET or GIMP:
1. Open icon.svg in Paint.NET or GIMP
2. Export/Save as ICO format
3. Include multiple sizes (16x16, 32x32, 48x48, 256x256)

Once you have icon.ico:
- Place it in the project directory
- Run: dotnet build
- The icon will appear in the taskbar and window title
"""

    with open('ICON_INSTRUCTIONS.txt', 'w', encoding='utf-8') as f:
        f.write(instructions)

    print("✓ Created ICON_INSTRUCTIONS.txt")
    print("\nIcon files created successfully!")
    print("See ICON_INSTRUCTIONS.txt for next steps.")

if __name__ == '__main__':
    create_icon()
