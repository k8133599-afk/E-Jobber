import 'package:flutter/material.dart';
import '../models/models.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;

  User? get currentUser => _currentUser;

  // Mock login for different roles
  void loginAsRetailer() {
    _currentUser = User(
      id: 'RET001',
      name: 'Amit Sharma',
      email: 'amit@citypump.com',
      phone: '98765 43210',
      role: UserRole.retailer,
      businessName: 'City Pump Station',
      address: 'Andheri East, Mumbai, Maharashtra',
    );
    notifyListeners();
  }

  void loginAsJobber() {
    _currentUser = User(
      id: 'JOB001',
      name: 'Rajesh Patel',
      email: 'rajesh@fueldist.com',
      phone: '98765 12345',
      role: UserRole.jobber,
      businessName: 'Mumbai Fuel Distributors',
      address: 'Bhiwandi, Maharashtra',
    );
    notifyListeners();
  }

  void loginAsDriver() {
    _currentUser = User(
      id: 'DRV001',
      name: 'Suresh Kumar',
      email: 'suresh@driver.com',
      phone: '98765 67890',
      role: UserRole.driver,
    );
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
