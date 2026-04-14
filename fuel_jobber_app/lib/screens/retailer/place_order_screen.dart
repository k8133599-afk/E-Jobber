import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/orders_provider.dart';
import '../../models/models.dart';
import 'order_confirmation_screen.dart';

class PlaceOrderScreen extends StatefulWidget {
  final FuelType? suggestedFuelType;
  final double? suggestedQuantity;

  const PlaceOrderScreen({
    super.key,
    this.suggestedFuelType,
    this.suggestedQuantity,
  });

  @override
  State<PlaceOrderScreen> createState() => _PlaceOrderScreenState();
}

class _PlaceOrderScreenState extends State<PlaceOrderScreen> {
  late FuelType _selectedFuel;
  late double _quantity;
  DeliveryType _deliveryType = DeliveryType.standard;

  final Map<FuelType, double> _fuelPrices = {
    FuelType.diesel: 89.0,
    FuelType.petrol: 102.0,
    FuelType.cng: 75.0,
  };

  final List<double> _quickQuantities = [3000, 5000, 8000, 10000];

  @override
  void initState() {
    super.initState();
    _selectedFuel = widget.suggestedFuelType ?? FuelType.diesel;
    _quantity = widget.suggestedQuantity ?? 5000;
  }

  double get _totalAmount => _quantity * _fuelPrices[_selectedFuel]!;

  double get _deliveryCharge {
    switch (_deliveryType) {
      case DeliveryType.standard:
        return 0;
      case DeliveryType.express:
        return _quantity * 5;
      case DeliveryType.scheduled:
        return 0;
    }
  }

  double get _grandTotal => _totalAmount + _deliveryCharge;

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthProvider>().currentUser!;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('New Order'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF212121),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fuel Type Selection
                  const Text(
                    'SELECT FUEL TYPE',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF757575),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: FuelType.values.map((fuel) {
                      final isSelected = _selectedFuel == fuel;
                      final price = _fuelPrices[fuel]!;

                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: InkWell(
                            onTap: () => setState(() => _selectedFuel = fuel),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF1E88E5)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF1E88E5)
                                      : const Color(0xFFE0E0E0),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    fuel == FuelType.cng
                                        ? Icons.local_fire_department
                                        : Icons.local_gas_station,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF757575),
                                    size: 28,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    fuel.name.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? Colors.white
                                          : const Color(0xFF212121),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '₹${price.toInt()}/L',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSelected
                                          ? Colors.white70
                                          : const Color(0xFF757575),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 28),

                  // Quantity Selection
                  const Text(
                    'QUANTITY (LITRES)',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF757575),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                if (_quantity > 1000) {
                                  setState(() => _quantity -= 500);
                                }
                              },
                              icon: const Icon(Icons.remove_circle_outline),
                              color: const Color(0xFF1E88E5),
                              iconSize: 32,
                            ),
                            const SizedBox(width: 24),
                            Column(
                              children: [
                                Text(
                                  '${_quantity.toInt()}',
                                  style: const TextStyle(
                                    fontSize: 42,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF212121),
                                  ),
                                ),
                                const Text(
                                  'LITRES',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF757575),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 24),
                            IconButton(
                              onPressed: () {
                                if (_quantity < 20000) {
                                  setState(() => _quantity += 500);
                                }
                              },
                              icon: const Icon(Icons.add_circle_outline),
                              color: const Color(0xFF1E88E5),
                              iconSize: 32,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: _quickQuantities.map((qty) {
                            return ChoiceChip(
                              label: Text('${(qty / 1000).toInt()}K L'),
                              selected: _quantity == qty,
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() => _quantity = qty);
                                }
                              },
                              selectedColor: const Color(0xFF1E88E5),
                              labelStyle: TextStyle(
                                color: _quantity == qty
                                    ? Colors.white
                                    : const Color(0xFF212121),
                                fontWeight: FontWeight.w500,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Delivery Type
                  const Text(
                    'DELIVERY PREFERENCE',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF757575),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _DeliveryOptionTile(
                          title: 'Standard Delivery',
                          subtitle: 'Within 24 hours',
                          price: 'FREE',
                          isSelected: _deliveryType == DeliveryType.standard,
                          onTap: () => setState(
                              () => _deliveryType = DeliveryType.standard),
                        ),
                        const Divider(height: 1),
                        _DeliveryOptionTile(
                          title: 'Express Delivery',
                          subtitle: 'Within 6 hours',
                          price: '+₹5/L',
                          isSelected: _deliveryType == DeliveryType.express,
                          onTap: () => setState(
                              () => _deliveryType = DeliveryType.express),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Order Summary
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _SummaryRow(
                          label: 'Fuel Cost',
                          value: '₹${NumberFormat('#,##,###').format(_totalAmount.toInt())}',
                        ),
                        const SizedBox(height: 8),
                        _SummaryRow(
                          label: 'Delivery Charge',
                          value: _deliveryCharge == 0
                              ? 'FREE'
                              : '₹${NumberFormat('#,##,###').format(_deliveryCharge.toInt())}',
                          valueColor: _deliveryCharge == 0
                              ? const Color(0xFF43A047)
                              : null,
                        ),
                        const Divider(height: 24),
                        _SummaryRow(
                          label: 'Total Amount',
                          value: '₹${NumberFormat('#,##,###').format(_grandTotal.toInt())}',
                          isBold: true,
                          valueColor: const Color(0xFF1E88E5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Place Order Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Total to Pay',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF757575),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '₹${NumberFormat('#,##,###').format(_grandTotal.toInt())}',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF212121),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          final order =
                              await context.read<OrdersProvider>().createOrder(
                                    retailerId: user.id,
                                    retailerName: user.displayName,
                                    retailerAddress: user.address ?? '',
                                    fuelType: _selectedFuel,
                                    quantityLitres: _quantity,
                                    pricePerLitre: _fuelPrices[_selectedFuel]!,
                                    deliveryType: _deliveryType,
                                  );

                          if (context.mounted) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    OrderConfirmationScreen(order: order),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                        ),
                        child: const Text('Place Order'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Pay on Delivery',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeliveryOptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final bool isSelected;
  final VoidCallback onTap;

  const _DeliveryOptionTile({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Radio<DeliveryType>(
              value: isSelected ? DeliveryType.standard : DeliveryType.express,
              groupValue: isSelected ? DeliveryType.standard : DeliveryType.express,
              onChanged: (_) => onTap(),
              activeColor: const Color(0xFF1E88E5),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Text(
              price,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: price == 'FREE'
                    ? const Color(0xFF43A047)
                    : const Color(0xFF212121),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            color: const Color(0xFF757575),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 18 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: valueColor ?? const Color(0xFF212121),
          ),
        ),
      ],
    );
  }
}
