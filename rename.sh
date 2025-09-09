#!/bin/bash
# Original from https://github.com/iwritecodeforyou/rename_flutter_project/tree/main
# This one just removes the generation of icons since i have them already

set -e  # Exit immediately if any command fails
# OS Detection
OS_TYPE="$(uname)"
IS_WINDOWS=false
if [[ "$OS_TYPE" == *"MINGW"* || "$OS_TYPE" == *"MSYS"* || "$OS_TYPE" == *"CYGWIN"* ]]; then
  IS_WINDOWS=true
fi
# Git Bash/WSL Warning for Windows users
if [ "$IS_WINDOWS" = true ]; then
  echo ""
  echo "⚠️  Windows Detected!"
  echo "🔔 IMPORTANT: Please run this script inside Git Bash or WSL."
  echo "❌ It will NOT work correctly in normal Command Prompt (cmd.exe) or PowerShell."
  echo "✅ If you don't have Git Bash installed, get it from https://gitforwindows.org/"
  echo ""
fi
echo ""
echo "🚀 Welcome to the Flutter Project Branding Setup Wizard!"
echo "💬 This will update your project name, package name, app icon, and clean imports."
echo ""
# Helper function for reading input
read_input() {
  if [ "$IS_WINDOWS" = true ]; then
    read -p "$1" value
  else
    read -rp "$1" value
  fi
  echo "$value"
}
# Extract old app name from pubspec.yaml
oldAppName=$(grep '^name:' pubspec.yaml | awk '{print $2}')
# Extract old SDK version
oldSdkVersion=$(grep '^  sdk:' pubspec.yaml | awk '{print $2}')
# 1. Ask for new App Name
echo "📝 Step 1: App Name"
echo "Please enter your NEW Flutter project name."
echo "✅ Example: base_nest"
echo "Tip: Use only lowercase letters, numbers, and underscores (_) without spaces."
appName=$(read_input "App Name: ")
# 2. Ask for new Package Name
echo ""
echo "📝 Step 2: Package Name"
echo "Please enter your NEW Android/iOS/Macos/Linux/Web/Windows package name (applicationId)."
echo "✅ Example: com.example.basenest"
echo "Tip: Use your domain in reverse + project name (no spaces, all lowercase)."
packageName=$(read_input "Package Name: ")
# 3 Ask for the App Title
echo ""
echo "📝 Step 3: App Title"
echo "Please enter your NEW Android/iOS/Macos/Linux/Web/Windows App title (appName)."
echo "✅ Example: Awesome Flutter Template"
echo "Tip: This is not used as an identifier, but as a name for the app."
appTitle=$(read_input "App Title: ")

# 4. Update pubspec.yaml (App Name)
echo ""
echo "📄 Step 4: Updating pubspec.yaml..."
if [ -f pubspec.yaml ]; then
  sed -i.bak "s/^name: .*/name: ${appName}/" pubspec.yaml
  echo "✅ App name updated to '$appName' in pubspec.yaml."
else
  echo "❌ Error: pubspec.yaml not found! Are you inside the project root?"
  exit 1
fi
# 5. Add environment SDK constraint if missing
if ! grep -q "environment:" pubspec.yaml; then
  echo "🔧 Adding environment SDK constraint (>= Dart 3.7.0)..."
  echo -e "\nenvironment:\n  sdk: '^3.7.0'" >> pubspec.yaml
else
  echo "✅ SDK constraint already exists. (Version: $oldSdkVersion)"
fi
# Run clean just in case
echo "🧹 Cleaning build files..."
flutter clean

# Get the packages
echo "📦 Step 5: Updating dependencies..."
dart pub get
# 5.1 Update all imports
echo ""
echo "🛠 Step 5.1: Updating all Dart imports from 'package:$oldAppName/' to 'package:$appName/'..."
find ./lib -type f -name "*.dart" -print0 | xargs -0 sed -i.bak "s/package:${oldAppName}\//package:${appName}\//g"
echo "✅ All Dart imports updated."

# 5.2 Update app name label
echo "🛠 Step 5.2: Updating app label..."
dart run rename setAppName --value "$appTitle" --targets android,ios,macos,linux,web,windows || true
echo "✅ App name updated."


# 7. Update package name
echo ""
echo "📦 Step 7: Updating Android/iOS/Macos/Linux/Web/Windows package name..."
dart run rename setBundleId --value "$packageName" --targets android,ios,macos,linux,web,windows || true
echo "✅ Package name updated."

# 9. Final pub get
echo ""
echo "🔄 Step 9: Final flutter pub get..."
flutter pub get
echo "✅ Flutter dependencies updated."
# 10. Cleanup temp files
echo ""
echo "🧹 Cleaning temporary backup files..."
find ./lib -type f -name "*.bak" -delete
rm -f pubspec.yaml.bak
rm -f android/app/src/main/AndroidManifest.xml.bak
echo "✅ Cleanup done."
# 11. Finish
echo ""
echo "🎉 Setup completed successfully!"
echo "🚀 Your project is now fully rebranded!"
echo ""
read -rp "🎯 Press [ENTER] to exit..."