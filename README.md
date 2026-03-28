# Paywall App

A Flutter application demonstrating a complete subscription flow with onboarding, paywall, and state persistence using MVVM architecture with Provider and GetIt.

## Features

- ✅ Two-screen onboarding flow
- ✅ Paywall with monthly/yearly subscription options
- ✅ Premium content screen
- ✅ Persistent subscription state using SharedPreferences
- ✅ Automatic navigation based on user state
- ✅ Clean MVVM architecture
- ✅ Dependency injection with GetIt

## Project Structure

```
lib/
├── main.dart                 # App entry point with navigation logic
├── models/
│   └── subscription.dart     # Subscription data model with JSON serialization
├── services/
│   └── subscription_service.dart  # Business logic for subscription & persistence
├── providers/
│   └── subscription_provider.dart  # ChangeNotifier provider for state management
└── screens/
    ├── onboarding_screen.dart  # 2-screen onboarding flow
    ├── paywall_screen.dart     # Subscription selection with purchase simulation
    └── main_screen.dart        # Premium content display
```

## Architecture

### MVVM with Provider + GetIt

**Model Layer:**
- `Subscription` model with serialization for persistence

**ViewModel Layer:**
- `SubscriptionProvider` - state management using ChangeNotifier
- `SubscriptionService` - business logic and SharedPreferences integration

**View Layer:**
- Three main screens with FutureBuilder patterns for async operations
- Consumer widgets for reactive UI updates

**Dependency Injection:**
- GetIt singleton for service registration
- Initialized in `main()` before app startup

## User Flow

1. **App Startup**
   - If onboarding not seen → Show OnboardingScreen
   - Else if no premium subscription → Show PaywallScreen
   - Else → Show MainScreen (premium content)

2. **Onboarding** (2 screens)
   - Welcome message with rocket icon
   - Premium benefits description
   - Pagination dots and navigation buttons

3. **Paywall**
   - Display monthly ($9.99) and yearly ($49.99) options
   - Yearly marked as "Best Value" with 58% discount
   - 2-second simulated purchase with loading indicator
   - Success message and navigation to main screen

4. **Main Screen**
   - Subscription info in header
   - Featured content cards
   - Benefits list
   - Settings menu for testing
   - Reset functionality for development

## State Persistence

**Keys used in SharedPreferences:**
- `subscription_data` - Serialized Subscription object (JSON)
- `onboarding_seen` - Boolean flag for onboarding completion

**Update Flow:**
1. User purchases subscription
2. `SubscriptionService.purchaseSubscription()` saves to SharedPreferences
3. `SubscriptionProvider` fetches and notifies listeners
4. UI automatically rebuilds based on new state

## Getting Started

### Prerequisites
- Flutter SDK 3.10.8+
- Dart SDK 3.10.8+

### Installation

1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd paywall
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Dependencies

- **provider: ^6.0.0** - State management
- **get_it: ^7.6.0** - Service locator/dependency injection
- **shared_preferences: ^2.2.0** - Local persistence
- **flutter_lints: ^6.0.0** - Code quality

## Testing

### Manual Testing Checklist

1. **First Launch**: Should show onboarding
2. **Onboarding**: 
   - Navigate through 2 screens
   - Press "Continue" to go to paywall
3. **Paywall**:
   - Select Monthly or Yearly
   - Watch loading animation
   - See success message
   - Navigate to main content
4. **State Persistence**:
   - Kill and restart app
   - Should go directly to main screen
5. **Reset** (from settings on main screen):
   - Clears all data
   - Returns to onboarding on next restart

## Improvements for Extended Development

### Short-term (High Priority)
- Add proper error handling for purchase failures
- Implement actual app purchase SDK (RevenueCat/Stripe)
- Add animations for screen transitions
- Implement Riverpod for better state management scalability

### Medium-term (Medium Priority)
- Add push notifications for promotional offers
- Implement analytics/user tracking
- Add more content on main screen (pagination, filtering)
- Implement dark mode support
- Add localization (multi-language support)

### Long-term (Nice to Have)
- Implement subscription management (view current subscription, upgrade/downgrade)
- Add subscription restoration (detect existing purchases)
- Implement fraud detection for purchases
- Add AB testing for paywall variants
- Implement cohort analysis

## Code Quality

- Clean separation of concerns (Model-ViewModel-View)
- No business logic in widgets
- Proper error handling with mounted checks
- Follows Flutter/Dart best practices
- Minimal UI with focus on functionality

## Performance Considerations

- Lazy initialization of services
- Efficient SharedPreferences usage (serialized to JSON)
- Provider notifyListeners() only when state actually changes
- Proper disposal of resources

## Known Limitations

- Purchase simulation doesn't validate subscription dates
- No network connectivity (purely local)
- No user authentication
- Simple UI (design is minimal, focused on functionality)

## API Reference

### SubscriptionService

```dart
// Initialize service (required before use)
await service.init()

// Get current subscription
Subscription subscription = await service.getSubscription()

// Purchase a subscription
await service.purchaseSubscription(SubscriptionType.yearly)

// Check if onboarding was seen
bool seen = await service.isOnboardingSeen()

// Mark onboarding as complete
await service.setOnboardingSeen()

// Clear all data
await service.resetAll()
```

### SubscriptionProvider

```dart
// Initialize provider (done automatically in main.dart)
await provider.init()

// Purchase subscription
await provider.purchaseSubscription(SubscriptionType.monthly)

// Complete onboarding
await provider.completeOnboarding()

// Reset all data
await provider.resetAll()

// Access current state
Subscription subscription = provider.subscription
bool onboardingSeen = provider.onboardingSeen
```

## Architecture Decision Records

### Why MVVM?
- Clear separation between business logic and UI
- Easy to test services independently
- Provider's ChangeNotifier aligns well with MVVM
- Scales well as the app grows

### Why GetIt?
- Simple, lightweight dependency injection
- No complex configuration needed
- Fast initialization
- Clear service registration at app startup

### Why SharedPreferences?
- Lightweight, no setup required
- Perfect for key-value data like subscription state
- Cross-platform support (iOS, Android, Web, etc.)
- JSON serialization keeps data structured

## Future Video Walkthrough Notes

- Show how GetIt provides clean dependency injection
- Demonstrate SharedPreferences persistence across app restarts
- Highlight Provider's reactive UI updates
- Explain navigation logic based on subscription state
- Show paid subscription blocking content until purchase

## License

MIT
