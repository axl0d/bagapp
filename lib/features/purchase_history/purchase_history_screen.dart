import 'package:flutter/material.dart';

class PurchaseOrder {
  const PurchaseOrder({
    required this.id,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.orderDate,
    required this.status,
  });

  factory PurchaseOrder.fromJson(Map<String, dynamic> json) {
    return PurchaseOrder(
      id: json['id'] as int,
      productName: json['productName'] as String,
      price: json['price'] as double,
      quantity: json['quantity'] as int,
      orderDate: DateTime.parse(json['orderDate'] as String),
      status: json['status'] as String,
    );
  }

  final int id;
  final String productName;
  final double price;
  final int quantity;
  final DateTime orderDate;
  final String status;
}

class PurchaseHistoryScreen extends StatefulWidget {
  const PurchaseHistoryScreen({super.key});

  @override
  State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
}

class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
  List<PurchaseOrder> orders = [];
  bool isLoading = false;
  String? errorMessage;
  String filterStatus = 'all';

  @override
  Future<void> initState() async {
    super.initState();
    await _loadOrders();
  }

  Future<void> _loadOrders() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      await Future<void>.delayed(const Duration(seconds: 2));

      final mockOrders = [
        PurchaseOrder(
          id: 1,
          productName: 'Laptop',
          price: 999.99,
          quantity: 1,
          orderDate: DateTime.now().subtract(const Duration(days: 30)),
          status: 'delivered',
        ),
        PurchaseOrder(
          id: 2,
          productName: 'Mouse',
          price: 29.99,
          quantity: 2,
          orderDate: DateTime.now().subtract(const Duration(days: 15)),
          status: 'delivered',
        ),
        PurchaseOrder(
          id: 3,
          productName: 'Keyboard',
          price: 79.99,
          quantity: 1,
          orderDate: DateTime.now().subtract(const Duration(days: 5)),
          status: 'in_transit',
        ),
        PurchaseOrder(
          id: 4,
          productName: 'Monitor',
          price: 299.99,
          quantity: 1,
          orderDate: DateTime.now().subtract(const Duration(days: 2)),
          status: 'processing',
        ),
      ];

      setState(() {
        orders = mockOrders;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Error loading orders: $e';
        isLoading = false;
      });
    }
  }

  List<PurchaseOrder> _getFilteredOrders() {
    if (filterStatus == 'all') {
      return orders;
    }
    return orders.where((order) => order.status == filterStatus).toList();
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'delivered':
        return 'Entregado';
      case 'in_transit':
        return 'En tránsito';
      case 'processing':
        return 'Procesando';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'delivered':
        return Colors.green;
      case 'in_transit':
        return Colors.blue;
      case 'processing':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredOrders = _getFilteredOrders();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Compras'),
        backgroundColor: Colors.blueAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(errorMessage!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadOrders,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _filterChip('Todos', 'all'),
                        const SizedBox(width: 8),
                        _filterChip('Entregado', 'delivered'),
                        const SizedBox(width: 8),
                        _filterChip('En tránsito', 'in_transit'),
                        const SizedBox(width: 8),
                        _filterChip('Procesando', 'processing'),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: filteredOrders.isEmpty
                      ? const Center(
                          child: Text('No hay órdenes'),
                        )
                      : ListView.builder(
                          itemCount: filteredOrders.length,
                          itemBuilder: (context, index) {
                            final order = filteredOrders[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            order.productName,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _getStatusColor(
                                              order.status,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          child: Text(
                                            _getStatusLabel(order.status),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Fecha: ${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Cantidad: ${order.quantity}',
                                          style: const TextStyle(
                                            fontSize: 14,
                                          ),
                                        ),
                                        Text(
                                          '\$${order.price}',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blueAccent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _filterChip(String label, String value) {
    return FilterChip(
      label: Text(label),
      selected: filterStatus == value,
      onSelected: (selected) {
        setState(() {
          filterStatus = value;
        });
      },
      selectedColor: Colors.blueAccent,
      labelStyle: TextStyle(
        color: filterStatus == value ? Colors.white : Colors.black,
      ),
    );
  }
}
