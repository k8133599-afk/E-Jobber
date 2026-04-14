# FuelJobber - Smart Fuel Supply System

A comprehensive Flutter demo application connecting Fuel Jobbers (distributors), Retailers (fuel stations), and Drivers for intelligent fuel delivery management.

## 🎯 Overview

FuelJobber is a modern, mobile-first solution designed to streamline the fuel distribution ecosystem. The app enables:

- **Retailers** to monitor tank levels, place orders, and track deliveries
- **Jobbers** to manage orders, assign drivers, and monitor operations
- **Drivers** to view deliveries, navigate, and update delivery status

## 📱 User Roles

### 1. Retailer (Customer App)
- View real-time tank levels with visual indicators
- Receive low fuel alerts
- Place orders in under 10 seconds
- Track deliveries in real-time
- View order history

### 2. Jobber (Admin/Dispatcher)
- Dashboard with KPIs (orders, revenue, active deliveries)
- Approve/reject incoming orders
- Assign drivers to deliveries
- Monitor all active deliveries
- View driver availability

### 3. Driver
- View assigned deliveries list
- Navigate to delivery locations
- Update delivery status (Assigned → In Transit → Arrived → Delivered)
- Report delivery issues
- Track performance stats

## 🏗️ Architecture

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── models.dart              # Data models (Order, Tank, Driver, User)
├── providers/
│   ├── auth_provider.dart       # Authentication state
│   ├── orders_provider.dart     # Order management
│   ├── tank_provider.dart       # Tank monitoring
│   └── driver_provider.dart     # Driver management
├── screens/
│   ├── common/
│   │   └── role_selection_screen.dart
│   ├── retailer/
│   │   ├── retailer_main_screen.dart
│   │   ├── retailer_dashboard_screen.dart
│   │   ├── retailer_orders_screen.dart
│   │   ├── retailer_alerts_screen.dart
│   │   ├── retailer_profile_screen.dart
│   │   ├── place_order_screen.dart
│   │   ├── order_tracking_screen.dart
│   │   └── order_confirmation_screen.dart
│   ├── jobber/
│   │   ├── jobber_main_screen.dart
│   │   ├── jobber_dashboard_screen.dart
│   │   ├── jobber_orders_screen.dart
│   │   ├── jobber_order_detail_screen.dart
│   │   ├── jobber_drivers_screen.dart
│   │   └── jobber_more_screen.dart
│   └── driver/
│       ├── driver_main_screen.dart
│       ├── driver_deliveries_screen.dart
│       ├── driver_delivery_detail_screen.dart
│       ├── driver_map_screen.dart
│       └── driver_profile_screen.dart
└── utils/
    └── mock_data.dart           # Mock data for demo
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / Xcode (for emulators)

### Installation

1. **Clone the repository**
   ```bash
   cd fuel_jobber_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1          # State management
  google_fonts: ^6.1.0      # Typography
  percent_indicator: ^4.2.3 # Progress indicators
  fl_chart: ^0.66.0         # Charts (future use)
  intl: ^0.19.0             # Date/number formatting
  uuid: ^4.3.3              # UUID generation
```

## 🎨 Design System

### Color Palette
- **Primary:** `#1E88E5` (Blue - Trust, Reliability)
- **Secondary:** `#FFA726` (Orange - Energy, Action)
- **Success:** `#43A047` (Green - Complete, Safe)
- **Warning:** `#FB8C00` (Amber - Caution, Low)
- **Danger:** `#E53935` (Red - Critical, Failed)
- **Background:** `#F5F7FA` (Light gray)
- **Surface:** `#FFFFFF` (White cards)

### Typography
- Font: Inter (via Google Fonts)
- Headlines: 24-32px, SemiBold
- Body: 16px, Regular
- Captions: 14px, Regular

## 🔄 Key User Flows

### 1. Retailer Places Order
```
Dashboard → Tap "Order Fuel" → Select Quantity → Place Order → Confirmation
```
**Time Target:** < 10 seconds

### 2. Jobber Approves & Assigns
```
Dashboard → Tap Order → Review → Select Driver → Approve & Assign
```

### 3. Driver Completes Delivery
```
Delivery List → Tap Order → Start → Arrived → Complete → Photo/Notes
```

## 📊 Features

### Tank Monitoring
- Visual tank level indicator with percentage
- Color-coded status (Green/Orange/Red)
- Low fuel alerts
- Suggested order quantity

### Order Management
- Quick order placement with smart defaults
- Multiple fuel types (Diesel, Petrol, CNG)
- Delivery preferences (Standard/Express)
- Real-time order tracking

### Delivery Tracking
- Status timeline visualization
- Driver information
- ETA estimation
- Live location (mock)

### Edge Cases Handled
- Failed delivery reporting
- Quantity mismatch capture
- Driver unavailability
- Order rejection with reason
- Offline mode support

## 🧪 Testing

The app includes mock data for demonstration:
- 3 user roles with sample accounts
- 6 sample orders (various statuses)
- 5 sample drivers
- 3 sample tanks

## 🔮 Future Enhancements

- [ ] Real-time GPS tracking with Google Maps
- [ ] Push notifications (Firebase)
- [ ] Payment gateway integration
- [ ] Analytics dashboard with charts
- [ ] Multi-language support
- [ ] Dark mode
- [ ] Offline sync
- [ ] Biometric authentication

## 📄 License

This is a demo application created for educational purposes.

## 🤝 Contributing

This is a demo project. For production use, additional security, error handling, and testing would be required.

---

**Built with Flutter 💙**
