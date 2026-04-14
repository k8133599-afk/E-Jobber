# FuelJobber - App Structure & Screen Inventory

## 📱 Screen Inventory

### Common Screens (1)
| Screen | File | Purpose |
|--------|------|---------|
| Role Selection | `role_selection_screen.dart` | Entry point - select user role |

---

### Retailer Screens (8)

| # | Screen | File | Key Features |
|---|--------|------|--------------|
| 1 | Main Navigation | `retailer_main_screen.dart` | Bottom nav (Home, Orders, Alerts, Profile) |
| 2 | Dashboard | `retailer_dashboard_screen.dart` | Tank status, quick actions, active orders |
| 3 | Place Order | `place_order_screen.dart` | Fuel type, quantity, delivery preference |
| 4 | Order Tracking | `order_tracking_screen.dart` | Timeline, map, driver info |
| 5 | Order Confirmation | `order_confirmation_screen.dart` | Success screen with order details |
| 6 | Orders List | `retailer_orders_screen.dart` | Active & history tabs |
| 7 | Alerts | `retailer_alerts_screen.dart` | Notifications, low fuel alerts |
| 8 | Profile | `retailer_profile_screen.dart` | Account, settings, tank config |

---

### Jobber Screens (6)

| # | Screen | File | Key Features |
|---|--------|------|--------------|
| 1 | Main Navigation | `jobber_main_screen.dart` | Bottom nav (Dashboard, Orders, Drivers, More) |
| 2 | Dashboard | `jobber_dashboard_screen.dart` | KPIs, pending orders, active deliveries |
| 3 | Orders List | `jobber_orders_screen.dart` | Tabs: Pending, Active, Completed, All |
| 4 | Order Detail | `jobber_order_detail_screen.dart` | Approve/reject, assign driver |
| 5 | Drivers | `jobber_drivers_screen.dart` | Available, busy, offline driver lists |
| 6 | More | `jobber_more_screen.dart` | Profile, settings, support |

---

### Driver Screens (5)

| # | Screen | File | Key Features |
|---|--------|------|--------------|
| 1 | Main Navigation | `driver_main_screen.dart` | Bottom nav (Deliveries, Map, Profile) |
| 2 | Deliveries | `driver_deliveries_screen.dart` | Assigned deliveries list |
| 3 | Delivery Detail | `driver_delivery_detail_screen.dart` | Status update, navigation |
| 4 | Map | `driver_map_screen.dart` | Delivery locations (placeholder) |
| 5 | Profile | `driver_profile_screen.dart` | Stats, shift status, settings |

---

## 🔄 User Flows

### Flow 1: Retailer - First Order
```
┌─────────────────────────────────────────────────────────────────┐
│  Role Selection → Retailer Dashboard → Place Order              │
│                                                                  │
│  [Select Role]    [View Tank]        [Select Fuel]             │
│       ↓              [Quick Order]    [Set Quantity]           │
│  [Retailer]            ↓              [Delivery Type]          │
│       ↓           [Order Screen]           ↓                   │
│  [Dashboard]           ↓              [Place Order]            │
│       ↓           [Fuel Type]              ↓                   │
│  [Success] ←────── [Quantity] ←──── [Confirmation]             │
└─────────────────────────────────────────────────────────────────┘
```

### Flow 2: Jobber - Approve & Assign
```
┌─────────────────────────────────────────────────────────────────┐
│  Dashboard → Pending Order → Order Detail → Assign Driver       │
│                                                                  │
│  [View KPIs]    [Tap Order]    [Review Details]  [Select]      │
│       ↓              ↓                ↓              ↓         │
│  [Pending List]  [Details]    [Approve/Reject]   [Driver]      │
│       ↓              ↓                ↓              ↓         │
│  [Tap to Open]  [View Info]   [Assign Driver]   [Confirm]      │
│       ↓              ↓                ↓              ↓         │
│  [Assigned] ←────────────────────────────────── [Success]      │
└─────────────────────────────────────────────────────────────────┘
```

