import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dressmaker/app/modules/custom_widget/Info_card_button.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/dev_controller.dart';

class DevView extends GetView<DevController> {
  const DevView({super.key});
  @override
  Widget build(BuildContext context) {
    return DevPlayground();
  }
}

class DevPlayground extends StatefulWidget {
  const DevPlayground({super.key});

  @override
  State<DevPlayground> createState() => _DevPlaygroundState();
}

class _DevPlaygroundState extends State<DevPlayground> {
  final DevController c = Get.put(DevController());
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dev Playground')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Add Customer'),
            TextField(
              controller: c.customerNameController,
              decoration: InputDecoration(labelText: 'Customer Name'),
            ),
            InfoCardButton(
              title: 'Add Customer',
              subtitle: 'tap to add customer for order',
              icon: Icons.add,
              onTap: () {
                c.addDummyCustomer();
              },
            ),

            // ElevatedButton(onPressed: addDummyCustomer, child: Text('Add Customer')),
            Divider(),

            Text('Add Order'),
            TextField(
              controller: c.customerNameController,
              decoration: InputDecoration(labelText: 'Order'),
            ),
            InfoCardButton(
              title: 'Add order',
              subtitle: 'tap to add order for customer',
              icon: Icons.add,
              onTap: () {
                c.addDummyOrder();
              },
            ),
            // TextField(controller: _orderTypeController, decoration: InputDecoration(labelText: 'Clothing Type')),
            // TextField(controller: _dueDateController, decoration: InputDecoration(labelText: 'Due Date (e.g. 2025-08-01)')),
            // ElevatedButton(onPressed: addDummyOrder, child: Text('Add Order')),

            // Divider(),

            // Text('Orders:'),
            // Expanded(
            //   child: StreamBuilder<QuerySnapshot>(
            //     stream: firestore.collection('orders').orderBy('createdAt', descending: true).snapshots(),
            //     builder: (context, snapshot) {
            //       if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

            //       final orders = snapshot.data!.docs;

            //       return ListView.builder(
            //         itemCount: orders.length,
            //         itemBuilder: (context, index) {
            //           final order = orders[index];
            //           return ListTile(
            //             title: Text(order['clothingType'] ?? 'No type'),
            //             subtitle: Text('Due: ${order['dueDate']}, Status: ${order['status']}'),
            //           );
            //         },
            //       );
            //     },
            //   ),
            // ),

            // Divider(),
            // Divider(),
            // Text('Customers:'),
            // Expanded(
            //   child: StreamBuilder<QuerySnapshot>(
            //     stream: firestore
            //         .collection('customers')
            //         .orderBy('createdAt', descending: true)
            //         .snapshots(),
            //     builder: (context, snapshot) {
            //       if (!snapshot.hasData)
            //         return Center(child: CircularProgressIndicator());

            //       final customers = snapshot.data!.docs;

            //       return ListView.builder(
            //         itemCount: customers.length,
            //         itemBuilder: (context, index) {
            //           final customer = customers[index];
            //           return ListTile(
            //             title: Text(customer['name']),
            //             subtitle: Text('ID: ${customer.id}'),
            //           );
            //         },
            //       );
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
