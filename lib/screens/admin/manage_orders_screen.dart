import 'package:flutter/material.dart';
import 'package:kopiku/services/firestore_service.dart';
import 'package:kopiku/models/order_model.dart';
import 'package:kopiku/shared/theme.dart';

class ManageOrdersScreen extends StatelessWidget {
  const ManageOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Semua Pesanan')),
      body: StreamBuilder<List<OrderModel>>(
        stream: firestoreService.getAllOrders(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final orders = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  title: Text('Order #${order.id.substring(0, 5)} - ${order.status}'),
                  subtitle: Text('Total: Rp ${order.totalAmount.toInt()}'),
                  children: [
                    if (order.paymentProofUrl != null)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Bukti Pembayaran:', style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (_) => Dialog(child: Image.network(order.paymentProofUrl!)),
                                );
                              },
                              child: Image.network(order.paymentProofUrl!, height: 200, fit: BoxFit.cover),
                            ),
                          ],
                        ),
                      ),
                    ...order.items.map((item) => ListTile(
                      title: Text(item.name),
                      subtitle: Text('${item.quantity}x | ${item.size}'),
                    )),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _statusBtn(context, order.id, 'Diproses', Colors.blue),
                          _statusBtn(context, order.id, 'Selesai', Colors.green),
                          _statusBtn(context, order.id, 'Batal', Colors.red),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _statusBtn(BuildContext context, String id, String status, Color color) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: color),
      onPressed: () => FirestoreService().updateOrderStatus(id, status),
      child: Text(status),
    );
  }
}