### Flow 3: Driver - Complete Delivery
```
┌─────────────────────────────────────────────────────────────────┐
│  Deliveries → Delivery Detail → Status Updates → Complete       │
│                                                                  │
│  [View List]    [Tap Order]     [Start] → [Arrived]            │
│       ↓              ↓                              ↓          │
│  [Select]       [Details]                      [Complete]      │
│       ↓              ↓                              ↓          │
│  [Open Detail]  [Navigate]                   [Enter Qty]       │
│       ↓              ↓                              ↓          │
│  [Status Btn]   [Update Status]              [Add Notes]       │
│       ↓              ↓                              ↓          │
│  [Delivered] ←──────────────────────────────── [Success]       │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📊 Data Models

### Order
```dart
Order {
  id: String
  retailerId: String
  retailerName: String
  fuelType: Diesel | Petrol | CNG
  quantityLitres: double
  pricePerLitre: double
  totalAmount: double
  status: Pending | Approved | Assigned | InTransit | Arrived | Delivered | Cancelled | Failed
  deliveryType: Standard | Express | Scheduled
  driverId: String?
  driverName: String?
  createdAt: DateTime
  deliveredAt: DateTime?
}
```

### Tank
```dart
Tank {
  id: String
  retailerId: String
  name: String
  fuelType: Diesel | Petrol | CNG
  capacityLitres: double
  currentLevelLitres: double
  lowThresholdPercent: double (default: 20%)
  lastUpdated: DateTime
}
```

### Driver
```dart
Driver {
  id: String
  name: String
  phone: String
  vehicleNumber: String
  tankerCapacity: double
  status: Offline | Available | Busy | OnBreak
  currentLat: double?
  currentLng: double?
  currentOrderId: String?
  rating: double
  totalDeliveries: int
}
```

---

## 🎨 UI Components

### Reusable Widgets Pattern

```dart
// Cards
_SectionCard      // White card with title section
_KPICard          // Dashboard metric card
_OrderCard        // Order list item
_DeliveryCard     // Driver delivery item

// Form Elements
_QuickActionCard  // Dashboard action button
_InfoTile         // Label-value row
_MenuTile         // Settings menu item

// Feedback
_EmptyState       // Empty list placeholder
_StatusBadge      // Order status indicator
```

---

## 🔌 State Management

### Provider Pattern

```dart
// Global Providers (in main.dart)
- AuthProvider      // Current user, role
- OrdersProvider    // All orders, CRUD operations
- TankProvider      // Tank levels, consumption
- DriverProvider    // Driver status, assignments

// Local State (StatefulWidget)
- Form inputs
- UI animations
- Temporary selections
```

---

## 📱 Responsive Design

### Breakpoints
- **Mobile:** < 600px (primary target)
- **Tablet:** 600-900px (adapted layouts)

### Layout Principles
- Full-width cards on mobile
- 16px screen padding
- 12px internal card padding
- Touch targets minimum 48px

---

## 🧪 Mock Data

### Sample Users
| Role | Name | ID |
|------|------|-----|
| Retailer | Amit Sharma (City Pump) | RET001 |
| Jobber | Rajesh Patel | JOB001 |
| Driver | Suresh Kumar | DRV001 |

### Sample Orders
| Order ID | Status | Fuel | Qty | Customer |
|----------|--------|------|-----|----------|
| ORD-7829 | In Transit | Diesel | 5000L | City Pump |
| ORD-7830 | Pending | Petrol | 8000L | Highway Stop |
| ORD-7831 | Pending | Diesel | 3000L | Metro Fuel |
| ORD-7832 | Assigned | Petrol | 6000L | Speed Petrol |

---

## 🚀 Performance Considerations

1. **List Optimization**
   - Use `ListView.builder` for long lists
   - Implement pagination for large datasets

2. **Image Optimization**
   - Use cached network images
   - Implement placeholder/fade-in

3. **State Updates**
   - Minimize rebuilds with `const` widgets
   - Use `select` for specific state slices

4. **Animations**
   - Use `AnimatedBuilder` for complex animations
   - Prefer implicit animations where possible

---

## 🔐 Security Notes (Production)

1. **Authentication**
   - Implement JWT token refresh
   - Store tokens securely (flutter_secure_storage)

2. **API Calls**
   - Use HTTPS only
   - Implement request signing

3. **Data Validation**
   - Server-side validation required
   - Sanitize all user inputs

4. **Privacy**
   - Location permissions handling
   - Data encryption at rest

---

## 📈 Analytics Events (Future)

```dart
// Order Flow
- order_placed
- order_approved
- order_assigned
- delivery_started
- delivery_completed
- delivery_failed

// User Actions
- tank_level_checked
- alert_dismissed
- profile_updated
```

---

**Total Screens: 20**
**Total Files: 25+**
**Lines of Code: ~5000+**
