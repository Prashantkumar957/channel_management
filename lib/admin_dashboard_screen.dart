import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          // In a real app, a button here could switch to the client view
          IconButton(onPressed: (){}, icon: Icon(Icons.switch_account))
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Pending Campaigns',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.inventory_2_outlined, color: Colors.deepPurpleAccent,),
              title: const Text('Package Sale #1024'),
              subtitle: const Text('3 Offerings for 2 Channels'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigating to schedule this campaign...')),
                );
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.inventory_2_outlined, color: Colors.deepPurpleAccent,),
              title: const Text('Package Sale #1023'),
              subtitle: const Text('1 Offering for 5 Channels'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigating to schedule this campaign...')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}