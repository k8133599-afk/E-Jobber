import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../providers/orders_provider.dart';
import '../../models/models.dart';

class DriverDeliveryDetailScreen extends StatelessWidget {
  final String orderId;

  const DriverDeliveryDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrdersProvider>().getOrderById(orderId);

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Delivery Details')),
        body: const Center(child: Text('Order not found')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Delivery Details'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF212121),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Map Placeholder
          Container(
            height: 200,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.map,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Map View',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.navigation),
                    label: const Text('Navigate'),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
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
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Customer Info
                  _SectionCard(
                    title: 'Customer',
                    children: [
                      _InfoRow(
                        icon: Icons.store,
                        label: order.retailerName,
                      ),
                      _InfoRow(
                        icon: Icons.location_on,
                        label: order.retailerAddress,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.phone, size: 18),
                              label: const Text('Call'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.message, size: 18),
                              label: const Text('Message'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Order Details
                  _SectionCard(
                    title: 'Order Details',
                    children: [
                      _InfoRow(
                        icon: Icons.local_gas_station,
                        label: '${order.quantityLitres.toInt()}L ${order.fuelType.name}',
                      ),
                      _InfoRow(
                        icon: Icons.confirmation_number,
                        label: 'Order #${order.id}',
                      ),
                      _InfoRow(
                        icon: Icons.access_time,
                        label: 'Placed ${DateFormat('MMM d, h:mm a').format(order.createdAt)}',
                      ),
                      const Divider(height: 24),
                      _InfoRow(
                        icon: Icons.currency_rupee,
                        label: 'Total: ₹${NumberFormat('#,##,###').format(order.totalAmount.toInt())}',
                        isHighlight: true,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Status Update Buttons
                  if (order.status != OrderStatus.delivered) ...[
                    const Text(
                      'UPDATE STATUS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF757575),
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (order.status == OrderStatus.assigned)
                      _StatusButton(
                        icon: Icons.navigation,
                        label: 'Start Delivery',
                        color: const Color(0xFF1E88E5),
                        onTap: () => _updateStatus(context, order, OrderStatus.inTransit),
                      )
                    else if (order.status == OrderStatus.inTransit) ...[
                      _StatusButton(
                        icon: Icons.location_on,
                        label: 'Arrived at Destination',
                        color: const Color(0xFF43A047),
                        onTap: () => _updateStatus(context, order, OrderStatus.arrived),
                      ),
                      const SizedBox(height: 12),
                      _StatusButton(
                        icon: Icons.warning,
                        label: 'Report Issue',
                        color: const Color(0xFFE53935),
                        isOutlined: true,
                        onTap: () => _showIssueDialog(context, order),
                      ),
                    ] else if (order.status == OrderStatus.arrived) ...[
                      _StatusButton(
                        icon: Icons.check_circle,
                        label: 'Complete Delivery',
                        color: const Color(0xFF43A047),
                        onTap: () => _showCompleteDialog(context, order),
                      ),
                      const SizedBox(height: 12),
                      _StatusButton(
                        icon: Icons.warning,
                        label: 'Report Issue',
                        color: const Color(0xFFE53935),
                        isOutlined: true,
                        onTap: () => _showIssueDialog(context, order),
                      ),
                    ],
                  ],

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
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
        return Icons.assignment;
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

  void _updateStatus(BuildContext context, Order order, OrderStatus newStatus) {
    context.read<OrdersProvider>().updateOrderStatus(order.id, newStatus);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status updated: ${newStatus.name}'),
        backgroundColor: const Color(0xFF43A047),
      ),
    );
  }

  void _showCompleteDialog(BuildContext context, Order order) {
    final quantityController = TextEditingController(
      text: order.quantityLitres.toInt().toString(),
    );
    final notesController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Complete Delivery'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              size: 64,
              color: Color(0xFF43A047),
            ),
            const SizedBox(height: 16),
            Text(
              'Confirm delivery completion for:',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              order.retailerName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Actual Quantity (L)',
                suffixText: 'L',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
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
              final quantity = double.tryParse(quantityController.text) ?? order.quantityLitres;
              await context.read<OrdersProvider>().updateOrderStatus(
                order.id,
                OrderStatus.delivered,
                actualDelivered: quantity,
                notes: notesController.text.isNotEmpty ? notesController.text : null,
              );
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Delivery completed successfully!'),
                    backgroundColor: Color(0xFF43A047),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF43A047),
            ),
            child: const Text('Complete'),
          ),
        ],
      ),
    );
  }

  void _showIssueDialog(BuildContext context, Order order) {
    final issueController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Issue'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.warning,
              size: 48,
              color: Color(0xFFFFA726),
            ),
            const SizedBox(height: 16),
            Text(
              'Report an issue with this delivery:',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: issueController,
              decoration: const InputDecoration(
                labelText: 'Describe the issue',
                hintText: 'e.g., Customer not available, wrong address',
              ),
              maxLines: 3,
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
              await context.read<OrdersProvider>().markDeliveryFailed(
                order.id,
                issueController.text.isNotEmpty
                    ? issueController.text
                    : 'Issue reported by driver',
              );
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Issue reported. Jobber notified.'),
                    backgroundColor: Color(0xFFFFA726),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFA726),
            ),
            child: const Text('Report'),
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
  final bool isHighlight;

  const _InfoRow({
    required this.icon,
    required this.label,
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
                fontWeight: isHighlight ? FontWeight.w600 : FontWeight.normal,
                color: isHighlight ? const Color(0xFF1E88E5) : const Color(0xFF212121),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool isOutlined;

  const _StatusButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isOutlined) {
      return SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: onTap,
          icon: Icon(icon, size: 20),
          label: Text(label),
          style: OutlinedButton.styleFrom(
            foregroundColor: color,
            side: BorderSide(color: color),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 20),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
