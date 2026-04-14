import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/models.dart';
import 'order_tracking_screen.dart';
import 'retailer_main_screen.dart';

class OrderConfirmationScreen extends StatelessWidget {
  final Order order;

  const OrderConfirmationScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Success Animation Container
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFF43A047).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 64,
                  color: Color(0xFF43A047),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Order Placed!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Your order has been received and is being processed.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 40),
              // Order Details Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _OrderInfoRow(
                      label: 'Order Number',
                      value: '#${order.id}',
                      isHighlight: true,
                    ),
                    const Divider(height: 24),
                    _OrderInfoRow(
                      label: 'Fuel Type',
                      value: order.fuelType.name.toUpperCase(),
                    ),
                    const SizedBox(height: 12),
                    _OrderInfoRow(
                      label: 'Quantity',
                      value: '${order.quantityLitres.toInt()} Litres',
                    ),
                    const SizedBox(height: 12),
                    _OrderInfoRow(
                      label: 'Total Amount',
                      value: '₹${NumberFormat('#,##,###').format(order.totalAmount.toInt())}',
                      isHighlight: true,
                    ),
                    const SizedBox(height: 12),
                    _OrderInfoRow(
                      label: 'Delivery',
                      value: order.deliveryType == DeliveryType.express
                          ? 'Express (6h)'
                          : 'Standard (24h)',
                    ),
                    const SizedBox(height: 12),
                    _OrderInfoRow(
                      label: 'Payment',
                      value: 'Pay on Delivery',
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Action Buttons
              Column(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OrderTrackingScreen(orderId: order.id),
                        ),
                        (route) => route.isFirst,
                      );
                    },
                    icon: const Icon(Icons.local_shipping),
                    label: const Text('Track Order'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RetailerMainScreen(),
                        ),
                        (route) => false,
                      );
                    },
                    child: const Text('Back to Home'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlight;

  const _OrderInfoRow({
    required this.label,
    required this.value,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isHighlight ? FontWeight.w600 : FontWeight.w500,
            color: isHighlight ? const Color(0xFF1E88E5) : const Color(0xFF212121),
          ),
        ),
      ],
    );
  }
}
