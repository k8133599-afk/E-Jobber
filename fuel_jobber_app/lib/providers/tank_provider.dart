import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';

class TankProvider extends ChangeNotifier {
  List<Tank> _tanks = [];

  TankProvider() {
    _tanks = MockData.getMockTanks();
  }

  List<Tank> get tanks => List.unmodifiable(_tanks);

  // Get tanks for retailer
  List<Tank> getTanksForRetailer(String retailerId) {
    return _tanks.where((t) => t.retailerId == retailerId).toList();
  }

  // Get primary tank (first one)
  Tank? getPrimaryTank(String retailerId) {
    final retailerTanks = getTanksForRetailer(retailerId);
    return retailerTanks.isNotEmpty ? retailerTanks.first : null;
  }

  // Check if any tank is low
  bool hasLowTank(String retailerId) {
    return getTanksForRetailer(retailerId).any((t) => t.isLow);
  }

  // Check if any tank is critical
  bool hasCriticalTank(String retailerId) {
    return getTanksForRetailer(retailerId).any((t) => t.isCritical);
  }

  // Update tank level (simulating sensor data)
  Future<void> updateTankLevel(String tankId, double newLevel) async {
    final index = _tanks.indexWhere((t) => t.id == tankId);
    if (index != -1) {
      final oldTank = _tanks[index];
      _tanks[index] = Tank(
        id: oldTank.id,
        retailerId: oldTank.retailerId,
        name: oldTank.name,
        fuelType: oldTank.fuelType,
        capacityLitres: oldTank.capacityLitres,
        currentLevelLitres: newLevel,
        lowThresholdPercent: oldTank.lowThresholdPercent,
        lastUpdated: DateTime.now(),
        weeklyConsumption: oldTank.weeklyConsumption,
      );
      notifyListeners();
    }
  }

  // Simulate fuel consumption (reduce tank level)
  Future<void> simulateConsumption(String tankId, double amount) async {
    final index = _tanks.indexWhere((t) => t.id == tankId);
    if (index != -1) {
      final oldTank = _tanks[index];
      final newLevel = (oldTank.currentLevelLitres - amount)
          .clamp(0.0, oldTank.capacityLitres);

      _tanks[index] = Tank(
        id: oldTank.id,
        retailerId: oldTank.retailerId,
        name: oldTank.name,
        fuelType: oldTank.fuelType,
        capacityLitres: oldTank.capacityLitres,
        currentLevelLitres: newLevel,
        lowThresholdPercent: oldTank.lowThresholdPercent,
        lastUpdated: DateTime.now(),
        weeklyConsumption: oldTank.weeklyConsumption,
      );
      notifyListeners();
    }
  }

  // Refill tank (after delivery)
  Future<void> refillTank(String tankId, double amount) async {
    final index = _tanks.indexWhere((t) => t.id == tankId);
    if (index != -1) {
      final oldTank = _tanks[index];
      final newLevel = (oldTank.currentLevelLitres + amount)
          .clamp(0.0, oldTank.capacityLitres);

      _tanks[index] = Tank(
        id: oldTank.id,
        retailerId: oldTank.retailerId,
        name: oldTank.name,
        fuelType: oldTank.fuelType,
        capacityLitres: oldTank.capacityLitres,
        currentLevelLitres: newLevel,
        lowThresholdPercent: oldTank.lowThresholdPercent,
        lastUpdated: DateTime.now(),
        weeklyConsumption: oldTank.weeklyConsumption,
      );
      notifyListeners();
    }
  }

  // Get consumption trend data for chart
  List<Map<String, dynamic>> getConsumptionTrend(String tankId) {
    final tank = _tanks.firstWhere((t) => t.id == tankId);
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return List.generate(
      7,
      (index) => {
        'day': days[index],
        'level': tank.weeklyConsumption.isNotEmpty &&
                index < tank.weeklyConsumption.length
            ? tank.weeklyConsumption[index]
            : tank.capacityLitres * (0.6 + (index * 0.05)),
      },
    );
  }
}
