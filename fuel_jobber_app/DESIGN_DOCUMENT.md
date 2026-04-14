# Fuel Jobber - Smart Fuel Supply System
## Complete UX Architecture & Product Design Document

---

## 1. App Overview

**Product Name:** FuelJobber  
**Tagline:** "Fuel delivered. Smarter."  
**Platform:** Flutter (iOS & Android)  
**Target Users:** Fuel distributors (Jobbers), Retailers (Petrol pumps), Delivery Drivers

### Core Value Proposition
FuelJobber connects fuel distributors with retailers through an intelligent, real-time platform that automates ordering, optimizes deliveries, and prevents stockouts through predictive tank monitoring.

### Key Differentiators
- **Predictive Ordering:** AI-powered recommendations based on consumption patterns
- **One-Tap Ordering:** < 5 seconds to place an order
- **Real-time Visibility:** Live tank levels + delivery tracking
- **Smart Dispatching:** Automatic driver assignment based on proximity & capacity

---

## 2. User Roles Breakdown

### Role 1: Retailer (Customer)
**Profile:** Petrol pump owner, industrial facility manager, fleet operator  
**Primary Goals:**
- Never run out of fuel
- Order quickly without phone calls
- Track deliveries in real-time
- Maintain operational continuity

**Pain Points Solved:**
- Manual ordering via phone/whatsapp
- Unclear delivery ETAs
- Unexpected stockouts
- No visibility into consumption patterns

**Tech Comfort:** Medium (smartphone native, business-focused)

---

### Role 2: Jobber (Admin/Dispatcher)
**Profile:** Fuel distribution company owner/operations manager  
**Primary Goals:**
- Manage all orders efficiently
- Optimize delivery routes
- Monitor business KPIs
- Ensure customer satisfaction

**Pain Points Solved:**
- Disconnected order management
- Manual driver assignment
- No visibility into delivery status
- Reactive vs proactive operations

**Tech Comfort:** High (uses multiple business apps)

---

### Role 3: Driver
**Profile:** Fuel truck driver, delivery personnel  
**Primary Goals:**
- Clear delivery instructions
- Efficient navigation
- Quick status updates
- Proof of delivery capture

**Pain Points Solved:**
- Unclear delivery locations
- Manual paperwork
- No digital proof capture
- Communication gaps

**Tech Comfort:** Low-Medium (needs simple, large-touch UI)

---

## 3. Navigation Architecture

### 3.1 Retailer Navigation (Bottom Nav - 4 items)

```
┌─────────────────────────────────────────┐
│  [Home]  [Orders]  [Alerts]  [Profile]  │
│    🏠       📋        🔔        👤      │
└─────────────────────────────────────────┘
```

| Tab | Purpose | Primary Actions |
|-----|---------|-----------------|
| Home | Tank status + Quick order | View tank, One-tap order, Recent activity |
| Orders | Order history + Tracking | View all orders, Track active, Reorder |
| Alerts | Notifications + Warnings | Low fuel alerts, Delivery updates, System messages |
| Profile | Account + Settings | Business details, Tank config, Support |

---

### 3.2 Jobber Navigation (Bottom Nav + Dashboard Tabs)

```
┌─────────────────────────────────────────┐
│  [Dashboard]  [Orders]  [Drivers]  [More] │
│      📊         📋        🚛       ⚙️    │
└─────────────────────────────────────────┘
```

**Dashboard Sub-Tabs:**
- Overview (KPIs + Quick stats)
- Live Map (All active deliveries)
- Analytics (Charts + Trends)

---

### 3.3 Driver Navigation (Bottom Nav - 3 items)

```
┌─────────────────────────────────────┐
│  [Deliveries]  [Map]  [Profile]     │
│      📦          🗺️       👤        │
└─────────────────────────────────────┘
```

| Tab | Purpose | Primary Actions |
|-----|---------|-----------------|
| Deliveries | Assigned deliveries list | View route, Update status, Complete delivery |
| Map | Navigation view | GPS directions, Delivery locations, Traffic-aware routing |
| Profile | Driver info + Settings | Vehicle details, Shift status, Earnings |

