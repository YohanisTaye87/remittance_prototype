# Remittance App Prototype

A fully functional Flutter remittance application built with clean architecture and Riverpod state management.

## Features

### ✅ Implemented Features

1. **User Authentication**
   - Registration with validation (email format, strong password requirements)
   - Login functionality
   - Secure password validation (minimum 6 characters, uppercase letter, number)
   - Persistent login state using SharedPreferences

2. **Wallet Dashboard**
   - Display wallet balance and currency
   - View recent transactions with complete details:
     - Transaction ID
     - Amount sent
     - Recipient name and bank
     - Date and time
     - Transaction status
   - Pull-to-refresh functionality

3. **Money Transfer**
   - Send money to other users with:
     - Recipient details (name, email/phone)
     - Bank name and account number
     - Amount and currency selection
   - Real-time balance validation
   - Loading states during transfer
   - Success/failure feedback
   - Dynamic wallet balance update
   - Transaction history automatically updated

4. **Exchange Rate Calculator**
   - Real-time currency conversion
   - Support for multiple currencies (USD, EUR, GBP, ETB)
   - Swap currencies functionality
   - Display current exchange rates
   - Interactive amount input with instant conversion

5. **Theme Support**
   - Light and dark mode
   - Theme toggle in dashboard
   - Persistent theme preference
   - Material Design 3 implementation

## Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/
│   ├── constants/      # App-wide constants
│   ├── theme/          # Theme configuration
│   └── utils/          # Utility functions (validators)
├── data/
│   ├── models/         # Data models
│   ├── datasources/    # Local data source (SharedPreferences)
│   └── repositories/   # Business logic layer
├── presentation/
│   ├── providers/      # Riverpod state management
│   └── pages/          # UI pages
└── main.dart           # App entry point
```

## State Management

Uses **Flutter Riverpod 2.6.1** with:
- `StateNotifierProvider` for authentication state
- `StateNotifierProvider` for wallet and transactions
- `StateNotifierProvider` for exchange rate calculations
- `StateNotifierProvider` for theme management
- Clean separation of state and UI

## Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.6.1      # State management
  shared_preferences: ^2.3.3     # Local storage
  uuid: ^4.5.1                   # Transaction ID generation
  intl: ^0.19.0                  # Date formatting
```

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)

### Installation

1. Navigate to the project directory:
   ```bash
   cd remitance_prototype
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Usage Guide

### First Time Setup

1. **Register an Account**
   - Enter your full name
   - Provide a valid email address
   - Create a strong password (min 6 chars, 1 uppercase, 1 number)
   - Confirm password
   - Click "Register"
   - You'll receive an initial wallet balance of $10,000 USD

2. **Login**
   - Enter registered email and password
   - Click "Login"

### Using the Dashboard

- View your current wallet balance
- See recent transactions
- Access quick actions:
  - Send Money
  - Exchange Rate Calculator
- Toggle theme (light/dark mode)
- Logout when needed

### Sending Money

1. Click "Send Money" from the dashboard
2. Enter recipient details:
   - Full name
   - Email or phone
   - Bank name
   - Account number
3. Enter transfer amount and select currency
4. Click "Send Money"
5. Confirmation message will appear
6. Wallet balance updates automatically
7. Transaction appears in history

### Exchange Rate Calculator

1. Click "Exchange" from the dashboard
2. Select source currency
3. Enter amount to convert
4. Select target currency
5. View converted amount in real-time
6. Use swap button to reverse currencies
7. View current exchange rates table

## Validation Rules

### Email
- Valid email format required
- Example: user@example.com

### Password
- Minimum 6 characters
- At least 1 uppercase letter
- At least 1 number
- Example: Password123

### Transfer Amount
- Must be greater than 0
- Sufficient wallet balance required
- Numeric input only

### Account Number
- Minimum 8 digits
- Required field

## Mock Data

### Initial Setup
- Starting balance: $10,000 USD
- Mock authentication (local storage)

### Exchange Rates (Base: USD)
- USD: 1.00
- EUR: 0.92
- GBP: 0.79
- ETB (Ethiopian Birr): 125.00

## Technical Highlights

1. **Clean Code**: Follows Dart best practices and linting rules
2. **Type Safety**: Strong typing throughout the codebase
3. **Error Handling**: Comprehensive validation and error feedback
4. **User Experience**: Loading states, pull-to-refresh, smooth animations
5. **Responsive Design**: Works on various screen sizes
6. **State Persistence**: Login state and preferences saved locally
7. **Mock API Simulation**: Realistic delays for auth and transfers

## Future Enhancements

Potential features to add:
- Biometric authentication
- Transaction filtering and search
- Receipt generation
- Push notifications
- Multiple wallet accounts
- Real exchange rate API integration
- Transaction categories
- Spending analytics

## Project Structure Details

### Models
- `UserModel`: User authentication data
- `WalletModel`: Wallet balance and currency
- `TransactionModel`: Complete transaction details

### Providers
- `authProvider`: Manages authentication state
- `walletProvider`: Handles wallet and transactions
- `exchangeProvider`: Exchange rate calculations
- `themeProvider`: Theme mode management

### Pages
- `LoginPage`: User login interface
- `RegisterPage`: New user registration
- `DashboardPage`: Main wallet overview
- `SendMoneyPage`: Money transfer form
- `ExchangeRatePage`: Currency converter

## License

This is a prototype project for demonstration purposes.

## Author

Built with Flutter and ❤️
