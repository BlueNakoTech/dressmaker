import 'package:dressmaker/app/modules/custom_widget/Info_card_button.dart';
import 'package:dressmaker/app/modules/custom_widget/order_status_chart.dart';
import 'package:flutter/material.dart';
import '../../../data/colors.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tailor Tracker'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Obx(
              () => OrderStatusChart(
                completedPercent: controller.completedPercentage,
                completed: controller.completedOrders.value,
                pending: controller.pendingOrders.value,
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => InfoCardButton(
                title: 'Orders',
                subtitle: 'Total: ${controller.totalOrders.value}',
                icon: Icons.shopping_bag,
                onTap: controller.incrementOrders,
              ),
            ),
            Obx(
              () => InfoCardButton(
                title: 'Customers',
                subtitle: 'Total: ${controller.totalCustomers.value}',
                icon: Icons.people,
                onTap: controller.incrementCustomers,
              ),
            ),

            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 2,
                    child: InfoCardButton(
                      title: 'Add Customer',
                      subtitle: 'Tap to create a new customer',
                      icon: Icons.person_add,
                      onTap: () {
                        Get.snackbar('Action', 'Add Customer tapped');
                      },
                    ),
                  ),
                  const SizedBox(width: 12), // spacing between cards
                  Expanded(
                    flex: 2,
                    child: InfoCardButton(
                      title: 'Add Order',
                      subtitle: 'Tap to create a new order',
                      icon: Icons.add_shopping_cart,
                      onTap: () {
                        Get.snackbar('Action', 'Add Order tapped');
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: Text(
                  'Welcome to Tailor Tracker',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textPrimary.withOpacity(0.7),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          controller.incrementOrders();
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