---

## 4. Screen-by-Screen UX (Detailed)

### 4.1 RETAILER SCREENS

#### Screen: Retailer Dashboard (Home)
**Purpose:** Central command center - tank status + quick actions

**Layout:**
```
┌─────────────────────────────────────┐
│  Good morning, [Business Name] 👋   │
├─────────────────────────────────────┤
│  ⚡ QUICK ACTIONS                   │
│  ┌──────────┐  ┌──────────┐        │
│  │  Order   │  │  Track   │        │
│  │  Fuel    │  │ Delivery │        │
│  └──────────┘  └──────────┘        │
├─────────────────────────────────────┤
│  📊 TANK STATUS                     │
│  ┌─────────────────────────────┐   │
│  │  [TANK VISUAL - 65%]        │   │
│  │  Diesel • 6,500L / 10,000L  │   │
│  │  🔴 LOW - Order recommended │   │
│  │  [Order Now]                │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  📦 ACTIVE ORDER                    │
│  ┌─────────────────────────────┐   │
│  │  #ORD-7829 • In Transit     │   │
│  │  ETA: 24 mins • Track →     │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  📈 CONSUMPTION TREND               │
│  [Mini chart - last 7 days]         │
└─────────────────────────────────────┘
```

**Key Interactions:**
- Tap tank card → Detailed tank view
- Swipe tank card → Switch between multiple tanks
- Tap "Order Now" → Direct to order screen (pre-filled)
- Pull down → Refresh tank data

---

#### Screen: Place Order
**Purpose:** Fast, intuitive ordering flow

**UX Optimization: 3-Tap Ordering**
```
┌─────────────────────────────────────┐
│  ← New Order                        │
├─────────────────────────────────────┤
│  Select Fuel Type                   │
│  ┌────────┐ ┌────────┐ ┌────────┐  │
│  │ Diesel │ │ Petrol │ │  CNG   │  │
│  │  ⛽   │ │  ⛽   │ │  🔥   │  │
│  │ ₹89/L │ │ ₹102/L│ │ ₹75/kg│  │
│  └────────┘ └────────┘ └────────┘  │
├─────────────────────────────────────┤
│  Quantity                           │
│  ┌─────────────────────────────┐   │
│  │  ◀  [ 5,000 ] L  ▶         │   │
│  │  Quick: 3K | 5K | 8K | 10K  │   │
│  └─────────────────────────────┘   │
│  Estimated: ₹4,45,000               │
├─────────────────────────────────────┤
│  Delivery Preference                │
│  ○ Standard (24h)                   │
│  ○ Express (6h) +₹5/L               │
│  ○ Scheduled                        │
├─────────────────────────────────────┤
│  [         PLACE ORDER          ]   │
│        💳 Pay on Delivery           │
└─────────────────────────────────────┘
```

**Smart Defaults:**
- Pre-selects last ordered fuel type
- Suggests quantity based on tank capacity - current level
- Remembers last delivery preference

---

#### Screen: Order Tracking
**Purpose:** Real-time delivery visibility

```
┌─────────────────────────────────────┐
│  ← Order #ORD-7829                  │
├─────────────────────────────────────┤
│  ┌─────────────────────────────┐   │
│  │      [LIVE MAP VIEW]        │   │
│  │    📍 Truck moving...       │   │
│  │    ETA: 18 minutes          │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  📍 DELIVERY TIMELINE               │
│                                     │
│  ✅ Order Placed    9:00 AM         │
│  ✅ Approved        9:15 AM         │
│  ✅ Driver Assigned 9:20 AM         │
│  🚚 In Transit      10:30 AM        │
│  ⏳ Delivered       --:--           │
│                                     │
│  ─────────────────────────────      │
│  🚛 Driver: Rajesh K.               │
│  📞 [Call]  💬 [Message]            │
└─────────────────────────────────────┘
```

---

