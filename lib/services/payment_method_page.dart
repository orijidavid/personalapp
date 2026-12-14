
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import 'package:personalapp/test_page.dart';
import 'buy_items_page.dart';
import 'package:personalapp/services/order_history_store.dart';
import 'package:personalapp/services/wallet_store.dart';

class PaymentMethodPage extends StatefulWidget {
  final List<CartItem> cartItems;

  const PaymentMethodPage({
    super.key,
    required this.cartItems,
  });

  @override
  State<PaymentMethodPage> createState() =>
      _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethodPage> {

  late List<CartItem> cartItems;

  static const double taxRate = 0.08;
  static const double serviceFeeRate = 0.03;

  @override
  void initState() {
    super.initState();
    cartItems = List<CartItem>.from(widget.cartItems);
  }

  // Currency formatting
  String formatAmount(double amount) {
    return NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 2,
    ).format(amount);
  }

  // Subtotal
  int get subTotal {
    return cartItems.fold(
      0,
          (sum, item) => sum + item.totalPrice,
    );
  }

  // Sales tax
  double get salesTax => subTotal * taxRate;

  // Service fee
  double get serviceFee => subTotal * serviceFeeRate;

  // Final total
  double get total => subTotal + salesTax + serviceFee;

  // Remove item
  void removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  // Four-digit PIN entry
  void showPinScreen() {

    final pinController = TextEditingController();

    bool isConfirmed = false;

    final colors = Theme.of(context).colorScheme;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,

      builder: (sheetContext) {

        return StatefulBuilder(
          builder: (context, setSheetState) {

            return AnimatedPadding(
              duration: const Duration(milliseconds: 200),

              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),

              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight:
                  MediaQuery.of(context).size.height * 0.85,
                ),

                child: Material(
                  color: colors.surface,

                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),

                  clipBehavior: Clip.antiAlias,

                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(26),

                    children: [

                      // Small sheet handle
                      Center(
                        child: Container(
                          height: 5,
                          width: 45,
                          decoration: BoxDecoration(
                            color: colors.onSurfaceVariant
                                .withOpacity(0.3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      if (!isConfirmed) ...[

                        // PIN ENTRY SCREEN
                        Center(
                          child: Container(
                            height: 75,
                            width: 75,
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.lock_outline_rounded,
                              size: 35,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          'Enter Purchase PIN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: colors.onSurface,
                          ),
                        ),

                        const SizedBox(height: 9),

                        Text(
                          'Enter your 4-digit PIN to authorize this purchase.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: colors.onSurfaceVariant,
                          ),
                        ),

                        const SizedBox(height: 28),

                        Center(
                          child: SizedBox(
                            width: 240,

                            child: TextField(
                              controller: pinController,
                              keyboardType: TextInputType.number,
                              obscureText: true,
                              obscuringCharacter: '●',
                              maxLength: 4,
                              textAlign: TextAlign.center,

                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(4),
                              ],

                              style: TextStyle(
                                fontSize: 25,
                                letterSpacing: 15,
                                color: colors.onSurface,
                              ),

                              decoration: InputDecoration(
                                counterText: '',
                                hintText: '••••',
                                filled: true,
                                fillColor:
                                colors.surfaceContainerHighest,

                                hintStyle: TextStyle(
                                  color: colors.onSurfaceVariant
                                      .withOpacity(0.5),
                                ),

                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: colors.outlineVariant,
                                  ),
                                ),

                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: colors.primary,
                                    width: 2,
                                  ),
                                ),
                              ),

                              onChanged: (value) {
                                setSheetState(() {});
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // CONFIRM PIN BUTTON
                        SizedBox(
                          height: 52,
                          width: double.infinity,

                          child: ElevatedButton(
                            onPressed: pinController.text.length == 4
                                ? () {

                              FocusScope.of(sheetContext)
                                  .unfocus();

                              final paymentSuccessful =
                              WalletStore.deduct(total);

                              if (!paymentSuccessful) {
                                ScaffoldMessenger.of(this.context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Insufficient wallet balance.',
                                    ),
                                  ),
                                );
                                return;
                              }

                              // Save confirmed order
                              OrderHistoryStore.addOrder(
                                items: cartItems.map((item) {
                                  return OrderLine(
                                    name: item.product.name,
                                    quantity: item.quantity,
                                    lineTotal:
                                    item.totalPrice.toDouble(),
                                  );
                                }).toList(),

                                total: total.toDouble(),
                              );

                              setSheetState(() {
                                isConfirmed = true;
                              });

                            }
                                : null,

                            style: ElevatedButton.styleFrom(
                              backgroundColor: colors.primary,
                              foregroundColor: colors.onPrimary,
                              disabledBackgroundColor:
                              colors.surfaceContainerHighest,
                              disabledForegroundColor:
                              colors.onSurfaceVariant,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),

                            child: const Text(
                              'Confirm PIN',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(sheetContext);
                          },
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),

                      ] else ...[

                        // SUCCESS SCREEN
                        const SizedBox(height: 15),

                        const Center(
                          child: Icon(
                            Icons.check_circle_rounded,
                            color: Colors.green,
                            size: 85,
                          ),
                        ),

                        const SizedBox(height: 22),

                        Text(
                          'Order Confirmed!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: colors.onSurface,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'You have successfully confirmed your order. '
                              'Your order details have been accepted.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: colors.onSurfaceVariant,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // PURCHASE TOTAL
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [

                              Text(
                                'Amount paid',
                                style: TextStyle(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),

                              Text(
                                formatAmount(total),
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: colors.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          height: 52,
                          width: double.infinity,

                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(sheetContext)
                                  .pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const TestPage(),
                                ),
                                    (route) => false,
                              );
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),

                            child: const Text(
                              'Done',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      pinController.dispose();
    });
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
          'Payment Methods',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.fromLTRB(16, 10, 16, 25),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // HEADER
            Text(
              'Confirm Order',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Review your selected items before payment.',
              style: TextStyle(
                fontSize: 13,
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 22),

            // PAYMENT METHOD CARD
            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: isDarkMode
                    ? const Color(0xFF17365D)
                    : const Color(0xFF245A91),
                borderRadius: BorderRadius.circular(18),
              ),

              child: Row(
                children: [

                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),

                  const SizedBox(width: 13),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Payment Source',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Wallet Balance',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.verified_user_outlined,
                    color: Colors.white,
                    size: 23,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ORDER SUMMARY HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  'Order Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                Text(
                  '${cartItems.length} ${cartItems.length == 1 ? 'item' : 'items'}',
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // SELECTED ITEMS
            if (cartItems.isEmpty)

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: colors.surfaceContainer,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: colors.outlineVariant.withOpacity(0.5),
                  ),
                ),

                child: Column(
                  children: [

                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 45,
                      color: colors.onSurfaceVariant,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Your order is empty',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Add some items before proceeding to payment.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )

            else

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                itemCount: cartItems.length,

                separatorBuilder: (context, index) {
                  return const SizedBox(height: 10);
                },

                itemBuilder: (context, index) {

                  final item = cartItems[index];

                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 13,
                    ),

                    decoration: BoxDecoration(
                      color: colors.surfaceContainer,
                      borderRadius: BorderRadius.circular(17),
                      border: Border.all(
                        color: colors.outlineVariant.withOpacity(0.5),
                      ),
                    ),

                    child: Row(
                      children: [

                        // PRODUCT ICON
                        Container(
                          height: 47,
                          width: 47,

                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? const Color(0xFF263D58)
                                : const Color(0xFFEAF2FF),
                            borderRadius: BorderRadius.circular(13),
                          ),

                          child: Icon(
                            item.product.icon,
                            color: isDarkMode
                                ? const Color(0xFF8AB4F8)
                                : const Color(0xFF2467B2),
                            size: 24,
                          ),
                        ),

                        const SizedBox(width: 12),

                        // PRODUCT DETAILS
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Text(
                                item.product.name,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: colors.onSurface,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),

                              const SizedBox(height: 5),

                              Text(
                                '${item.quantity} x ${formatAmount(item.product.price.toDouble())}',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: colors.onSurfaceVariant,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                formatAmount(item.totalPrice.toDouble()),
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: colors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // REMOVE ITEM
                        IconButton(
                          tooltip: 'Remove item',
                          onPressed: () {
                            removeItem(index);
                          },

                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

            const SizedBox(height: 25),

            // PRICE BREAKDOWN CARD
            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: colors.surfaceContainer,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: colors.outlineVariant.withOpacity(0.5),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    'Payment Breakdown',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),

                  const SizedBox(height: 17),

                  buildPriceRow(
                    'Subtotal',
                    formatAmount(subTotal.toDouble()),
                  ),

                  buildPriceRow(
                    'Service Fee (3%)',
                    formatAmount(serviceFee),
                  ),

                  buildPriceRow(
                    'Sales Tax (8%)',
                    formatAmount(salesTax),
                  ),

                  const SizedBox(height: 10),

                  Divider(
                    color: colors.outlineVariant,
                    height: 1,
                  ),

                  const SizedBox(height: 14),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      Text(
                        'Total Amount',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
                        ),
                      ),

                      Flexible(
                        child: Text(
                          formatAmount(total),
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // PAY NOW BUTTON
            SizedBox(
              height: 54,
              width: double.infinity,

              child: ElevatedButton(
                onPressed: cartItems.isEmpty
                    ? null
                    : showPinScreen,

                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  disabledBackgroundColor:
                  colors.surfaceContainerHighest,
                  disabledForegroundColor:
                  colors.onSurfaceVariant,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 19,
                    ),

                    const SizedBox(width: 9),

                    const Text(
                      'Pay Now',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: TextButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },

                icon: const Icon(
                  Icons.arrow_back_rounded,
                  size: 17,
                ),

                label: const Text('Back to Shopping'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // REUSABLE PRICE BREAKDOWN ROW
  Widget buildPriceRow(String title, String amount) {

    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [

          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: colors.onSurfaceVariant,
            ),
          ),

          Text(
            amount,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
