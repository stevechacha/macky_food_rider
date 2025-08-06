# Macky's Food Rider App

A clean and scalable Flutter application for food delivery riders, designed based on Figma UI specifications.

## Features

### 🏠 Dashboard
- Profile completion prompt for new users
- Online/offline status toggle
- Real-time pickup statistics
- Active pickup management
- Wallet balance display

### 🛣️ Routes Management
- Create and manage delivery routes
- Route status tracking (Draft, Reviewing, Approved, Rejected)
- Route editing and deletion
- Route analytics and insights

### 📦 Pickup Management
- View and manage pickup orders
- Status tracking (Pending, In Progress, Completed, Declined)
- Restaurant information and addresses
- Order amount tracking

### 💬 Support Chat
- Real-time chat with support team
- Message history
- File sharing capabilities
- Quick response system

### 👤 Profile & Settings
- User profile management
- Pilot details and availability
- Wallet and earnings tracking
- Account settings and preferences
- FAQ and help section

## Architecture

The app follows a clean, scalable architecture:

```
lib/
├── core/
│   ├── theme/
│   │   └── app_theme.dart          # App-wide theme and styling
│   ├── models/
│   │   ├── user_model.dart         # User data model
│   │   └── pickup_model.dart       # Pickup and route models
│   ├── widgets/
│   │   ├── app_scaffold.dart       # Reusable app scaffold
│   │   └── status_card.dart        # Status and pickup cards
│   └── navigation/
│       └── app_navigation.dart     # Main navigation controller
├── feature/
│   ├── dashboard/
│   │   └── dashboard_screen.dart   # Dashboard screen
│   ├── routes/
│   │   └── routes_screen.dart      # Routes management
│   ├── pickup/
│   │   └── pickup_screen.dart      # Pickup management
│   ├── support/
│   │   └── support_screen.dart     # Support chat
│   └── profile/
│       └── profile_screen.dart     # Profile and settings
└── main.dart                       # App entry point
```

## Design System

### Colors
- **Primary Green**: `#4CAF50` - Main brand color
- **Secondary Green**: `#66BB6A` - Accent color
- **Background**: `#F5F5F5` - Light gray background
- **Surface**: `#FFFFFF` - White surface color
- **Text Primary**: `#212121` - Main text color
- **Text Secondary**: `#757575` - Secondary text color

### Typography
- **Font Family**: Inter
- **Headline 1**: 32px, Bold
- **Headline 2**: 24px, SemiBold
- **Headline 3**: 20px, SemiBold
- **Headline 4**: 18px, SemiBold
- **Body 1**: 16px, Regular
- **Body 2**: 14px, Regular
- **Caption**: 12px, Regular

### Spacing
- **4px**: Extra small spacing
- **8px**: Small spacing
- **12px**: Medium spacing
- **16px**: Standard spacing
- **20px**: Large spacing
- **24px**: Extra large spacing
- **32px**: Section spacing
- **40px**: Page spacing

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd mackys-rider-app-flutter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Dependencies

- **provider**: State management
- **go_router**: Navigation
- **flutter_svg**: SVG support
- **cached_network_image**: Image caching
- **intl**: Internationalization
- **shared_preferences**: Local storage

## Project Structure

### Core Components
- **AppTheme**: Centralized theme management
- **Models**: Data models for users, pickups, and routes
- **Widgets**: Reusable UI components
- **Navigation**: App navigation and routing

### Features
Each feature is organized in its own directory with:
- Screen widgets
- Feature-specific models
- Business logic
- UI components

## Scalability Features

1. **Modular Architecture**: Each feature is self-contained
2. **Reusable Components**: Shared widgets for consistency
3. **Theme System**: Centralized styling for easy customization
4. **State Management**: Provider pattern for scalable state
5. **Navigation**: Clean routing system
6. **Models**: Type-safe data structures

## Contributing

1. Follow the existing code structure
2. Use the established theme system
3. Create reusable components when possible
4. Add proper documentation
5. Test thoroughly before submitting

## License

This project is licensed under the MIT License.

## Support

For support and questions, please contact the development team.
