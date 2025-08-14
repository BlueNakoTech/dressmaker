// lib/models/order_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  String id; // optional Firestore doc ID
  String customerId;
  String clothingType;
  String dueDate; // could also be DateTime
  String status;
  Timestamp createdAt;

  OrderModel({
    this.id = '',
    required this.customerId,
    required this.clothingType,
    required this.dueDate,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'customerId': customerId,
      'clothingType': clothingType,
      'dueDate': dueDate,
      'status': status,
      'createdAt': createdAt,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map, String documentId) {
    return OrderModel(
      id: documentId,
      customerId: map['customerId'] ?? '',
      clothingType: map['clothingType'] ?? '',
      dueDate: map['dueDate'] ?? '',
      status: map['status'] ?? '',
      createdAt: map['createdAt'] ?? Timestamp.now(),
    );
  }
}
