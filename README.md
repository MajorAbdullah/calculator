# Colorful Calculator

A colorful calculator app built with Flutter that provides a beautiful interface for basic arithmetic operations.


## Screenshots

<p align="center">
  <img src="assets/calc%20image.jpg" alt="Calculator Screenshot" width="300" />
</p>

_A screenshot of the Colorful Calculator app UI._

## Features

- Clean, modern UI with a dark theme and colorful buttons
- Basic arithmetic operations: addition, subtraction, multiplication, division
- Additional features: clear, positive/negative toggle, decimal point
- Responsive design that works on various screen sizes

## App Structure

The app consists of:

- Calculator display showing input and results
- Colorful operation buttons
- Number pad with a modern design

## Table of Contents

- [Overview](#overview)
- [Installation &amp; Setup](#installation--setup)
- [Features](#features)
- [Project Structure](#project-structure)
- [Development &amp; Testing](#development--testing)
- [Screenshots](#screenshots)
- [License &amp; Credits](#license--credits)

## Overview

**Colorful Calculator** is a Flutter-based mobile application that provides users with a visually appealing and intuitive interface for performing basic arithmetic operations. The app is designed for both Android and iOS platforms, featuring a modern UI, responsive layout, and smooth user experience.

## Installation & Setup

1. **Clone the repository:**

   ```sh
   git clone <repo-url>
   cd marshmalow
   ```
2. **Install dependencies:**

   ```sh
   flutter pub get
   ```
3. **Run the app:**

   ```sh
   flutter run
   ```

   You can specify a device or emulator using `-d <device-id>`.

## Features

- **Basic Operations:** Addition, subtraction, multiplication, division
- **Clear Function:** Reset input and output
- **Positive/Negative Toggle:** Switch between positive and negative values
- **Decimal Support:** Input and calculate decimal numbers
- **Responsive Design:** Adapts to various screen sizes
- **Modern UI:** Colorful buttons, dark theme, Material 3 support

## Project Structure

```
lib/
  main.dart         # Main application code
android/            # Android platform files
ios/                # iOS platform files (if present)
test/               # Widget and unit tests
pubspec.yaml        # Project metadata and dependencies
README.md           # Project documentation
```

## Development & Testing

- **Run tests:**
  ```sh
  flutter test
  ```
- **Build APK/iOS:**
  ```sh
  flutter build apk   # For Android
  flutter build ios   # For iOS
  ```
- **Contributing:**
  Pull requests and issues are welcome. Please follow standard Flutter/Dart style guidelines.

## License & Credits

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.

Developed using [Flutter](https://flutter.dev/).