#### Screen: Alerts
**Purpose:** Critical notifications + actionable warnings

```
┌─────────────────────────────────────┐
│  Notifications                      │
├─────────────────────────────────────┤
│  🔴 CRITICAL                        │
│  ┌─────────────────────────────┐   │
│  │ Tank at 15% - Order now!    │   │
│  │ [Order Fuel] [Dismiss]      │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  📦 ORDERS                          │
│  ┌─────────────────────────────┐   │
│  │ Order #ORD-7829 delivered   │
│  │ 2 mins ago • View Receipt → │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  📊 SYSTEM                          │
│  ┌─────────────────────────────┐   │
│  │ Weekly report available     │
│  │ Tap to view consumption →   │   │
│  └─────────────────────────────┘   │
└─────────────────────────────────────┘
```

---

### 4.2 JOBBER SCREENS

#### Screen: Jobber Dashboard
**Purpose:** Business overview + operational control

```
┌─────────────────────────────────────┐
│  FuelJobber Operations    [👤]      │
├─────────────────────────────────────┤
│  📊 TODAY'S OVERVIEW                │
│  ┌────────┐┌────────┐┌────────┐    │
│  │  12    ││   8    ││  ₹12L  │    │
│  │ Orders ││Active  ││Revenue │    │
│  └────────┘└────────┘└────────┘    │
├─────────────────────────────────────┤
│  ⚡ QUICK ACTIONS                   │
│  [View Orders] [Assign Drivers]     │
├─────────────────────────────────────┤
│  📋 PENDING ORDERS (4)              │
│  ┌─────────────────────────────┐   │
│  │ #ORD-7830 • City Pump       │   │
│  │ 5,000L Diesel • ₹4.5L       │   │
│  │ [Approve] [Reject] [Details]│   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ #ORD-7831 • Highway Stop    │   │
│  │ 8,000L Petrol • ₹8.2L       │   │
│  │ [Approve] [Reject] [Details]│   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  🚛 ACTIVE DELIVERIES               │
│  [Map view with 8 trucks]           │
└─────────────────────────────────────┘
```

---

#### Screen: Order Detail (Jobber)
**Purpose:** Full order management + driver assignment

```
┌─────────────────────────────────────┐
│  ← Order #ORD-7830                  │
├─────────────────────────────────────┤
│  ┌─────────────────────────────┐   │
│  │ City Pump Station           │   │
│  │ 📍 Andheri East, Mumbai     │   │
│  │ 📞 98765 43210                │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  ORDER DETAILS                      │
│  Fuel: Diesel                       │
│  Quantity: 5,000 Litres             │
│  Total: ₹4,45,000                   │
│  Requested: Express (6h)            │
│                                     │
│  Status: ⏳ Pending Approval         │
├─────────────────────────────────────┤
│  ASSIGN DRIVER                      │
│  ┌─────────────────────────────┐   │
│  │ 🚛 Rajesh K. • Truck MH-12  │   │
│  │    2.5km away • Available   │   │
│  │    [Assign]                 │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ 🚛 Suresh P. • Truck MH-14  │   │
│  │    5.1km away • Available   │   │
│  │    [Assign]                 │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  [     APPROVE & ASSIGN DRIVER    ] │
│  [         REJECT ORDER           ] │
└─────────────────────────────────────┘
```

---

### 4.3 DRIVER SCREENS

#### Screen: Driver Deliveries
**Purpose:** Simple, glanceable delivery list

```
┌─────────────────────────────────────┐
│  My Deliveries          [🟢 Online] │
├─────────────────────────────────────┤
│  🔄 ACTIVE (1)                      │
│  ┌─────────────────────────────┐   │
│  │ #ORD-7829                   │   │
│  │ City Pump Station           │   │
│  │ 📍 Andheri East • 2.3km     │   │
│  │ 5,000L Diesel               │   │
│  │ ─────────────────────────   │   │
│  │ [Navigate] [Update Status]  │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  ⏳ UPCOMING (2)                    │
│  ┌─────────────────────────────┐   │
│  │ #ORD-7832 • Highway Stop    │   │
│  │ 8,000L Petrol • 12:30 PM    │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ #ORD-7833 • Metro Fuel      │   │
│  │ 3,000L Diesel • 2:00 PM     │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  ✅ COMPLETED TODAY (5)             │
└─────────────────────────────────────┘
```

