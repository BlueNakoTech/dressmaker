import 'package:dressmaker/app/data/order_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DevController extends GetxController {
  TextEditingController customerNameController = TextEditingController();
  TextEditingController orderTypeController = TextEditingController();
  TextEditingController dueDateController = TextEditingController();
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> addDummyCustomer() async {
    await firestore.collection('customers').add({
      'name': customerNameController.text,
      'createdAt': Timestamp.now(),
    });
  }

  Future<void> addDummyOrder() async {
    var customerSnap = await firestore
        .collection('customers')
        .orderBy('createdAt', descending: true)
        .limit(1)
        .get();

    if (customerSnap.docs.isEmpty) {
      Get.snackbar(
        'No Customer',
        'No customer to assign order to',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final customerId = customerSnap.docs.first.id;

    OrderModel newOrder = OrderModel(
      customerId: customerId,
      clothingType: orderTypeController.text,
      dueDate: dueDateController.text,
      status: 'Pending',
      createdAt: Timestamp.now(),
    );

    await firestore.collection('orders').add(newOrder.toMap());
  }

  @override
  void onClose() {
    customerNameController.dispose();
    super.onClose();
  }
}
