import 'package:flutter/material.dart';
import 'package:personalapp/customer_care_page.dart';
import 'package:personalapp/services/buy_items_page.dart';
import 'package:personalapp/services/orders_history_page.dart';
import 'package:personalapp/services/payment_method_page.dart';
import 'package:personalapp/settings_page.dart';
import 'package:personalapp/tracking_page.dart';
import 'custom_widgets/item_widget.dart';
import 'model/items.dart';
import 'package:personalapp/profile/profile_screen.dart';
import 'package:personalapp/services/wallet_store.dart';
import 'package:personalapp/services/order_history_store.dart';
import 'package:intl/intl.dart';

class TestPage extends StatefulWidget {

  const TestPage({
    super.key,
  });



  @override
      State<TestPage> createState() => _TestPageState();
}

const List<MenuItem> _items = [
  MenuItem(
    'Orders History',
    Icons.fact_check_rounded,
    Color(0xFF3B9EF5),
  ),
  MenuItem(
    'Payment Method',
    Icons.credit_card_rounded,
    Color(0xFF3F6FD8),
  ),
  MenuItem(
    'Tracking',
    Icons.screen_search_desktop_rounded,
    Color(0xFFE5484D),
  ),
  MenuItem(
    'Customer Care',
    Icons.support_agent,
    Color(0xFFF2842C),
  ),
  MenuItem(
    'Settings',
    Icons.build_circle_rounded,
    Color(0xFFF5A623),
  ),
  MenuItem(
    'Profile',
    Icons.account_box_rounded,
    Color(0xFF2FB5A8),
  ),
];

class _TestPageState extends State<TestPage> {

  double _getTodaySpending(List<OrderRecord> orders) {
    final now = DateTime.now();

    return orders
        .where((order) =>
    order.date.year == now.year &&
        order.date.month == now.month &&
        order.date.day == now.day)
        .fold<double>(
      0.0,
          (sum, order) => sum + order.total,
    );
  }

  void _openMenuScreen(String label) {
    if (label == 'Profile') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(),
        ),
      );

      return;
    }

    if (label == 'Settings') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SettingsPage(),
        ),
      );

      return;
    }

    if (label == 'Orders History') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OrdersHistoryPage(),
        ),
      );

      return;
    }

    if (label == 'Payment Method') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PaymentMethodPage(cartItems: [],),
        ),
      );

      return;
    }

    if (label == 'Tracking') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TrackingPage(),
        ),
      );

      return;
    }

    if (label == 'Customer Care') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CustomerCarePage(),
        ),
      );

      return;
    }

    if (label == 'Buy Items'){
      Navigator.push(
        context,
        MaterialPageRoute(
           builder: (context) => BuyItemsPage(),
        ),
      );
       return;
    }


    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MenuDestinationScreen(
          title: label,
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                // Blue balance section

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 33, 20, 48),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Image.asset(
                              'assets/images/steam avatar.png',
                              width: 30,
                              height: 30,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome back,',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                'Hello You',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {
                              showSearch(
                                context: context,
                                delegate: MenuSearchDelegate(
                                  items: _items,
                                  onSelected: _openMenuScreen,
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.search_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Balance
                      const Text(
                        'Available Balance',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 8),

                      ValueListenableBuilder<double>(
                        valueListenable: WalletStore.balance,
                        builder: (context, balance, child) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                '₦',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                NumberFormat('#,##0.00').format(balance),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 1),

                      // Daily transaction summary

                      ValueListenableBuilder<List<OrderRecord>>(
                        valueListenable: OrderHistoryStore.orders,
                        builder: (context, orders, child) {
                          final todaySpending = _getTodaySpending(orders);

                          return InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OrdersHistoryPage(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.arrow_downward_rounded,
                                    color: Color(0xFF8FF0B0),
                                    size: 12,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '₦${NumberFormat('#,##0.00').format(todaySpending)}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    height: 20,
                                    width: 1,
                                    color: Colors.white30,
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'Today',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: Colors.white70,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),


                      const SizedBox(height: 5),

                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 40,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                      const BuyItemsPage(),
                                    ),
                                  );
                                },
                                icon: const Icon(
                                  Icons.add_shopping_cart,
                                  size: 21,
                                ),
                                label: const Text('Buy Items'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: const Color(0xFF17458A),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: SizedBox(
                              height: 40,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                      const MenuDestinationScreen(
                                        title: 'Withdraw',
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(
                                  Icons.arrow_upward_rounded,
                                  size: 21,
                                ),
                                label: const Text('Withdraw'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(
                                    color: Colors.white70,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),

          // White menu section
          Positioned(
            top: 260,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  24,
                  16,
                  24,
                ),
                itemCount: _items.length,
                physics: BouncingScrollPhysics(),
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final item = _items[index];

                  return MenuCard(
                    item: item,
                    onTap: () => _openMenuScreen(item.label),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Placeholder destination for screens not implemented yet.
class MenuDestinationScreen extends StatelessWidget {
  final String title;

  const MenuDestinationScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getIcon(title),
              size: 70,
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            Text(
              '$title Screen',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'You can implement this screen here.',
            ),
          ],
        ),
      ),
    );
  }


  IconData _getIcon(String title) {
    switch (title) {
      case 'Orders History':
        return Icons.fact_check_rounded;
      case 'Payment Method':
        return Icons.credit_card_rounded;
      case 'Tracking':
        return Icons.screen_search_desktop_rounded;
      case 'Customer Care':
        return Icons.support_agent;
      case 'Settings':
        return Icons.build_circle_rounded;
      case 'Buy Items':
        return Icons.arrow_circle_down;
      case 'Withdraw':
        return Icons.arrow_circle_up;
      default:
        return Icons.dashboard;
    }
  }
}

// Search menu items by name.
class MenuSearchDelegate extends SearchDelegate<String> {
  final List<MenuItem> items;
  final ValueChanged<String> onSelected;

  MenuSearchDelegate({
    required this.items,
    required this.onSelected,
  });

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () => query = '',
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, ''),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildResults(context);
  }

  Widget _buildResults(BuildContext context) {
    final results = items.where(
          (item) => item.label.toLowerCase().contains(
        query.toLowerCase(),
      ),
    );

    return ListView(
      children: results.map((item) {
        return ListTile(
          leading: Icon(item.icon, color: item.color),
          title: Text(item.label),
          onTap: () {
            close(context, item.label);
            onSelected(item.label);
          },
        );
      }).toList(),
    );
  }
}