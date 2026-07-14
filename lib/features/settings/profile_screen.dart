import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [

            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.green.shade100,
              child: const Icon(
                Icons.person,
                size: 60,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              auth.user?.name ?? "-",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              auth.user?.email ?? "-",
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 32),

            Card(
              child: ListTile(
                leading: const Icon(Icons.badge),
                title: const Text("User ID"),
                subtitle: Text(
                  "${auth.user?.id ?? "-"}",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}