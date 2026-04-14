import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';

class OrdersProvider extends ChangeNotifier {
  List<Order> _orders = [];

  OrdersProvider() {
    _orders = MockData.getMockOrders();
  }

  List<Order> get orders => List.unmodifiable(_orders);

  // Get orders by retailer
  List<Order> getOrdersByRetailer(String retailerId) {
    return _orders.where((o) => o.retailerId == retailerId).toList();
  }

  // Get active orders for retailer
  List<Order> getActiveOrdersForRetailer(String retailerId) {
    return _orders
        .where((o) => o.retailerId == retailerId && o.isActive)
        .toList();
  }

  // Get order history for retailer
  List<Order> getOrderHistoryForRetailer(String retailerId) {
    return _orders
        .where((o) => o.retailerId == retailerId && !o.isActive)
        .toList();
  }

  // Get pending orders (for jobber)
  List<Order> get pendingOrders =>
      _orders.where((o) => o.status == OrderStatus.pending).toList();

  // Get active deliveries (for jobber)
  List<Order> get activeDeliveries => _orders
      .where((o) =>
          o.status == OrderStatus.assigned ||
          o.status == OrderStatus.inTransit ||
          o.status == OrderStatus.arrived)
      .toList();

  // Get orders assigned to driver
  List<Order> getOrdersForDriver(String driverId) {
    return _orders
        .where((o) =>
            o.driverId == driverId &&
            (o.status == OrderStatus.assigned ||
                o.status == OrderStatus.inTransit ||
                o.status == OrderStatus.arrived))
        .toList();
  }

  // Get single order
  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Create new order
  Future<Order> createOrder({
    required String retailerId,
    required String retailerName,
    required String retailerAddress,
    required FuelType fuelType,
    required double quantityLitres,
    required double pricePerLitre,
    DeliveryType deliveryType = DeliveryType.standard,
  }) async {
    final newOrder = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}',
      retailerId: retailerId,
      retailerName: retailerName,
      retailerAddress: retailerAddress,
      fuelType: fuelType,
      quantityLitres: quantityLitres,
      pricePerLitre: pricePerLitre,
      totalAmount: quantityLitres * pricePerLitre,
      status: OrderStatus.pending,
      deliveryType: deliveryType,
      createdAt: DateTime.now(),
    );

    _orders.insert(0, newOrder);
    notifyListeners();
    return newOrder;
  }

  // Approve order
  Future<void> approveOrder(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(
        status: OrderStatus.approved,
        approvedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Assign driver
  Future<void> assignDriver(
    String orderId,
    String driverId,
    String driverName,
    String driverVehicle,
  ) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(
        status: OrderStatus.assigned,
        driverId: driverId,
        driverName: driverName,
        driverVehicle: driverVehicle,
        assignedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Approve and assign in one action
  Future<void> approveAndAssign(
    String orderId,
    String driverId,
    String driverName,
    String driverVehicle,
  ) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(
        status: OrderStatus.assigned,
        driverId: driverId,
        driverName: driverName,
        driverVehicle: driverVehicle,
        approvedAt: DateTime.now(),
        assignedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Reject order
  Future<void> rejectOrder(String orderId, {String? reason}) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(
        status: OrderStatus.cancelled,
        failureReason: reason,
      );
      notifyListeners();
    }
  }

  // Update order status (for driver)
  Future<void> updateOrderStatus(String orderId, OrderStatus newStatus,
      {double? actualDelivered, String? notes}) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      DateTime? inTransitAt;
      DateTime? deliveredAt;

      if (newStatus == OrderStatus.inTransit) {
        inTransitAt = DateTime.now();
      } else if (newStatus == OrderStatus.delivered) {
        deliveredAt = DateTime.now();
      }

      _orders[index] = _orders[index].copyWith(
        status: newStatus,
        inTransitAt: inTransitAt ?? _orders[index].inTransitAt,
        deliveredAt: deliveredAt ?? _orders[index].deliveredAt,
        actualDeliveredLitres: actualDelivered,
        deliveryNotes: notes,
      );
      notifyListeners();
    }
  }

  // Mark delivery as failed
  Future<void> markDeliveryFailed(String orderId, String reason) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(
        status: OrderStatus.failed,
        failureReason: reason,
      );
      notifyListeners();
    }
  }

  // Get today's KPIs for jobber
  DashboardKPIs getTodayKPIs() {
    final today = DateTime.now();
    final todayOrders = _orders.where((o) =>
        o.createdAt.year == today.year &&
        o.createdAt.month == today.month &&
        o.createdAt.day == today.day);

    final completed = todayOrders.where((o) => o.isCompleted).toList();
    final pending = todayOrders.where((o) => o.status == OrderStatus.pending);
    final active = todayOrders.where((o) =>
        o.status == OrderStatus.assigned ||
        o.status == OrderStatus.inTransit ||
        o.status == OrderStatus.arrived);

    final revenue = completed.fold<double>(
      0,
      (sum, o) => sum + o.totalAmount,
    );

    final fuelSold = completed.fold<double>(
      0,
      (sum, o) => sum + (o.actualDeliveredLitres ?? o.quantityLitres),
    );

    return DashboardKPIs(
      totalOrdersToday: todayOrders.length,
      pendingOrders: pending.length,
      activeDeliveries: active.length,
      todayRevenue: revenue,
      fuelSoldLitres: fuelSold,
      completedDeliveries: completed.length,
      avgDeliveryTime: 45.5, // Mock value in minutes
      recentOrders: _orders.take(5).toList(),
    );
  }
}
