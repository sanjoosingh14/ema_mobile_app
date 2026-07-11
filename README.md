# EMA - eCommerce Mobile Application v2.0

A cross-platform eCommerce mobile application built with Flutter for both iOS and Android platforms.

## Overview

EMA is a comprehensive eCommerce solution for YCompany that provides customers with a seamless shopping experience across multiple devices and platforms.

### Key Features

- **Product Catalog**: Product listing, search, filter, and detailed product views
- **User Account Management**: Profile, order history, wishlist, and loyalty program integration
- **Cart & Checkout**: Fast and secure checkout with multiple payment options
- **Real-time Offers**: Context-aware discounts and promotional banners
- **Location Services**: Store locator, navigation assistance, and location-aware notifications
- **Offline Support**: Works seamlessly without internet connectivity
- **Multi-language Support**: English and other languages
- **Advanced Features**: iBeacon support for in-store item location

## Project Structure

```
lib/
├── main.dart                           # App entry point
├── config/                             # Configuration & constants
│   ├── app_config.dart
│   ├── constants.dart
│   └── routes.dart
├── data/                               # Data layer
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── local_storage.dart
│   │   │   └── database_helper.dart
│   │   └── remote/
│   │       ├── api_client.dart
│   │       └── endpoints.dart
│   ├── models/
│   │   ├── product_model.dart
│   │   ├── user_model.dart
│   │   ├── order_model.dart
│   │   └── cart_model.dart
│   └── repositories/
│       ├── product_repository.dart
│       ├── user_repository.dart
│       ├── order_repository.dart
│       └── cart_repository.dart
├── domain/                             # Domain layer (Business logic)
│   ├── entities/
│   │   ├── product.dart
│   │   ├── user.dart
│   │   ├── order.dart
│   │   └── cart.dart
│   └── usecases/
│       ├── get_products_usecase.dart
│       ├── search_products_usecase.dart
│       ├── add_to_cart_usecase.dart
│       └── checkout_usecase.dart
├── presentation/                       # Presentation layer (UI)
│   ├── bloc/
│   │   ├── product/
│   │   ├── cart/
│   │   ├── auth/
│   │   └── order/
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── product_listing_page.dart
│   │   ├── product_detail_page.dart
│   │   ├── cart_page.dart
│   │   ├── checkout_page.dart
│   │   ├── account_page.dart
│   │   ├── orders_page.dart
│   │   ├── wishlist_page.dart
│   │   └── store_locator_page.dart
│   ├── widgets/
│   │   ├── product_card.dart
│   │   ├── cart_item_widget.dart
│   │   ├── payment_method_selector.dart
│   │   └── custom_app_bar.dart
│   └── theme/
│       └── app_theme.dart
├── services/                           # Services
│   ├── location_service.dart
│   ├── notification_service.dart
│   ├── payment_service.dart
│   ├── analytics_service.dart
│   └── offline_service.dart
└── utils/                              # Utilities
    ├── validators.dart
    ├── formatters.dart
    └── logger.dart
```

## Technology Stack

- **Framework**: Flutter 3.x
- **State Management**: BLoC (Business Logic Component)
- **Local Database**: SQLite / Hive
- **API Communication**: Dio
- **Dependency Injection**: GetIt
- **Location Services**: geolocator, google_maps_flutter
- **Notifications**: firebase_messaging
- **Payment Gateway**: stripe_flutter / razorpay_flutter
- **Analytics**: firebase_analytics
- **Offline Support**: Connectivity_plus + local caching

## Non-Functional Requirements Coverage

| Requirement | Implementation |
|---|---|
| High Performance & Responsiveness | BLoC state management, efficient rebuilds, lazy loading |
| Multi-language Support | Internationalization (intl package) |
| Analytics & Crash Reporting | Firebase Analytics, Firebase Crashlytics |
| Scalability & Sustainability | Repository pattern, dependency injection, modular architecture |
| Multi form factor Support | Responsive design, adaptive layouts |
| Slow Network Support | Retry logic, data caching, compression |
| Battery & Memory Optimization | Efficient image loading, background task management |
| Offline Functionality | Local database, sync when online |
| Secure Payments | SSL pinning, encrypted data transmission |

## Architecture

The application follows **Clean Architecture** principles:

1. **Data Layer**: Handles API calls and local storage
2. **Domain Layer**: Contains business logic and use cases
3. **Presentation Layer**: UI components and state management

## Getting Started

### Prerequisites

- Flutter SDK 3.x
- Dart SDK 3.x
- IDE: Android Studio / VS Code

### Installation

```bash
# Clone the repository
git clone https://github.com/sanjoosingh14/ema_mobile_app.git
cd ema_mobile_app

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build

```bash
# Build APK (Android)
flutter build apk

# Build AAB (Android App Bundle)
flutter build appbundle

# Build iOS
flutter build ios
```

## Documentation

- `docs/DAR_Document.md` - Technology Decision & Analysis Report
- `docs/Solution_Architecture.md` - Detailed solution architecture
- `docs/Estimation.md` - Project estimation and timeline

## Contributing

Follow Flutter and Dart best practices. Use meaningful commit messages and create feature branches.

## License

Confidential - Nagarro Software Pvt. Ltd.
