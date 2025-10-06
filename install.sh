#!/bin/bash

# Protron Installation Script
echo "Installing Protron..."

# Check if we're in the right directory
if [ ! -f "package.json" ] || [ ! -d "src" ]; then
    echo "Error: Please run this script from the Protron project root directory"
    exit 1
fi

# Install Node.js dependencies
echo "Installing dependencies..."
npm install

# Build the application
echo "Building application..."
npm run dist

# Check if build was successful
if [ ! -f "dist/Protron-1.0.0.AppImage" ]; then
    echo "Error: Build failed. AppImage not found."
    exit 1
fi

# Create local directories
echo "Creating local directories..."
mkdir -p ~/.local/bin
mkdir -p ~/.local/share/applications
mkdir -p ~/.local/share/icons/hicolor/{16x16,32x32,48x48,128x128,256x256,512x512}/apps

# Install the executable
echo "Installing executable..."
cp dist/Protron-1.0.0.AppImage ~/.local/bin/protron
chmod +x ~/.local/bin/protron

# Install icons
echo "Installing icons..."
cp assets/icons/16x16.png ~/.local/share/icons/hicolor/16x16/apps/protron.png
cp assets/icons/32x32.png ~/.local/share/icons/hicolor/32x32/apps/protron.png
cp assets/icons/48x48.png ~/.local/share/icons/hicolor/48x48/apps/protron.png
cp assets/icons/128x128.png ~/.local/share/icons/hicolor/128x128/apps/protron.png
cp assets/icons/256x256.png ~/.local/share/icons/hicolor/256x256/apps/protron.png
cp assets/icons/512x512.png ~/.local/share/icons/hicolor/512x512/apps/protron.png

# Install desktop file
echo "Installing desktop entry..."
cp assets/protron.desktop ~/.local/share/applications/

# Update desktop database
echo "Updating desktop database..."
update-desktop-database ~/.local/share/applications 2>/dev/null || true

# Update icon cache (if possible)
gtk-update-icon-cache ~/.local/share/icons/hicolor/ 2>/dev/null || true

echo ""
echo "Protron installed successfully!"
echo ""
echo "You can now:"
echo "  - Run from terminal: protron"
echo "  - Find it in your applications menu: Protron"
echo "  - The icon should appear correctly in Alt+Tab"
echo ""
echo "Note: You may need to log out and back in for all changes to take effect."