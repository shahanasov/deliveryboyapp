import 'package:deliveryboyapp/model/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderDetailsPage extends StatelessWidget {
  final OrderModel order;
  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order #${order.id}"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Customer Info
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Customer",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(order.customerName,
                        style: const TextStyle(fontSize: 15)),
                    Text(order.customerPhone,
                        style: const TextStyle(
                            fontSize: 13, color: Colors.black54)),
                    const SizedBox(height: 8),
                    Text(order.deliveryAddress,
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black87)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Items List
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Order Items",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const Divider(),
                    ...order.items.map(
                      (item) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(item.name),
                        subtitle: Text("Qty: ${item.qty}"),
                        trailing: Text("₹${item.price * item.qty}"),
                      ),
                    ),
                    const Divider(),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Total: ₹${order.totalPrice}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Status
            Row(
              children: [
                const Text("Status:",
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                const SizedBox(width: 8),
                Chip(
                  label: Text(order.status.toUpperCase()),
                  backgroundColor: order.status == "pending"
                      ? Colors.orange.shade100
                      : Colors.green.shade100,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: const Icon(Icons.phone),
                  ),
                  label: Padding(
                    padding: const EdgeInsets.only(left: 5,right: 15),
                    child: const Text("Call"),
                  ),
                  onPressed: () => _makeCall(order.customerPhone),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: const Icon(Icons.map),
                  ),
                  label: Padding(
                    padding: const EdgeInsets.only(left: 5,right: 15),
                    child: const Text("Navigate"),
                  ),
                  onPressed: () => openMap(order.latitude!, order.longitude!),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

_makeCall(String phone) async {
  final Uri uri = Uri(scheme: 'tel', path: phone);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  }
}

openMap(double lat, double lng) async {
  final Uri uri =
      Uri.parse("https://www.google.com/maps/dir/?api=1&destination=$lat,$lng");
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