---

#### Screen: Update Status
**Purpose:** Quick status capture with proof

```
┌─────────────────────────────────────┐
│  ← Update Status                    │
├─────────────────────────────────────┤
│  Order #ORD-7829                    │
│  City Pump Station                  │
├─────────────────────────────────────┤
│  SELECT STATUS                      │
│                                     │
│  ┌─────────────────────────────┐   │
│  │  🚚  In Transit to Location │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │  ⛽  Arrived at Destination │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │  ✅  Delivery Complete      │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │  ⚠️  Issue / Failed         │   │
│  └─────────────────────────────┘   │
├─────────────────────────────────────┤
│  IF COMPLETE:                       │
│  [📷 Take Photo of Receipt]         │
│  [📷 Take Photo of Tank Gauge]      │
│                                     │
│  Actual delivered: [5,000] L        │
│                                     │
│  Customer signature: [______]       │
├─────────────────────────────────────┤
│  [      CONFIRM STATUS UPDATE     ] │
└─────────────────────────────────────┘
```

---

## 5. Key User Flows

### Flow 1: Retailer Places Order (Happy Path)
```
Dashboard → Tap "Order Fuel" → Confirm Quantity → Tap "Place Order" → Success
     ↑                                                    ↓
     └────────────── Track Order ←────────────────────────┘

Time Target: < 10 seconds for repeat customers
```

**Steps:**
1. Retailer opens app → Sees tank at 25% (LOW alert)
2. Taps "Order Now" button on tank card
3. Screen opens with pre-filled:
   - Fuel type: Diesel (last ordered)
   - Quantity: 7,500L (suggested: full tank - current)
   - Delivery: Standard
4. Reviews → Taps "Place Order"
5. Sees success + order number
6. Auto-redirects to tracking screen

---

### Flow 2: Jobber Approves & Assigns
```
Dashboard → Tap Order → Review → Select Driver → Approve → Assigned
```

**Steps:**
1. Jobber sees pending order notification
2. Taps order card → Full details
3. Reviews quantity, location, customer history
4. Selects driver from available list
5. Taps "Approve & Assign"
6. Driver receives push notification
7. Order moves to "In Transit"

---

### Flow 3: Driver Completes Delivery
```
Delivery List → Tap Order → Navigate → Arrived → Fill Quantity → Photo → Complete
```

**Steps:**
1. Driver sees assigned delivery
2. Taps "Navigate" → Opens Google Maps
3. Arrives → Taps "Update Status" → "Arrived"
4. Fills fuel → Notes actual quantity delivered
5. Takes photo of receipt + tank gauge
6. Gets customer signature
7. Taps "Complete Delivery"
8. Retailer receives notification

---

### Flow 4: Edge Case - Failed Delivery
```
Arrived → Issue Detected → Select Reason → Photo Evidence → Mark Failed → Alert Jobber
```

**Failure Reasons:**
- Customer unavailable
- Tank access blocked
- Payment dispute
- Vehicle breakdown
- Safety concern

**Auto-Actions:**
- Jobber gets instant alert
- Order returns to "Pending Reassignment"
- Customer gets SMS with reason
- Reschedule option offered

---

### Flow 5: Edge Case - Low Tank But No Order
```
System detects tank < 20% → Push Alert → Retailer taps → Pre-filled order → One tap confirm
```

**Smart Intervention:**
- Day 1: Tank at 20% → Warning notification
- Day 2: Tank at 15% → Critical alert + 10% discount offer
- Day 3: Tank at 10% → Auto-call from support + free express delivery

---

## 6. Wireframe Descriptions (Textual)

### Visual Design System

