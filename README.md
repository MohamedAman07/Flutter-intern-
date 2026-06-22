# Custom UI Designer

Dynamically customize your Flutter e-commerce app's entire theme with Custom UI Designer. Modify
primary color, dark/light mode, font size, and card style seamlessly across all screens — in real
time.

## Features

The `custom_ui_designer` package allows users to dynamically change the app's UI theme from a
built-in Settings panel, providing live customization options for various UI elements. Key features
include:

* Change the primary color dynamically, using preset swatches or a full custom color picker.
* Toggle between Light and Dark mode instantly across every screen.
* Adjust font size (Small / Normal / Large) app-wide.
* Switch card style between Rounded and Sharp corners.
* Live preview card inside Settings shows changes before applying.
* Pre-built E-Commerce Home screen (search bar, banner carousel, categories, previous orders,
  product grid) to demo the theming system out of the box.

## Getting Started

To get started with the `custom_ui_designer` package, follow these steps:

1. Add the package to your `pubspec.yaml` file:

```yaml
dependencies:
  custom_ui_designer: ^1.0.0
```

2. Run `flutter pub get` to install the package.
3. Import the package in your Dart code:

```dart
import 'package:custom_ui_designer/custom_ui_designer.dart';
```

## Usage

Wrap your app with `HyperMartHome`, or use the `ThemeProvider` and `CartProvider` directly to build
your own screens with the same theming system. Open the Settings drawer from the hamburger icon (☰)
in the AppBar to change the primary color, mode, font size, and card style live.

```dart
void main() => runApp(const MaterialApp(home: HyperMartHome()));
```

## Examples

Check the `/example` directory for a comprehensive example on how to use the package.

To run the example, navigate to the example directory and execute `main.dart`:

```
cd example
flutter pub get
flutter run
```

## Additional Information

* Find more information on [GitHub](https://github.com/MohamedAman07/Flutter-inter)
* Contribute by filing issues or making pull requests

## Team Members

This project was collaboratively developed by the students of **Ramco Institute of Technology**.

### Team

- Shanthosh P
- Shriman Vettri Velavaa K
- S Athi Venkatesh
- Harish A
- Aravindh Srinivas V
- Ajay Saravanan S
- R Siva Kumar
- Mohamed Aman S

## College

**Ramco Institute of Technology**  
Department of Computer Science and Engineering
