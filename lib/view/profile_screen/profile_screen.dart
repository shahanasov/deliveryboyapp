import 'package:deliveryboyapp/view/home/widgets/order_card.dart';
import 'package:deliveryboyapp/viewmodel/auth_viewmodel.dart';
import 'package:deliveryboyapp/viewmodel/order_provider.dart';
import 'package:deliveryboyapp/viewmodel/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<ProfileProvider>(context);
    final provider = context.watch<OrderProvider>();
    // final locationProvider = Provider.of<LocationProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Profile Picture
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/images/boy.png"),
            ),
            const SizedBox(height: 16),

            /// Name
            Text(
              profile.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            /// Email
            Row(
              children: [
                const Icon(Icons.email, size: 20),
                const SizedBox(width: 8),
                Text(profile.email),
              ],
            ),
            const SizedBox(height: 8),

            /// Phone
            Row(
              children: [
                const Icon(Icons.phone, size: 20),
                const SizedBox(width: 8),
                Text(profile.phone),
              ],
            ),
            const SizedBox(height: 8),

            /// Address
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.home, size: 20),
                const SizedBox(width: 8),
                Expanded(child: Text(profile.address)),
              ],
            ),
            const SizedBox(height: 20),
            // GestureDetector(
            //   onTap: () {
            //     locationProvider.getCurrentLocation(context);
            //   },
            //   child: Row(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       const Icon(Icons.pin_drop, size: 20),
            //       const SizedBox(width: 8),
            //       Expanded(
            //         child: Text(
            //           locationProvider.locationLabel.isEmpty
            //               ? "Fetching location..."
            //               : "Current Location: ${locationProvider.locationLabel}",
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            const SizedBox(height: 50),

            /// Edit Profile Button
            ElevatedButton.icon(
              onPressed: () {},
              icon: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: const Icon(Icons.edit),
              ),
              label: Padding(
                padding: const EdgeInsets.only(left: 5, right: 10),
                child: const Text("Edit Profile"),
              ),
            ),
            Divider(),
            const SizedBox(height: 16),
            const Text(
              "Order History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.orders.isEmpty
                ? const Center(child: Text("No orders found"))
                : ListView.builder(
                    shrinkWrap: true, // ✅ Important
                    physics:
                        const NeverScrollableScrollPhysics(), // ✅ Prevents conflict
                    itemCount: provider.orders.length,
                    itemBuilder: (context, index) {
                      final order = provider.orders[index];
                      return OrderCard(order: order);
                    },
                  ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Do you really want to log out?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop(); // close
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop(); // close
              Provider.of<AuthOtpProvider>(
                context,
                listen: false,
              ).logout(context);
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }
}
