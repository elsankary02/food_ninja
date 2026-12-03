
<div align="center">

# 🥷 Food Ninja

**A food delivery and grocery shopping app built with Flutter.**

Browse grocery products and beverages, explore product details, and navigate through a food shopping experience.

![Flutter](https://img.shields.io/badge/Flutter-Dart%203.9.2-02569B?logo=flutter&logoColor=white)
![State](https://img.shields.io/badge/State-Riverpod-7B61FF)
![Networking](https://img.shields.io/badge/Networking-Dio-0A7EA4)
![Localization](https://img.shields.io/badge/Locale-Arabic%20%7C%20English-C59B27)
![Themes](https://img.shields.io/badge/Theme-Light%20%26%20Dark-13221B)

</div>

---

## Screens

<p align="center">
  <img
    src="https://github.com/user-attachments/assets/2ee03878-5572-473e-b282-60be0b294fc8"
    alt="Food Ninja application preview"
    width="100%"
  />
</p>

<p align="center">
  <img
    src="https://github.com/user-attachments/assets/5468d74b-b86a-4b47-8d2c-7351f38181d2"
    alt="Food Ninja application screens"
    width="100%"
  />
</p>

<p align="center"><sub>Food Ninja application previews</sub></p>

## Features

| Module | What it does |
| --- | --- |
| **Home** | Browse featured products, special deals, groceries, and beverages. |
| **Groceries** | Explore grocery products displayed in a grid layout. |
| **Beverages** | Browse available beverages and product details. |
| **Product Details** | View product images, descriptions, and prices. |
| **Filters** | Explore product filtering options through category selections. |
| **Shopping Cart** | View cart items and adjust product quantities. |
| **Checkout** | Navigate through order confirmation, delivery location, and payment method screens. |
| **Authentication** | Login, registration, OTP verification, and profile completion flows with API services. |
| **Profile** | View profile information, personal details, and order screens. |
| **Favorites** | Access the favorites screen and its product interface. |
| **Chat** | Chat and call interface screens. |
| **Notifications** | View the notifications screen. |
| **Appearance** | Switch between light and dark themes. |
| **Localization** | Use the application in Arabic or English. |

**Local preferences:** SharedPreferences is used to persist selected language and theme preferences.

**Note:** Product browsing currently uses local model data. Cart, payment, chat, and other screens should not be considered fully integrated backend services.

## Tech stack

| Area | Packages / Technologies |
| --- | --- |
| Framework & Language | `Flutter`, `Dart` |
| State management | `flutter_riverpod`, `riverpod_annotation` |
| Navigation | `auto_route` |
| Networking | `dio` |
| Local preferences | `shared_preferences` |
| Localization | Flutter Localization, `intl`, ARB files |
| Image selection | `image_picker` |
| SVG rendering | `flutter_svg` |
| Image caching | `cached_network_image` |
| Carousel | `carousel_slider` |
| UI components | `salomon_bottom_bar`, `pinput`, `readmore` |
| Icons | `font_awesome_flutter` |
| Typography | Gilroy |

## Architecture

Feature-oriented project structure with separate data, presentation, and shared core components.

```text
lib/
├── app/
│   ├── app.dart
│   ├── boot.dart
│   └── env.dart
│
├── core/
│   ├── components/
│   ├── router/
│   └── utils/
│       ├── constant/
│       ├── extension/
│       └── theme/
│
├── features/
│   ├── data/
│   │   ├── models/
│   │   ├── providers/
│   │   └── services/
│   │
│   └── presentation/
│       ├── auth/
│       ├── main_page/
│       │   ├── cart_page/
│       │   ├── chat_page/
│       │   ├── favourite_page/
│       │   ├── home_page/
│       │   └── profile_page/
│       ├── notifiaction_page/
│       ├── onboarding_page/
│       ├── product_details_page/
│       └── splash_page/
│
├── l10n/
│   ├── app_ar.arb
│   └── app_en.arb
│
└── main.dart
```

The project separates its main responsibilities:

- **Presentation:** Application screens, UI components, and user interactions.
- **Data:** Models, Riverpod providers, and API services.
- **Core:** Shared components, routing, constants, extensions, and themes.
- **App:** Application setup, initialization, and environment configuration.

## State Management & Local Preferences

Food Ninja uses **Riverpod** for application state and provider management.

`SharedPreferences` is used for:

- Persisting the selected application theme.
- Saving the selected language.
- Providing local preferences during application initialization.

## Networking & API

The project uses **Dio** for HTTP requests.

Implemented API service operations include:

- User registration.
- OTP verification and resend.
- Profile completion.
- Fetching user information.
- Logout.
- Account deletion.

The API base URL is configured in `lib/app/env.dart`.

**Important:** The current configured URL points to `invesier.com/api/v1`. Verify that this is the intended backend before running API-dependent features.

## Localization & Themes

- Arabic and English localization using ARB translation files.
- Light and dark theme support.
- Persisted language and theme preferences.
- Custom Gilroy typography.

## Getting started

**Requirements:**

- Flutter SDK compatible with the Dart SDK constraint in `pubspec.yaml` (`^3.9.2`).
- Android Studio or VS Code.
- An Android emulator or connected device.

**Installation:**

```bash
git clone https://github.com/elsankary02/food_ninja.git
cd food_ninja
flutter pub get
flutter run
```

## Project Status

Food Ninja is a Flutter application project that demonstrates UI development, state management, navigation, localization, and API service integration.

The project currently combines locally defined product data and UI flows with API services for user-related operations.

Some screens, including payment, chat, and order-related flows, are UI implementations and are not presented as fully integrated services.

## Author

**Mohamed Ibrahim (ElSankary)**

- [GitHub](https://github.com/elsankary02)

---

<div align="center">

Made with ❤️ using Flutter

**Food Ninja — Fresh Food, Better Experience. 🥷**

</div>
