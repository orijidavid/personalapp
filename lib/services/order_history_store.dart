
import 'package:flutter/material.dart';

class OrderLine {
  final String name;
  final int quantity;
  final double lineTotal;

  OrderLine({
    required this.name,
    required this.quantity,
    required this.lineTotal,
  });
}

class OrderRecord {
  final DateTime date;
  final double total;
  final List<OrderLine> items;

  OrderRecord({
    required this.date,
    required this.total,
    required this.items,
  });
}

class OrderHistoryStore {

  static final ValueNotifier<List<OrderRecord>> orders =
  ValueNotifier<List<OrderRecord>>([]);

  static void addOrder({
    required List<OrderLine> items,
    required double total,
  }) {

    final newOrder = OrderRecord(
      date: DateTime.now(),
      total: total,
      items: List.unmodifiable(items),
    );

    orders.value = [
      newOrder,
      ...orders.value,
    ];
  }
}
