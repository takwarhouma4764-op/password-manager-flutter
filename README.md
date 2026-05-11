# My Vault — Password Manager App
A simple Flutter app to store and manage your platform passwords.
Built as a student exam project.

---

## Project Structure

```
lib/
 ├── main.dart              → App entry point, sets the theme
 ├── login_page.dart        → Page 1: login with validation
 ├── platforms_page.dart    → Page 2: list of platforms + search + cards
 └── add_platform_sheet.dart → Bottom sheet to add a new platform
```

---

## How to run

1. Make sure Flutter is installed: https://flutter.dev/docs/get-started/install
2. Open a terminal in this folder
3. Run:
   ```
   flutter pub get
   flutter run
   ```

---

## Login credentials (hardcoded)

In `login_page.dart`, find these two lines and change them to whatever you want:

```dart
final String _validName = 'admin';
final String _validPassword = '1234';
```

---

## How to add real platform logos (optional)

1. Download PNG logos (e.g. from https://www.flaticon.com or https://github.com/simple-icons)
2. Put them in an `assets/logos/` folder
3. Register them in `pubspec.yaml`:
   ```yaml
   flutter:
     assets:
       - assets/logos/instagram.png
       - assets/logos/github.png
   ```
4. In `platforms_page.dart`, replace the letter avatar with:
   ```dart
   Image.asset('assets/logos/instagram.png', width: 26, height: 26)
   ```

---

## Features
- Login screen with name + password validation
- Red error message if credentials are wrong
- Show/hide password toggle
- Platform list with search bar
- Tap a card to see the email and password
- Floating + button to add new platforms
- Clean, human-looking design
