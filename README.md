# FakeStore Flutter App

A complete e-commerce app built with Flutter using the Fake Store API. This app follows Clean MVC architecture with Provider for state management.

## Features

- Splash screen
- User authentication (login/registration)
- Product listing with search and filters
- Shopping cart functionality
- Checkout process with dummy payment simulation
- Order history tracking
- Dark mode support
- Responsive UI for mobile and tablet

## Tech Stack

- **Framework**: Flutter
- **State Management**: Provider
- **Architecture**: Clean MVC
- **Networking**: http package
- **Local Storage**: shared_preferences
- **Image Loading**: cached_network_image
- **UI Enhancements**: flutter_staggered_animations

## Folder Structure

```
lib/
  main.dart
  app/
    app_router.dart
    themes/
      app_theme.dart
  core/
    constants.dart
    errors/
      exceptions.dart
      failure.dart
    utils/
      responsive.dart
      validators.dart
      logger.dart
  data/
    models/
      product_model.dart
      user_model.dart
      cart_item_model.dart
      order_model.dart
    services/
      api_service.dart
      local_storage.dart
  controllers/
    auth_controller.dart
    product_controller.dart
    cart_controller.dart
    order_controller.dart
  providers/
    auth_provider.dart
    product_provider.dart
    cart_provider.dart
    order_provider.dart
    theme_provider.dart
  views/
    splash/
      splash_screen.dart
    auth/
      login_screen.dart
      register_screen.dart
    home/
      home_screen.dart
      product_tile.dart
      product_detail_screen.dart
    cart/
      cart_screen.dart
    checkout/
      checkout_screen.dart
      razorpay_dummy_screen.dart
    orders/
      orders_screen.dart
      order_detail_screen.dart
    shared/
      app_scaffold.dart
      adaptive_appbar.dart
      bottom_nav_bar.dart
  widgets/
    common/
      rounded_button.dart
      quantity_selector.dart
      search_bar.dart
      filter_sheet.dart
      empty_state.dart
      error_retry.dart
```

## Getting Started

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run the app**:
   ```bash
   flutter run
   ```

## Testing

Run the unit tests:
```bash
flutter test
```

## Simulated Payment Flow

The app includes a dummy payment screen that simulates the Razorpay flow:
- Tap "Pay with Card" to simulate a successful payment
- Tap "Simulate Payment Failure" to simulate a failed payment

In a production environment, you would integrate the actual Razorpay SDK and replace the dummy screen.

## Architecture Overview

This app follows the Clean MVC pattern:
- **Models**: Data models representing the app's entities
- **Views**: UI components/screens
- **Controllers**: Business logic
- **Services**: External integrations (API, local storage)
- **Providers**: State management with Provider package
- **Core**: Shared utilities, constants, and error handling

## Responsive Design

The app adapts to different screen sizes:
- Mobile: 2-column product grid
- Tablet (>= 800px): 3-4 column product grid
- Dark mode support with theme persistence

## Dependencies

All required dependencies are listed in `pubspec.yaml`. The app uses only well-known, stable packages.