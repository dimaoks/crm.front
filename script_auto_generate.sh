# Path to SDK Flutter
FLUTTER_PATH="/Users/eugenekrasnopolskiy/work/flutter/3.38.5/flutter"

# Run the commands for the root directory
echo "Executing commands in the root directory"
 ("$FLUTTER_PATH/bin/dart" pub get && "$FLUTTER_PATH/bin/dart" run build_runner build --delete-conflicting-outputs)