# 🛍️ ShopEasy — Flutter E-Commerce Product Manager

A minimal, modern e-commerce product management app built with Flutter and Material Design 3. Users can add, remove, filter, and sort products — all stored in-memory using Dart `Map` data structures.

---

## 📸 Overview

<img src="screenshots/second.jpg" alt="Home Screen" width="300"/>

ShopEasy provides a clean, professional interface for managing a product catalog. The app features a warm terracotta color palette inspired by Google's Material Design guidelines, with muted earthy tones for a sophisticated look.

---

## ✨ Features

<img src="screenshots/first.jpg" alt="Home Screen" width="300"/>

| Feature                | Description                                                                |
| ---------------------- | -------------------------------------------------------------------------- |
| **Global Theme**       | Centralized theme controller using `InheritedWidget` for design tokens     |
| **Add Products**       | Bottom sheet form with product name, price, and category selection         |
| **Remove Products**    | Swipe-to-dismiss or tap the delete icon, with confirmation dialog          |
| **Category Filtering** | Horizontal chip row to filter by category (Tech, Cosmetics, Fashion, etc.) |
| **Sorting**            | Sort by Price (Low→High / High→Low) or Date (Newest / Oldest)              |
| **Real-time Count**    | Live item count badge that updates with filters                            |
| **Time Tracking**      | Each product shows a relative timestamp ("Just now", "5m ago", etc.)       |

---

## 🗂️ Project Structure

```
student_list_manager/
├── lib/
│   ├── main.dart              # App entry point & Global Theme Controller
│   └── ecommerce_app.dart     # All UI, state, and logic
├── android/                   # Android platform files
├── ios/                       # iOS platform files
├── pubspec.yaml               # Dependencies & project config
└── README.md                  # This file
```

### File Breakdown

#### `main.dart`

The application entry point and **Global Theme Controller**. It defines the `AppThemeData` (design tokens) and `AppTheme` (InheritedWidget) to provide theme properties globally.

```dart
void main() {
  const theme = AppThemeData();
  runApp(AppTheme(data: theme, child: const EcommerceApp()));
}
```

#### `ecommerce_app.dart`

Contains all application code:

| Component      | Purpose                                                   |
| -------------- | --------------------------------------------------------- |
| `kCategories`  | List of product categories                                |
| `SortOption`   | Enum for the four sorting modes                           |
| `EcommerceApp` | Root `MaterialApp` widget (consumes `AppTheme`)           |
| `HomePage`     | Main stateful screen with product list, filters, and FAB  |

---

## 🎨 Global Theme Controller

The app implements a custom **Global Theme Controller** using Flutter's `InheritedWidget` pattern. This allows for centralized management of all design tokens and easy access throughout the widget tree.

### Architecture:

- **`AppThemeData`**: A centralized data class containing all color tokens (Primary, Surface, Accents, Text, Status, and Category colors).
- **`AppTheme`**: An `InheritedWidget` that wraps the app and provides the theme data to any child widget via `AppTheme.of(context)`.

### Usage Example:

```dart
final t = AppTheme.of(context);
return Scaffold(
  backgroundColor: t.surface,
  appBar: AppBar(backgroundColor: t.primary),
);
```

---

## 🖌️ Design System

### Color Palette

The app uses a **muted terracotta / warm-neutral** palette for a professional, elevated aesthetic:

| Token          | Hex       | Usage                          |
| -------------- | --------- | ------------------------------ |
| `primary`      | `#BF7B5E` | AppBar, FAB, buttons, chips    |
| `primaryDark`  | `#9C5E42` | Headings, price text, emphasis |
| `primaryLight` | `#D4A08A` | Icons, secondary accents       |
| `surface`      | `#FAF7F5` | Scaffold background, dialogs   |
| `cardBorder`   | `#EDE6E0` | Card outlines                  |
| `inputFill`    | `#F5EDE7` | Text field backgrounds         |
| `danger`       | `#C0635A` | Delete actions                 |
| `textPrimary`  | `#3D2E24` | Main body text                 |
| `textMuted`    | `#A89B91` | Timestamps, secondary info     |

### Category Colors

Each category has a unique muted tone for visual distinction:

| Category       | Color     | Tone            |
| -------------- | --------- | --------------- |
| Tech           | `#8B6550` | Warm brown      |
| Cosmetics      | `#B07D6A` | Rose clay       |
| Fashion        | `#9C7B5E` | Camel           |
| Groceries      | `#7A6B5D` | Warm grey-brown |
| Sports         | `#A0735C` | Sienna          |
| Home & Kitchen | `#8E7060` | Cocoa           |
| Books          | `#AA8B72` | Tan             |
| Toys           | `#B5876E` | Salmon clay     |

---

## 🗄️ Data Model

Products are stored as `Map<String, dynamic>` objects in a `List`:

```dart
{
  'name': 'Wireless Earbuds',    // String — product name
  'price': 49.99,                // double — price in USD
  'category': 'Tech',            // String — one of kCategories
  'addedAt': DateTime.now(),     // DateTime — creation timestamp
}
```

> **Note:** Data is stored in-memory only. Products are lost when the app is closed.

---

## 🔀 Sorting Options

| Option                | Behavior                                    |
| --------------------- | ------------------------------------------- |
| **Price: Low → High** | Cheapest items first                        |
| **Price: High → Low** | Most expensive items first                  |
| **Newest First**      | Most recently added items first _(default)_ |
| **Oldest First**      | First-added items first                     |

Sorting is accessible via the sort icon (⇅) in the AppBar.

---

## 📂 Categories

Products can be assigned to one of 8 categories:

`Tech` · `Cosmetics` · `Fashion` · `Groceries` · `Sports` · `Home & Kitchen` · `Books` · `Toys`

Each category has a dedicated **Material icon** and **color** for quick visual recognition. The horizontal filter chip bar allows filtering the list to a single category.

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.8+)
- Android Studio / VS Code with Flutter extension
- An Android emulator or physical device

### Run the App

```bash
# Clone or navigate to the project
cd student_list_manager

# Get dependencies
flutter pub get

# Run on a connected device or emulator
flutter run
```

### Analyze Code

```bash
flutter analyze lib/
```

---

## 🛠️ Tech Stack

| Technology     | Version  | Purpose                     |
| -------------- | -------- | --------------------------- |
| **Flutter**    | 3.8+     | Cross-platform UI framework |
| **Dart**       | 3.8+     | Programming language        |
| **Material 3** | Built-in | Design system & theming     |

### Dependencies

| Package                 | Purpose                      |
| ----------------------- | ---------------------------- |
| `flutter/material.dart` | Core Material Design widgets |
| `cupertino_icons`       | iOS-style icons (optional)   |

> No external packages required — the app uses only Flutter's built-in libraries.

---

## 📱 UI Components

### AppBar

- Terracotta background with store icon and "ShopEasy" title
- Sort popup menu on the right

### Filter Chips

- Horizontal scrollable row below the AppBar
- "All" chip + one chip per category
- Selected chip highlights with light taupe background

### Product Cards

- White card with soft border
- Category icon in a tinted rounded square
- Product name, category badge, and timestamp
- Price displayed prominently on the right
- Delete button with confirmation
- Swipe-to-dismiss support

### Add Product Sheet

- Modal bottom sheet with drag handle
- Text fields for name and price
- Dropdown for category selection
- Validation for empty fields and invalid prices

### Empty State

- Shopping cart icon with prompt text
- Shown when no products exist or filter returns zero results

---

## 📄 License

This project is for educational and personal use.
