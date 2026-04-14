import 'package:flutter/material.dart';

// ==================== ENUMS ====================

enum UserRole { retailer, jobber, driver }

enum OrderStatus {
  pending,
  approved,
  assigned,
  inTransit,
  arrived,
  delivered,
  cancelled,
  failed
}

enum FuelType { diesel, petrol, cng }

enum DeliveryType { standard, express, scheduled }

enum DriverStatus { offline, available, busy, onBreak }

enum NotificationType { lowFuel, orderUpdate, deliveryAlert, system }

// ==================== USER MODEL ====================

class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final String? businessName;
  final String? address;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.businessName,
    this.address,
  });

  String get displayName => businessName ?? name;
}

// ==================== ORDER MODEL ====================

class Order {
  final String id;
  final String retailerId;
  final String retailerName;
  final String retailerAddress;
  final FuelType fuelType;
  final double quantityLitres;
  final double pricePerLitre;
  final double totalAmount;
  final OrderStatus status;
  final DeliveryType deliveryType;
  final String? driverId;
  final String? driverName;
  final String? driverVehicle;
  final DateTime createdAt;
  final DateTime? approvedAt;
  final DateTime? assignedAt;
  final DateTime? inTransitAt;
  final DateTime? deliveredAt;
  final String? failureReason;
  final double? actualDeliveredLitres;
  final String? deliveryNotes;

  Order({
    required this.id,
    required this.retailerId,
    required this.retailerName,
    required this.retailerAddress,
    required this.fuelType,
    required this.quantityLitres,
    required this.pricePerLitre,
    required this.totalAmount,
    this.status = OrderStatus.pending,
    this.deliveryType = DeliveryType.standard,
    this.driverId,
    this.driverName,
    this.driverVehicle,
    required this.createdAt,
    this.approvedAt,
    this.assignedAt,
    this.inTransitAt,
    this.deliveredAt,
    this.failureReason,
    this.actualDeliveredLitres,
    this.deliveryNotes,
  });

  Order copyWith({
    OrderStatus? status,
    String? driverId,
    String? driverName,
    String? driverVehicle,
    DateTime? approvedAt,
    DateTime? assignedAt,
    DateTime? inTransitAt,
    DateTime? deliveredAt,
    String? failureReason,
    double? actualDeliveredLitres,
    String? deliveryNotes,
  }) {
    return Order(
      id: id,
      retailerId: retailerId,
      retailerName: retailerName,
      retailerAddress: retailerAddress,
      fuelType: fuelType,
      quantityLitres: quantityLitres,
      pricePerLitre: pricePerLitre,
      totalAmount: totalAmount,
      status: status ?? this.status,
      deliveryType: deliveryType,
      driverId: driverId ?? this.driverId,
      driverName: driverName ?? this.driverName,
      driverVehicle: driverVehicle ?? this.driverVehicle,
      createdAt: createdAt,
      approvedAt: approvedAt ?? this.approvedAt,
      assignedAt: assignedAt ?? this.assignedAt,
      inTransitAt: inTransitAt ?? this.inTransitAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      failureReason: failureReason ?? this.failureReason,
      actualDeliveredLitres: actualDeliveredLitres ?? this.actualDeliveredLitres,
      deliveryNotes: deliveryNotes ?? this.deliveryNotes,
    );
  }

  String get statusDisplay {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending Approval';
      case OrderStatus.approved:
        return 'Approved';
      case OrderStatus.assigned:
        return 'Driver Assigned';
      case OrderStatus.inTransit:
        return 'In Transit';
      case OrderStatus.arrived:
        return 'Arrived';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.failed:
        return 'Delivery Failed';
    }
  }

  Color get statusColor {
    switch (status) {
      case OrderStatus.pending:
        return const Color(0xFFFFA726);
      case OrderStatus.approved:
      case OrderStatus.assigned:
        return const Color(0xFF42A5F5);
      case OrderStatus.inTransit:
        return const Color(0xFF1E88E5);
      case OrderStatus.arrived:
        return const Color(0xFFAB47BC);
      case OrderStatus.delivered:
        return const Color(0xFF43A047);
      case OrderStatus.cancelled:
      case OrderStatus.failed:
        return const Color(0xFFE53935);
    }
  }

  bool get isActive =>
      status == OrderStatus.pending ||
      status == OrderStatus.approved ||
      status == OrderStatus.assigned ||
      status == OrderStatus.inTransit ||
      status == OrderStatus.arrived;

  bool get isCompleted => status == OrderStatus.delivered;
}

