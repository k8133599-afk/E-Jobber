import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/driver_provider.dart';
import '../../models/models.dart';

class JobberDriversScreen extends StatelessWidget {
  const JobberDriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final drivers = context.watch<DriverProvider>().drivers;
    final availableDrivers = drivers.where((d) => d.isAvailable).toList();
    final busyDrivers = drivers.where((d) => d.status == DriverStatus.busy).toList();
    final offlineDrivers = drivers.where((d) =>
        d.status == DriverStatus.offline || d.status == DriverStatus.onBreak).toList();

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text('Drivers'),
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF212121),
          elevation: 0,
          bottom: const TabBar(
            labelColor: Color(0xFF1E88E5),
            unselectedLabelColor: Color(0xFF757575),
            indicatorColor: Color(0xFF1E88E5),
            isScrollable: true,
            tabs: [
              Tab(text: 'Available'),
              Tab(text: 'On Delivery'),
              Tab(text: 'Offline'),
              Tab(text: 'All'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _DriversList(drivers: availableDrivers, emptyMessage: 'No available drivers'),
            _DriversList(drivers: busyDrivers, emptyMessage: 'No drivers on delivery'),
            _DriversList(drivers: offlineDrivers, emptyMessage: 'No offline drivers'),
            _DriversList(drivers: drivers, emptyMessage: 'No drivers'),
          ],
        ),
      ),
    );
  }
}

class _DriversList extends StatelessWidget {
  final List<Driver> drivers;
  final String emptyMessage;

  const _DriversList({
    required this.drivers,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (drivers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_shipping_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              emptyMessage,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: drivers.length,
      itemBuilder: (context, index) {
        final driver = drivers[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _getStatusColor(driver.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Icon(
                  Icons.person,
                  color: _getStatusColor(driver.status),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          driver.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _getStatusColor(driver.status),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      driver.vehicleNumber,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star, size: 14, color: Colors.amber[600]),
                        const SizedBox(width: 4),
                        Text(
                          '${driver.rating}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${driver.totalDeliveries} deliveries',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(driver.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      driver.statusDisplay,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _getStatusColor(driver.status),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${driver.tankerCapacity.toInt()}L',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getStatusColor(DriverStatus status) {
    switch (status) {
      case DriverStatus.offline:
        return const Color(0xFF9E9E9E);
      case DriverStatus.available:
        return const Color(0xFF43A047);
      case DriverStatus.busy:
        return const Color(0xFF1E88E5);
      case DriverStatus.onBreak:
        return const Color(0xFFFFA726);
    }
  }
}
