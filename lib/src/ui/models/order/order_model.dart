import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String coffeeName;
  final String size;
  final int quantity;
  final String deliveryType;
  final String address;

  OrderModel({
    required this.coffeeName,
    required this.size,
    required this.quantity,
    required this.deliveryType,
    required this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      "coffee_name": coffeeName,
      "size": size,
      "quantity": quantity,
      "delivery_type": deliveryType,
      "address": address,
      "order_time": FieldValue.serverTimestamp(),
    };
  }
}
