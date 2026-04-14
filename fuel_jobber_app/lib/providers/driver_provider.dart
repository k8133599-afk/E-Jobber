import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';

class DriverProvider extends ChangeNotifier {
  List<Driver> _drivers = [];

  DriverProvider() {
    _drivers = MockData.getMockDrivers();
  }

  List<Driver> get drivers => List.unmodifiable(_drivers);

  // Get available drivers
  List<Driver> get availableDrivers =>
      _drivers.where((d) => d.status == DriverStatus.available).toList();

  // Get busy drivers
  List<Driver> get busyDrivers =>
      _drivers.where((d) => d.status == DriverStatus.busy).toList();

  // Get driver by ID
  Driver? getDriverById(String driverId) {
    try {
      return _drivers.firstWhere((d) => d.id == driverId);
    } catch (e) {
      return null;
    }
  }

  // Update driver status
  Future<void> updateDriverStatus(String driverId, DriverStatus newStatus,
      {String? currentOrderId}) async {
    final index = _drivers.indexWhere((d) => d.id == driverId);
    if (index != -1) {
      final oldDriver = _drivers[index];
      _drivers[index] = Driver(
        id: oldDriver.id,
        name: oldDriver.name,
        phone: oldDriver.phone,
        vehicleNumber: oldDriver.vehicleNumber,
        tankerCapacity: oldDriver.tankerCapacity,
        status: newStatus,
        currentLat: oldDriver.currentLat,
        currentLng: oldDriver.currentLng,
        currentOrderId: currentOrderId ?? oldDriver.currentOrderId,
        rating: oldDriver.rating,
        totalDeliveries: oldDriver.totalDeliveries,
      );
      notifyListeners();
    }
  }

  // Update driver location (for live tracking)
  Future<void> updateDriverLocation(
    String driverId,
    double lat,
    double lng,
  ) async {
    final index = _drivers.indexWhere((d) => d.id == driverId);
    if (index != -1) {
      final oldDriver = _drivers[index];
      _drivers[index] = Driver(
        id: oldDriver.id,
        name: oldDriver.name,
        phone: oldDriver.phone,
        vehicleNumber: oldDriver.vehicleNumber,
        tankerCapacity: oldDriver.tankerCapacity,
        status: oldDriver.status,
        currentLat: lat,
        currentLng: lng,
        currentOrderId: oldDriver.currentOrderId,
        rating: oldDriver.rating,
        totalDeliveries: oldDriver.totalDeliveries,
      );
      notifyListeners();
    }
  }

  // Assign order to driver
  Future<void> assignOrder(String driverId, String orderId) async {
    await updateDriverStatus(driverId, DriverStatus.busy, currentOrderId: orderId);
  }

  // Complete delivery for driver
  Future<void> completeDelivery(String driverId) async {
    final index = _drivers.indexWhere((d) => d.id == driverId);
    if (index != -1) {
      final oldDriver = _drivers[index];
      _drivers[index] = Driver(
        id: oldDriver.id,
        name: oldDriver.name,
        phone: oldDriver.phone,
        vehicleNumber: oldDriver.vehicleNumber,
        tankerCapacity: oldDriver.tankerCapacity,
        status: DriverStatus.available,
        currentLat: oldDriver.currentLat,
        currentLng: oldDriver.currentLng,
        currentOrderId: null,
        rating: oldDriver.rating,
        totalDeliveries: oldDriver.totalDeliveries + 1,
      );
      notifyListeners();
    }
  }

  // Calculate distance from driver to location (mock)
  double getDistanceToLocation(String driverId, double targetLat, double targetLng) {
    final driver = getDriverById(driverId);
    if (driver == null || driver.currentLat == null || driver.currentLng == null) {
      return 999.0; // Unknown distance
    }

    // Mock distance calculation - in real app use Haversine formula
    // Returning random distance between 1-10 km for demo
    return 2.5 + (driverId.hashCode % 75) / 10;
  }

  // Get nearest available drivers sorted by distance
  List<Driver> getNearestAvailableDrivers(double lat, double lng) {
    final available = availableDrivers;
    // In real app, sort by actual distance
    // For demo, return available drivers shuffled
    return available..shuffle();
  }
}
