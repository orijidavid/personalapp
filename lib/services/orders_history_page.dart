
import 'package:flutter/material.dart';
import 'package:personalapp/services/order_history_store.dart';

class OrdersHistoryPage extends StatefulWidget {
  const OrdersHistoryPage({super.key});

  @override
  State<OrdersHistoryPage> createState() =>
      _OrdersHistoryPageState();
}

class _OrdersHistoryPageState extends State<OrdersHistoryPage> {

  String formatAmount(double amount) {
    return '₦${amount.toStringAsFixed(2)}';
  }

  String formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April',
      'May', 'June', 'July', 'August',
      'September', 'October', 'November', 'December'
    ];

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String formatMonth(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April',
      'May', 'June', 'July', 'August',
      'September', 'October', 'November', 'December'
    ];

    return months[date.month - 1];
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Orders History"),
      ),

      body: ValueListenableBuilder<List<OrderRecord>>(
        valueListenable: OrderHistoryStore.orders,

        builder: (context, orders, child) {

          // Calculate spending for the current month
          final now = DateTime.now();

          final monthlyTotal = orders
              .where((order) =>
          order.date.year == now.year &&
              order.date.month == now.month)
              .fold<double>(
              0, (sum, order) => sum + order.total);

          // Group orders by individual day
          final Map<DateTime, List<OrderRecord>> groupedOrders = {};

          for (final order in orders) {

            final day = DateTime(
              order.date.year,
              order.date.month,
              order.date.day,
            );

            groupedOrders.putIfAbsent(day, () => []);

            groupedOrders[day]!.add(order);
          }

          // Sort dates from newest to oldest
          final sortedDates = groupedOrders.keys.toList()
            ..sort((a, b) => b.compareTo(a));

          return Column(
            children: [

              // Monthly spending summary
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 15, 16, 10),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      "Total you've spent in ${formatMonth(now)}",
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      formatAmount(monthlyTotal),

                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Your recorded purchases for this month.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Divider(
                      thickness: 1,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),

              // Order history
              Expanded(
                child: orders.isEmpty

                    ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      Icon(
                        Icons.receipt_long_outlined,
                        size: 65,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 15),

                      Text(
                        "No orders yet",

                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Your confirmed orders will appear here.",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                )

                    : ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),

                  itemCount: sortedDates.length,

                  itemBuilder: (context, index) {

                    final date = sortedDates[index];

                    final dailyOrders = groupedOrders[date]!;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        // Date heading
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),

                          child: Text(
                            formatDate(date),

                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        // Orders for this date
                        ...dailyOrders.map((order) {

                          return Card(
                            elevation: 1,
                            margin: const EdgeInsets.only(
                              bottom: 12,
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(14),

                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Row(
                                    children: [

                                      const Icon(
                                        Icons.shopping_bag_outlined,
                                        size: 30,
                                      ),

                                      const SizedBox(width: 10),

                                      Expanded(
                                        child: Text(
                                          "Purchase",
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight:
                                            FontWeight.bold,
                                          ),
                                        ),
                                      ),

                                      Text(
                                        formatAmount(order.total),

                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight:
                                          FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 10),

                                  const Divider(),

                                  // Purchased items
                                  ...order.items.map((item) {

                                    return Padding(
                                      padding:
                                      const EdgeInsets.symmetric(
                                        vertical: 5,
                                      ),

                                      child: Row(
                                        children: [

                                          Expanded(
                                            child: Text(
                                              item.name,

                                              style: const TextStyle(
                                                fontSize: 14,
                                              ),

                                              overflow:
                                              TextOverflow.ellipsis,
                                            ),
                                          ),

                                          Text(
                                            'x${item.quantity}',

                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),

                                          const SizedBox(width: 12),

                                          Text(
                                            formatAmount(
                                              item.lineTotal,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),

                                  const SizedBox(height: 8),

                                  Text(
                                    "Placed at ${order.date.hour.toString().padLeft(2, '0')}:${order.date.minute.toString().padLeft(2, '0')}",

                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),

                      ],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