**Color Palette:**
```
Primary:    #1E88E5 (Blue - Trust, Reliability)
Secondary:  #FFA726 (Orange - Energy, Action)
Success:    #43A047 (Green - Complete, Safe)
Warning:    #FB8C00 (Amber - Caution, Low)
Danger:     #E53935 (Red - Critical, Failed)
Background: #F5F7FA (Light gray)
Surface:    #FFFFFF (White cards)
Text:       #212121 (Primary text)
TextMuted:  #757575 (Secondary text)
```

**Typography:**
- Headlines: 24-32px, SemiBold
- Section titles: 18px, Medium, ALL CAPS
- Body: 16px, Regular
- Captions: 14px, Regular, muted color

**Spacing:**
- Screen padding: 16px
- Card padding: 16px
- Card border-radius: 12px
- Section gap: 24px
- Element gap: 12px

**Components:**
- Cards: White, 12px radius, subtle shadow (0 2px 8px rgba(0,0,0,0.08))
- Buttons: 48px height, 8px radius, full-width on mobile
- Icons: 24px standard, 48px for actions
- Input fields: 56px height, outlined style

---

## 7. Data Models

### Order Model
```dart
class Order {
  final String id;
  final String retailerId;
  final String retailerName;
  final FuelType fuelType;
  final double quantityLitres;
  final double pricePerLitre;
  final double totalAmount;
  final OrderStatus status;
  final DeliveryType deliveryType;
  final String? driverId;
  final String? driverName;
  final DateTime createdAt;
  final DateTime? deliveredAt;
  final String deliveryAddress;
  final GeoPoint location;
}

enum OrderStatus { pending, approved, assigned, inTransit, delivered, cancelled, failed }
enum FuelType { diesel, petrol, cng }
enum DeliveryType { standard, express, scheduled }
```

### Tank Model
```dart
class Tank {
  final String id;
  final String retailerId;
  final String name;
  final FuelType fuelType;
  final double capacityLitres;
  final double currentLevelLitres;
  final double lowThresholdPercent;
  final DateTime lastUpdated;
  
  double get fillPercentage => (currentLevelLitres / capacityLitres) * 100;
  bool get isLow => fillPercentage <= lowThresholdPercent;
  double get suggestedOrderQuantity => capacityLitres - currentLevelLitres;
}
```

### Driver Model
```dart
class Driver {
  final String id;
  final String name;
  final String phone;
  final String vehicleNumber;
  final double tankerCapacity;
  final DriverStatus status;
  final GeoPoint currentLocation;
  final double? currentOrderId;
}

enum DriverStatus { offline, available, busy, onBreak }
```

---

## 8. State Management Strategy

Using **Provider** for simplicity:

```
lib/
├── providers/
│   ├── auth_provider.dart      # Current user role/session
│   ├── orders_provider.dart    # All orders + CRUD
│   ├── tank_provider.dart      # Tank monitoring
│   ├── driver_provider.dart    # Driver assignments
│   └── location_provider.dart  # GPS tracking
```

---

## 9. Edge Cases & Error Handling

| Scenario | Handling |
|----------|----------|
| No internet | Queue actions, sync when online, show offline banner |
| Tank sensor fail | Manual entry prompt, alert jobber |
| Driver rejects assignment | Auto-assign next available, notify jobber |
| Customer cancels mid-delivery | Stop driver, recall confirmation |
| GPS unavailable | Allow manual status updates, approximate location |
| Payment dispute | Hold status, escalate to jobber |
| Multiple tanks | Swipe/selector on dashboard, separate monitoring |
| Delivery quantity mismatch | Photo proof required, adjust invoice |

---

## 10. Success Metrics

| Metric | Target |
|--------|--------|
| Order placement time | < 10 seconds |
| Approval to assignment | < 5 minutes |
| Delivery completion rate | > 95% |
| Tank stockout prevention | > 98% |
| Driver app adoption | > 90% |
| Customer NPS | > 50 |

---

*Document Version: 1.0*  
*Created for FuelJobber MVP Flutter Implementation*
