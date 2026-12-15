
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
  const TestPage({super.key});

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

  bool _hideBalances = false;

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
          builder: (context) => PaymentMethodPage(cartItems: []),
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

    if (label == 'Buy Items') {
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
    final bool isDarkMode =
        Theme.of(context).brightness == Brightness.dark;

    final Color backgroundColor =
        Theme.of(context).colorScheme.surface;

    final Color cardColor =
        Theme.of(context).colorScheme.surfaceContainerLow;

    final Color primaryText =
        Theme.of(context).colorScheme.onSurface;

    final Color secondaryText =
        Theme.of(context).colorScheme.onSurfaceVariant;

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        bottom: false,

        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),

          slivers: [

            // ==========================================
            // WALLET HEADER
            // ==========================================

            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,

                padding: const EdgeInsets.fromLTRB(
                  20,
                  22,
                  20,
                  25,
                ),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDarkMode
                        ? const [
                      Color(0xFF17365D),
                      Color(0xFF102947),
                    ]
                        : const [
                      Color(0xFF2879D9),
                      Color(0xFF1456A5),
                    ],
                  ),

                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(27),
                    bottomRight: Radius.circular(27),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    // TOP HEADER
                    Row(
                      children: [

                        Container(
                          padding: const EdgeInsets.all(3),

                          decoration: BoxDecoration(
                            color: Colors.white.withValues(
                              alpha: 0.18,
                            ),
                            shape: BoxShape.circle,
                          ),

                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/steam avatar.png',
                              width: 42,
                              height: 42,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome back,',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),

                              SizedBox(height: 3),

                              Text(
                                'Hello You',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // SEARCH BUTTON
                        Container(
                          height: 43,
                          width: 43,

                          decoration: BoxDecoration(
                            color: Colors.white.withValues(
                              alpha: 0.14,
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),

                          child: IconButton(
                            padding: EdgeInsets.zero,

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
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 27),


                    // BALANCE LABEL AND VISIBILITY BUTTON
                    Row(
                      children: [
                        const Text(
                          'Available Balance',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(width: 6),

                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _hideBalances = !_hideBalances;
                            });
                          },
                          child: Icon(
                            _hideBalances
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    // WALLET BALANCE
                    ValueListenableBuilder<double>(
                      valueListenable: WalletStore.balance,

                      builder: (context, balance, child) {
                        return Row(
                          crossAxisAlignment:
                          CrossAxisAlignment.center,

                          children: [

                            const Text(
                              '₦',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(width: 3),

                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,

                                child: Text(
                                  _hideBalances
                                  ? '****'
                                  : NumberFormat('#,##0.00').format(balance),

                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 35,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    // TODAY'S SPENDING
                    ValueListenableBuilder<List<OrderRecord>>(
                      valueListenable: OrderHistoryStore.orders,

                      builder: (context, orders, child) {
                        final todaySpending =
                        _getTodaySpending(orders);

                        return Material(
                          color: Colors.transparent,

                          child: InkWell(
                            borderRadius: BorderRadius.circular(15),

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      OrdersHistoryPage(),
                                ),
                              );
                            },

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 13,
                                vertical: 12,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.white.withValues(
                                  alpha: 0.12,
                                ),

                                borderRadius:
                                BorderRadius.circular(15),

                                border: Border.all(
                                  color: Colors.white.withValues(
                                    alpha: 0.12,
                                  ),
                                ),
                              ),

                              child: Row(
                                children: [

                                  Container(
                                    height: 35,
                                    width: 35,

                                    decoration: BoxDecoration(
                                      color: const Color(0xFF8FF0B0)
                                          .withValues(alpha: 0.16),

                                      borderRadius:
                                      BorderRadius.circular(11),
                                    ),

                                    child: const Icon(
                                      Icons.trending_down_rounded,
                                      color: Color(0xFF8FF0B0),
                                      size: 20,
                                    ),
                                  ),

                                  const SizedBox(width: 11),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                      children: [
                                        const Text(
                                          "Today's Spending",
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 11,
                                          ),
                                        ),

                                        const SizedBox(height: 3),

                                        Text(
                                          _hideBalances
                                              ? '₦****'
                                              : '₦${NumberFormat('#,##0.00').format(todaySpending)}',

                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const Icon(
                                    Icons.chevron_right_rounded,
                                    color: Colors.white70,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 17),

                    // ACTION BUTTONS
                    Row(
                      children: [

                        Expanded(
                          child: SizedBox(
                            height: 46,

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
                                Icons.add_shopping_cart_rounded,
                                size: 19,
                              ),

                              label: const Text('Buy Items'),

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor:
                                const Color(0xFF17458A),
                                elevation: 0,

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(13),
                                ),

                                textStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: SizedBox(
                            height: 46,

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
                                size: 19,
                              ),

                              label: const Text('Withdraw'),

                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,

                                side: BorderSide(
                                  color: Colors.white.withValues(
                                    alpha: 0.65,
                                  ),
                                ),

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(13),
                                ),

                                textStyle: const TextStyle(
                                  fontSize: 14,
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
            ),

            // ==========================================
            // MENU SECTION
            // ==========================================

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                18,
                24,
                18,
                12,
              ),

              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [
                          Text(
                            'Explore',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: primaryText,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            'Manage your account and activities.',
                            style: TextStyle(
                              fontSize: 12,
                              color: secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),

                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        '${_items.length} Services',
                        style: TextStyle(
                          color: secondaryText,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // MENU GRID
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                16,
                5,
                16,
                30,
              ),

              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final item = _items[index];

                    return MenuCard(
                      item: item,
                      onTap: () => _openMenuScreen(item.label),
                    );
                  },

                  childCount: _items.length,
                ),

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.95,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ==========================================
// PLACEHOLDER DESTINATION SCREEN
// ==========================================

class MenuDestinationScreen extends StatelessWidget {
  final String title;

  const MenuDestinationScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryColor = isDark
        ? const Color(0xFF75B7F5)
        : Colors.blue;

    final Color textColor =
        Theme.of(context).colorScheme.onSurface;

    final Color secondaryText =
        Theme.of(context).colorScheme.onSurfaceVariant;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: isDark
            ? const Color(0xFF17365D)
            : Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Icon(
                _getIcon(title),
                size: 75,
                color: primaryColor,
              ),

              const SizedBox(height: 20),

              Text(
                '$title Screen',
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 9),

              Text(
                'You can implement this screen here.',
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 14,
                  color: secondaryText,
                ),
              ),
            ],
          ),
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


// ==========================================
// MENU SEARCH DELEGATE
// ==========================================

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

    final Color backgroundColor =
        Theme.of(context).colorScheme.surface;

    final Color textColor =
        Theme.of(context).colorScheme.onSurface;

    return Container(
      color: backgroundColor,

      child: ListView(
        children: results.map((item) {
          return ListTile(
            leading: Icon(
              item.icon,
              color: item.color,
            ),

            title: Text(
              item.label,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),

            trailing: const Icon(
              Icons.chevron_right_rounded,
            ),

            onTap: () {
              close(context, item.label);
              onSelected(item.label);
            },
          );
        }).toList(),
      ),
    );
  }
}
