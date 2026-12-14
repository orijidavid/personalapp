
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:personalapp/services/order_history_store.dart';

class OrdersHistoryPage extends StatefulWidget {
  const OrdersHistoryPage({super.key});

  @override
  State<OrdersHistoryPage> createState() =>
      _OrdersHistoryPageState();
}

class _OrdersHistoryPageState extends State<OrdersHistoryPage> {

  String formatAmount(double amount) {
    return NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 2,
    ).format(amount);
  }

  String formatDate(DateTime date) {
    return DateFormat('EEEE, d MMMM yyyy').format(date);
  }

  String formatMonth(DateTime date) {
    return DateFormat('MMMM').format(date);
  }

  String formatTime(DateTime date) {
    return DateFormat('h:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: colors.surface,

      appBar: AppBar(
        title: const Text(
          'Orders History',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
      ),

      body: ValueListenableBuilder<List<OrderRecord>>(
        valueListenable: OrderHistoryStore.orders,

        builder: (context, orders, child) {

          final now = DateTime.now();

          // Calculate current month's spending.
          final monthlyOrders = orders.where((order) =>
          order.date.year == now.year &&
              order.date.month == now.month
          ).toList();

          final monthlyTotal = monthlyOrders.fold<double>(
            0,
                (sum, order) => sum + order.total,
          );

          // Group orders by individual day.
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

          // Sort dates from newest to oldest.
          final sortedDates = groupedOrders.keys.toList()
            ..sort((a, b) => b.compareTo(a));

          // Sort individual orders by time.
          for (final dailyOrders in groupedOrders.values) {
            dailyOrders.sort(
                  (a, b) => b.date.compareTo(a.date),
            );
          }

          return Column(
            children: [

              // MONTHLY SPENDING SUMMARY
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),

                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF17365D),
                        Color(0xFF245A91),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF17365D)
                            .withOpacity(0.22),
                        blurRadius: 16,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.account_balance_wallet_outlined,
                                color: Colors.white70,
                                size: 20,
                              ),
                              const SizedBox(width: 9),
                              const Text(
                                'Monthly Spending',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              formatMonth(now),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Total amount spent',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 7),

                      Text(
                        formatAmount(monthlyTotal),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                        ),
                      ),

                      const SizedBox(height: 22),

                      Container(
                        height: 1,
                        color: Colors.white.withOpacity(0.2),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [
                          const Icon(
                            Icons.receipt_long_outlined,
                            color: Colors.white70,
                            size: 17,
                          ),
                          const SizedBox(width: 8),

                          Text(
                            '${monthlyOrders.length} ${monthlyOrders.length == 1 ? 'transaction' : 'transactions'} this month',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ORDER HISTORY HEADING
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      'Recent Transactions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),

                    Text(
                      '${orders.length} total',
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              // TRANSACTION LIST
              Expanded(
                child: orders.isEmpty

                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.receipt_long_outlined,
                          size: 48,
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Text(
                        'No orders yet',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 7),

                      Text(
                        'Your confirmed purchases will appear here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )

                    : ListView.builder(
                  physics: const BouncingScrollPhysics(),

                  padding: const EdgeInsets.fromLTRB(
                    16, 0, 16, 24,
                  ),

                  itemCount: sortedDates.length,

                  itemBuilder: (context, index) {

                    final date = sortedDates[index];
                    final dailyOrders = groupedOrders[date]!;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        // DATE HEADING
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            4, 16, 4, 12,
                          ),

                          child: Row(
                            children: [

                              Container(
                                width: 4,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: colors.primary,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Text(
                                  formatDate(date),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: colors.onSurface,
                                  ),
                                ),
                              ),

                              Text(
                                '${dailyOrders.length} ${dailyOrders.length == 1 ? 'order' : 'orders'}',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // DAILY ORDERS
                        ...dailyOrders.map((order) {

                          return Card(
                            color: theme.cardColor,
                            elevation: isDarkMode ? 0 : 1,
                            margin: const EdgeInsets.only(
                              bottom: 12,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                              side: BorderSide(
                                color: colors.outlineVariant
                                    .withOpacity(0.5),
                              ),
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(16),

                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  // PURCHASE HEADER
                                  Row(
                                    children: [

                                      Container(
                                        height: 43,
                                        width: 43,
                                        decoration: BoxDecoration(
                                          color: isDarkMode
                                              ? const Color(0xFF263D58)
                                              : const Color(0xFFEAF2FF),
                                          borderRadius:
                                          BorderRadius.circular(13),
                                        ),

                                        child: Icon(
                                          Icons.shopping_bag_outlined,
                                          color: isDarkMode
                                              ? const Color(0xFF8AB4F8)
                                              : const Color(0xFF2467B2),
                                          size: 23,
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [

                                            Text(
                                              'Purchase',
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight:
                                                FontWeight.bold,
                                                color: colors.onSurface,
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            Text(
                                              formatTime(order.date),
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: colors
                                                    .onSurfaceVariant,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(width: 8),

                                      Flexible(
                                        child: Text(
                                          formatAmount(order.total),
                                          textAlign: TextAlign.end,
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: colors.primary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 16),

                                  Divider(
                                    color: colors.outlineVariant
                                        .withOpacity(0.5),
                                    height: 1,
                                  ),

                                  const SizedBox(height: 12),

                                  // PURCHASED ITEMS
                                  ...order.items.map((item) {

                                    return Padding(
                                      padding:
                                      const EdgeInsets.symmetric(
                                        vertical: 7,
                                      ),

                                      child: Row(
                                        children: [

                                          Expanded(
                                            child: Text(
                                              item.name,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: colors.onSurface,
                                              ),
                                              overflow:
                                              TextOverflow.ellipsis,
                                            ),
                                          ),

                                          const SizedBox(width: 8),

                                          Text(
                                            'x${item.quantity}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: colors
                                                  .onSurfaceVariant,
                                            ),
                                          ),

                                          const SizedBox(width: 14),

                                          Text(
                                            formatAmount(item.lineTotal),
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: colors.onSurface,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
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