// ==================== TANK MODEL ====================

class Tank {
  final String id;
  final String retailerId;
  final String name;
  final FuelType fuelType;
  final double capacityLitres;
  final double currentLevelLitres;
  final double lowThresholdPercent;
  final DateTime lastUpdated;
  final List<double> weeklyConsumption;

  Tank({
    required this.id,
    required this.retailerId,
    required this.name,
    required this.fuelType,
    required this.capacityLitres,
    required this.currentLevelLitres,
    this.lowThresholdPercent = 20.0,
    required this.lastUpdated,
    this.weeklyConsumption = const [],
  });

  double get fillPercentage => (currentLevelLitres / capacityLitres) * 100;

  bool get isLow => fillPercentage <= lowThresholdPercent;

  bool get isCritical => fillPercentage <= 10;

  double get suggestedOrderQuantity {
    final suggested = capacityLitres - currentLevelLitres;
    return suggested > 0 ? suggested : 0;
  }

  String get fuelTypeDisplay {
    switch (fuelType) {
      case FuelType.diesel:
        return 'Diesel';
      case FuelType.petrol:
        return 'Petrol';
      case FuelType.cng:
        return 'CNG';
    }
  }

  Color get statusColor {
    if (isCritical) return const Color(0xFFE53935);
    if (isLow) return const Color(0xFFFFA726);
    return const Color(0xFF43A047);
  }
}

// ==================== DRIVER MODEL ====================

class Driver {
  final String id;
  final String name;
  final String phone;
  final String vehicleNumber;
  final double tankerCapacity;
  final DriverStatus status;
  final double? currentLat;
  final double? currentLng;
  final String? currentOrderId;
  final double rating;
  final int totalDeliveries;

  Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.vehicleNumber,
    required this.tankerCapacity,
    this.status = DriverStatus.offline,
    this.currentLat,
    this.currentLng,
    this.currentOrderId,
    this.rating = 4.5,
    this.totalDeliveries = 0,
  });

  bool get isAvailable => status == DriverStatus.available;

  String get statusDisplay {
    switch (status) {
      case DriverStatus.offline:
        return 'Offline';
      case DriverStatus.available:
        return 'Available';
      case DriverStatus.busy:
        return 'On Delivery';
      case DriverStatus.onBreak:
        return 'On Break';
    }
  }
}

// ==================== NOTIFICATION MODEL ====================

class AppNotification {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime timestamp;
  final bool isRead;
  final String? actionRoute;
  final String? actionData;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    this.isRead = false,
    this.actionRoute,
    this.actionData,
  });

  Color get typeColor {
    switch (type) {
      case NotificationType.lowFuel:
        return const Color(0xFFE53935);
      case NotificationType.orderUpdate:
        return const Color(0xFF1E88E5);
      case NotificationType.deliveryAlert:
        return const Color(0xFFFFA726);
      case NotificationType.system:
        return const Color(0xFF757575);
    }
  }

  IconData get typeIcon {
    switch (type) {
      case NotificationType.lowFuel:
        return Icons.local_gas_station;
      case NotificationType.orderUpdate:
        return Icons.shopping_bag;
      case NotificationType.deliveryAlert:
        return Icons.local_shipping;
      case NotificationType.system:
        return Icons.info;
    }
  }
}

// ==================== KPI MODEL (Jobber) ====================

class DashboardKPIs {
  final int totalOrdersToday;
  final int pendingOrders;
  final int activeDeliveries;
  final double todayRevenue;
  final double fuelSoldLitres;
  final int completedDeliveries;
  final double avgDeliveryTime;
  final List<Order> recentOrders;

  DashboardKPIs({
    required this.totalOrdersToday,
    required this.pendingOrders,
    required this.activeDeliveries,
    required this.todayRevenue,
    required this.fuelSoldLitres,
    required this.completedDeliveries,
    required this.avgDeliveryTime,
    required this.recentOrders,
  });
}
