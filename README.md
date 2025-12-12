# Finance Dashboard

A modern, feature-rich Flutter finance dashboard application with stunning UI/UX, interactive carousels, and dark/light theme support.

## ✨ Features

### 🎨 **Beautiful UI/UX**
- Modern dark and light themes with smooth transitions
- Glassmorphism effects and vibrant gradients
- Responsive design optimized for mobile devices
- Floating navigation bar with smooth animations

### 📊 **Comprehensive Financial Overview**
- **Interactive Carousels**
  - Featured offers and promotions carousel with auto-play
  - Swipeable credit cards carousel with 3D design
  - Personalized financial insights and tips carousel
- **Financial Health Meter** - Visual representation of overall financial wellness
- **Credit Score Tracking** - Monitor credit score with rating and change indicators
- **Investment Portfolio** - Track stocks and investments with real-time changes
- **Bills Reminder** - Never miss a payment with upcoming bills overview
- **Spending Insights** - Categorized spending breakdown with visual charts
- **Financial Goals** - Track progress towards savings and investment goals

### 📈 **Analytics & Visualization**
- Interactive bar charts for weekly statistics
- Line charts with area fills for revenue trends
- Circular progress indicators for goals
- Sparklines for metric trends
- Color-coded performance indicators

### 💳 **Cards Management**
- Multiple credit/debit cards display
- Card details with masked numbers for security
- Individual card balances
- Quick actions per card

### 💰 **Transactions**
- Comprehensive transaction history
- Category-based filtering
- Search functionality
- Transaction details with icons and categories

### 🌓 **Theme Switching**
- Toggle between dark and light modes
- Persistent theme preference
- Smooth animated transitions
- Theme-aware colors across all components

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (^3.10.1)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd dashboard
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  shadcn_flutter: ^0.0.47      # UI components
  fl_chart: ^0.69.0            # Charts and graphs
  flutter_svg: ^2.0.10         # SVG support
  intl: ^0.19.0                # Internationalization
  google_fonts: ^6.2.1         # Custom fonts
  provider: ^6.1.1             # State management
  shared_preferences: ^2.2.2   # Local storage
```

## 🏗️ Project Structure

```
lib/
├── config/
│   ├── theme/
│   │   ├── colors.dart           # Color palettes (dark & light)
│   │   ├── typography.dart       # Text styles
│   │   ├── app_theme.dart        # Theme configurations
│   │   └── theme_colors.dart     # Theme-aware color helper
│   └── constants.dart            # App constants
├── models/
│   ├── transaction.dart
│   ├── card_info.dart
│   ├── user.dart
│   └── chart_data.dart
├── providers/
│   └── theme_provider.dart       # Theme state management
├── screens/
│   ├── home_screen.dart          # Main dashboard
│   ├── analytics_screen.dart     # Analytics view
│   ├── cards_screen.dart         # Cards management
│   └── transactions_screen.dart  # Transaction history
├── services/
│   ├── mock_data_service.dart    # Mock data generator
│   └── format_service.dart       # Formatting utilities
├── widgets/
│   ├── carousels/
│   │   ├── featured_offers_carousel.dart
│   │   ├── credit_cards_carousel.dart
│   │   └── insights_carousel.dart
│   ├── cards/
│   │   ├── balance_card.dart
│   │   ├── financial_health_card.dart
│   │   ├── credit_score_card.dart
│   │   ├── investment_portfolio_card.dart
│   │   ├── bills_reminder_card.dart
│   │   ├── spending_insights_card.dart
│   │   ├── goals_card.dart
│   │   └── activity_feed_card.dart
│   ├── charts/
│   │   ├── bar_chart_widget.dart
│   │   ├── line_chart_widget.dart
│   │   └── circular_chart_widget.dart
│   ├── common/
│   │   ├── custom_app_bar.dart
│   │   ├── theme_toggle_button.dart
│   │   └── carousel_dot_indicator.dart
│   └── navigation/
│       └── bottom_nav_bar.dart
└── main.dart
```

## 🎯 Key Features Implementation

### Sliding Carousels
- **Auto-play functionality** for featured offers (4-second intervals)
- **Swipeable credit cards** with scaling animations
- **Dot indicators** for page position
- **Smooth page transitions** with custom curves

### Theme Switching
- **Provider pattern** for state management
- **SharedPreferences** for theme persistence
- **Animated toggle button** with sun/moon icons
- **Dynamic color system** that adapts all components

### Financial Components
- **Real-time data updates** with mock service
- **Interactive charts** using fl_chart
- **Responsive layouts** for different screen sizes
- **Glassmorphism effects** with gradient overlays

## 🎨 Design Philosophy

- **Modern & Clean**: Minimalist design with focus on content
- **Vibrant Colors**: Carefully selected color palette for both themes
- **Smooth Animations**: Micro-interactions for enhanced UX
- **Accessibility**: High contrast ratios and readable typography
- **Consistency**: Unified design language across all screens

## 🔧 Customization

### Adding New Themes
1. Define colors in `lib/config/theme/colors.dart`
2. Create theme configuration in `lib/config/theme/app_theme.dart`
3. Update `ThemeProvider` to support new theme

### Adding New Carousels
1. Create widget in `lib/widgets/carousels/`
2. Add data method in `lib/services/mock_data_service.dart`
3. Integrate in desired screen

### Modifying Colors
- Dark theme: `AppColors` class
- Light theme: `AppColorsLight` class
- Both classes have matching properties for seamless switching

## 📱 Screenshots

*Add screenshots of your app here*

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)

## 🙏 Acknowledgments

- [shadcn_flutter](https://pub.dev/packages/shadcn_flutter) for beautiful UI components
- [fl_chart](https://pub.dev/packages/fl_chart) for chart implementations
- Flutter community for amazing packages and support

---

Made with ❤️ using Flutter
