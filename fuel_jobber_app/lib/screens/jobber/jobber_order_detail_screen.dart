import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../providers/orders_provider.dart';
import '../../providers/driver_provider.dart';
import '../../models/models.dart';

class JobberOrderDetailScreen extends StatelessWidget {
  final String orderId;

  const JobberOrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrdersProvider>().getOrderById(orderId);
    final availableDrivers = context.watch<DriverProvider>().availableDrivers;

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order Details')),
        body: const Center(child: Text('Order not found')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text('Order #${order.id}'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF212121),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: order.statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: order.statusColor.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Icon(
                    _getStatusIcon(order.status),
                    size: 48,
                    color: order.statusColor,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    order.statusDisplay,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: order.statusColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Updated ${_getTimeAgo(order)}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Customer Info
            _SectionCard(
              title: 'Customer Information',
              children: [
                _InfoRow(icon: Icons.store, label: 'Name', value: order.retailerName),
                _InfoRow(icon: Icons.location_on, label: 'Address', value: order.retailerAddress),
              ],
            ),

            const SizedBox(height: 16),

            // Order Details
            _SectionCard(
              title: 'Order Details',
              children: [
                _InfoRow(icon: Icons.local_gas_station, label: 'Fuel Type', value: order.fuelType.name.toUpperCase()),
                _InfoRow(icon: Icons.water_drop, label: 'Quantity', value: '${order.quantityLitres.toInt()} Litres'),
                _InfoRow(icon: Icons.currency_rupee, label: 'Price per Litre', value: '₹${order.pricePerLitre}'),
                _InfoRow(icon: Icons.calendar_today, label: 'Order Date', value: DateFormat('MMM d, yyyy').format(order.createdAt)),
                _InfoRow(icon: Icons.local_shipping, label: 'Delivery Type', value: order.deliveryType.name),
                const Divider(height: 24),
                _InfoRow(
                  icon: Icons.account_balance_wallet,
                  label: 'Total Amount',
                  value: '₹${NumberFormat('#,##,###').format(order.totalAmount.toInt())}',
                  isHighlight: true,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Driver Assignment (if assigned)
            if (order.driverName != null)
              _SectionCard(
                title: 'Driver Information',
                children: [
                  _InfoRow(icon: Icons.person, label: 'Name', value: order.driverName!),
                  if (order.driverVehicle != null)
                    _InfoRow(icon: Icons.directions_car, label: 'Vehicle', value: order.driverVehicle!),
                  if (order.assignedAt != null)
                    _InfoRow(icon: Icons.access_time, label: 'Assigned At', value: DateFormat('MMM d, h:mm a').format(order.assignedAt!)),
                ],
              ),

            // Assign Driver Section (if pending/approved)
            if (order.status == OrderStatus.pending || order.status == OrderStatus.approved) ...[
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Assign Driver',
                children: [
                  if (availableDrivers.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFEBEE),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.warning, color: Color(0xFFE53935)),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'No drivers available. Please check driver status.',
                              style: TextStyle(color: Color(0xFFE53935)),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: availableDrivers.map((driver) => InkWell(
                        onTap: () => _showAssignConfirmation(context, order, driver),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFE0E0E0)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E88E5).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Icon(Icons.person, color: Color(0xFF1E88E5)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      driver.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      driver.vehicleNumber,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () => _showAssignConfirmation(context, order, driver),
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                ),
                                child: const Text('Assign'),
                              ),
                            ],
                          ),
                        ),
                      )).toList(),
                    ),
                ],
              ),
            ],

            const SizedBox(height: 20),

            // Action Buttons
            if (order.status == OrderStatus.pending)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _showRejectDialog(context, order),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFE53935),
                        side: const BorderSide(color: Color(0xFFE53935)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Reject Order'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _showApproveDialog(context, order),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Approve Order'),
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  IconData _getStatusIcon(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Icons.pending;
      case OrderStatus.approved:
        return Icons.check_circle;
      case OrderStatus.assigned:
        return Icons.person_add;
      case OrderStatus.inTransit:
        return Icons.local_shipping;
      case OrderStatus.arrived:
        return Icons.location_on;
      case OrderStatus.delivered:
        return Icons.done_all;
      case OrderStatus.cancelled:
        return Icons.cancel;
      case OrderStatus.failed:
        return Icons.error;
    }
  }

  String _getTimeAgo(Order order) {
    final lastUpdate = order.deliveredAt ??
        order.inTransitAt ??
        order.assignedAt ??
        order.approvedAt ??
        order.createdAt;
    final diff = DateTime.now().difference(lastUpdate);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inHours < 1) return '${diff.inMinutes} min ago';
    if (diff.inDays < 1) return '${diff.inHours} hours ago';
    return '${diff.inDays} days ago';
  }

  void _showApproveDialog(BuildContext context, Order order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Approve Order'),
        content: Text('Approve order #${order.id} from ${order.retailerName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await context.read<OrdersProvider>().approveOrder(order.id);
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Order approved'),
                    backgroundColor: Color(0xFF43A047),
                  ),
                );
              }
            },
            child: const Text('Approve'),
          ),
        ],
      ),
    );
  }

  void _showRejectDialog(BuildContext context, Order order) {
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Order'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Reject order #${order.id}?'),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: 'Reason (optional)',
                hintText: 'Enter reason for rejection',
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await context.read<OrdersProvider>().rejectOrder(
                order.id,
                reason: reasonController.text.isNotEmpty
                    ? reasonController.text
                    : null,
              );
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Order rejected'),
                    backgroundColor: Color(0xFFE53935),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE53935),
            ),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  void _showAssignConfirmation(BuildContext context, Order order, Driver driver) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Assign Driver'),
        content: Text('Assign ${driver.name} to order #${order.id}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await context.read<OrdersProvider>().approveAndAssign(
                order.id,
                driver.id,
                driver.name,
                driver.vehicleNumber,
              );
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Driver ${driver.name} assigned'),
                    backgroundColor: const Color(0xFF43A047),
                  ),
                );
              }
            },
            child: const Text('Assign'),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF757575),
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isHighlight;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isHighlight ? FontWeight.w600 : FontWeight.w500,
              color: isHighlight ? const Color(0xFF1E88E5) : const Color(0xFF212121),
            ),
          ),
        ],
      ),
    );
  }
}
