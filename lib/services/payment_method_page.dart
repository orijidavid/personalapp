import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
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

  // Original fee rates
  static const double taxRate = 0.08;
  static const double serviceFeeRate = 0.03;

  @override
  void initState() {
    super.initState();

    // Create a separate cart list for this screen
    cartItems = List<CartItem>.from(widget.cartItems);
  }

  // Calculate subtotal
  int get subTotal {
    return cartItems.fold(
      0,
          (sum, item) => sum + item.totalPrice,
    );
  }

  // Calculate sales tax
  double get salesTax {
    return subTotal * taxRate;
  }

  // Calculate service fee
  double get serviceFee {
    return subTotal * serviceFeeRate;
  }

  // Calculate final total
  double get total {
    return subTotal + salesTax + serviceFee;
  }

  // Remove item from cart
  void removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  // Four-digit PIN entry



  void showPinScreen() {

    final pinController = TextEditingController();

    bool isConfirmed = false;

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
                  maxHeight: MediaQuery.of(context).size.height * 0.85,
                ),

                child: Material(
                  color: Colors.white,

                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),

                  clipBehavior: Clip.antiAlias,

                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(25),

                    children: [

                      if (!isConfirmed) ...[

                        // PIN ENTRY SCREEN

                        const Icon(
                          Icons.lock_outline,
                          size: 45,
                          color: Colors.blue,
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "Enter Purchase PIN",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "Enter your 4-digit PIN to authorize this purchase.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 25),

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

                              style: const TextStyle(
                                fontSize: 25,
                                letterSpacing: 15,
                              ),

                              decoration: InputDecoration(
                                counterText: "",
                                hintText: "••••",

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                    color: Colors.blue,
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

                        SizedBox(
                          height: 50,
                          width: double.infinity,

                          child: ElevatedButton(
                            onPressed: pinController.text.length == 4
                                ? () {

                              FocusScope.of(sheetContext).unfocus();

                              final paymentSuccessful = WalletStore.deduct(total);

                              if (!paymentSuccessful) {
                                ScaffoldMessenger.of(this.context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Insufficient wallet balance.'),
                                  ),
                                );
                                return;
                              }
                              // Save confirmed order to history
                              OrderHistoryStore.addOrder(
                                items: cartItems.map((item) {
                                  return OrderLine(
                                    name: item.product.name,
                                    quantity: item.quantity,
                                    lineTotal: item.totalPrice.toDouble(),
                                  );
                                }).toList(),

                                total: total.toDouble(),
                              );

                              // Display the success screen
                              setSheetState(() {
                                isConfirmed = true;
                              });

                            }
                                : null,

                            child: const Text("Confirm PIN"),
                          ),
                        ),

                        const SizedBox(height: 10),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(sheetContext);
                          },

                          child: const Text("Cancel"),
                        ),

                      ] else ...[

                        // SUCCESS SCREEN

                        const SizedBox(height: 15),

                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 85,
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Order Confirmed!",
                          textAlign: TextAlign.center,

                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "You have successfully confirmed your order. "
                              "Your order details have been accepted.",

                          textAlign: TextAlign.center,

                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          height: 50,
                          width: double.infinity,

                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(sheetContext).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => const TestPage(),
                                ),
                                    (route) => false,
                              );
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                            ),

                            child: const Text(
                              "Done",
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

    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment Methods"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header
            const Text(
              "Confirm Order",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Review your selected items before payment.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 20),

            const Divider(),

            // Selected items
            const Text(
              "Order Summary",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            if (cartItems.isEmpty)

              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text(
                    "Your order is empty.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )

            else

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                itemCount: cartItems.length,

                separatorBuilder: (context, index) {
                  return const SizedBox(height: 12);
                },

                itemBuilder: (context, index) {

                  final item = cartItems[index];

                  return Row(
                    children: [

                      // Product icon
                      Container(
                        height: 45,
                        width: 45,

                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Icon(
                          item.product.icon,
                          color: Colors.blue,
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Product details
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [

                            Text(
                              item.product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),

                            Text(
                              "${item.quantity} x "
                                  "₦${item.product.price}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Price
                      Text(
                        "₦${item.totalPrice}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),

                      // Remove item
                      IconButton(
                        onPressed: () {
                          removeItem(index);
                        },

                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  );
                },
              ),

            const SizedBox(height: 15),

            const Divider(),

            // Price breakdown
            buildPriceRow(
              "Subtotal",
              "₦$subTotal",
            ),

            buildPriceRow(
              "Service Fee (3%)",
              "₦${serviceFee.toStringAsFixed(2)}",
            ),

            buildPriceRow(
              "Sales Tax (8%)",
              "₦${salesTax.toStringAsFixed(2)}",
            ),

            const Divider(),

            // Final total
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    "Total",
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "₦${total.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Payment button
            SizedBox(
              height: 50,
              width: double.infinity,

              child: ElevatedButton(
                onPressed: cartItems.isEmpty
                    ? null
                    : showPinScreen,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),

                child: const Text(
                  "Pay Now",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Back to Shopping"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable price breakdown row
  Widget buildPriceRow(String title, String amount) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),

          Text(
            amount,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
