
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'payment_method_page.dart';

// Product model
class ShopItem {
  final String name;
  final String description;
  final int price;
  final IconData icon;

  const ShopItem({
    required this.name,
    required this.description,
    required this.price,
    required this.icon,
  });
}

// Cart item model
class CartItem {
  final ShopItem product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  int get totalPrice => product.price * quantity;
}

class BuyItemsPage extends StatefulWidget {
  const BuyItemsPage({super.key});

  @override
  State<BuyItemsPage> createState() => _BuyItemsPageState();
}

class _BuyItemsPageState extends State<BuyItemsPage> {

  final NumberFormat currencyFormat =
  NumberFormat.currency(
    locale: 'en_NG',
    symbol: '₦',
    decimalDigits: 2,
  );

  // Sample products
  final List<ShopItem> products = const [
    ShopItem(
      name: "50 Jewels",
      description: "Game currency",
      price: 5000,
      icon: Icons.diamond_outlined,
    ),
    ShopItem(
      name: "Credit Subscription",
      description: "Monthly subscription",
      price: 850,
      icon: Icons.wallet_outlined,
    ),
    ShopItem(
      name: "Wallpaper",
      description: "Premium wallpaper",
      price: 750,
      icon: Icons.wallpaper_outlined,
    ),
    ShopItem(
      name: "Premium Package",
      description: "Exclusive digital package",
      price: 2500,
      icon: Icons.card_giftcard,
    ),
  ];

  // Shopping cart
  final List<CartItem> cart = [];

  int get cartCount {
    return cart.fold(0, (sum, item) => sum + item.quantity);
  }

  int get cartTotal {
    return cart.fold(0, (sum, item) => sum + item.totalPrice);
  }

  // Find existing cart item
  CartItem? findCartItem(ShopItem product) {
    for (var item in cart) {
      if (item.product.name == product.name) {
        return item;
      }
    }
    return null;
  }

  // Add product
  void addToCart(ShopItem product) {
    setState(() {
      final existingItem = findCartItem(product);

      if (existingItem != null) {
        existingItem.quantity++;
      } else {
        cart.add(CartItem(product: product));
      }
    });
  }

  // Decrease quantity
  void decreaseQuantity(ShopItem product) {
    setState(() {
      final item = findCartItem(product);

      if (item != null) {
        if (item.quantity > 1) {
          item.quantity--;
        } else {
          cart.remove(item);
        }
      }
    });
  }

  // Remove item completely
  void removeFromCart(CartItem item) {
    setState(() {
      cart.remove(item);
    });
  }

  // Confirm order
  void confirmOrder() {
    if (cart.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentMethodPage(
          cartItems: cart.map((item) {
            return CartItem(
              product: item.product,
              quantity: item.quantity,
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDarkMode =
        Theme.of(context).brightness == Brightness.dark;

    final Color cardColor = colors.surface;
    final Color mutedColor = colors.onSurfaceVariant;
    final Color primaryColor = colors.primary;

    return Scaffold(
      backgroundColor: colors.surface,

      appBar: AppBar(
        title: const Text(
          'Buy Items',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Center(
              child: Badge(
                label: Text('$cartCount'),
                isLabelVisible: cartCount > 0,
                backgroundColor: primaryColor,
                child: Icon(
                  Icons.shopping_cart_outlined,
                  color: colors.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // PAGE INTRODUCTION
            Text(
              'Available Items',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Browse and select items you would like to purchase.',
              style: TextStyle(
                fontSize: 13,
                color: mutedColor,
              ),
            ),

            const SizedBox(height: 20),

            // PRODUCT CATALOGUE
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: products.length,

              itemBuilder: (context, index) {
                final product = products[index];
                final cartItem = findCartItem(product);

                return Container(
                  margin: const EdgeInsets.only(bottom: 13),
                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(
                      color: colors.outlineVariant.withOpacity(0.4),
                    ),
                  ),

                  child: Row(
                    children: [

                      // PRODUCT ICON
                      Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: Icon(
                          product.icon,
                          color: primaryColor,
                          size: 28,
                        ),
                      ),

                      const SizedBox(width: 13),

                      // PRODUCT DETAILS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              product.name,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: colors.onSurface,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              product.description,
                              style: TextStyle(
                                fontSize: 12,
                                color: mutedColor,
                              ),
                            ),

                            const SizedBox(height: 7),

                            Text(
                              currencyFormat.format(product.price),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 6),

                      // ADD / QUANTITY CONTROLS
                      if (cartItem == null)

                        SizedBox(
                          height: 36,

                          child: ElevatedButton(
                            onPressed: () => addToCart(product),
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Add'),
                          ),
                        )

                      else

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                decreaseQuantity(product);
                              },
                              icon: Icon(
                                Icons.remove_circle_outline,
                                color: mutedColor,
                                size: 21,
                              ),
                            ),

                            Text(
                              '${cartItem.quantity}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: colors.onSurface,
                              ),
                            ),

                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                addToCart(product);
                              },
                              icon: Icon(
                                Icons.add_circle_outline,
                                color: primaryColor,
                                size: 21,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            // SHOPPING CART HEADING
            Row(
              children: [

                Icon(
                  Icons.shopping_bag_outlined,
                  color: primaryColor,
                  size: 23,
                ),

                const SizedBox(width: 9),

                Text(
                  'Shopping Cart',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                const Spacer(),

                Text(
                  '$cartCount items',
                  style: TextStyle(
                    fontSize: 12,
                    color: mutedColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // CART CONTENT
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: colors.outlineVariant.withOpacity(0.4),
                ),
              ),

              child: Column(
                children: [

                  if (cart.isEmpty)

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Column(
                        children: [

                          Icon(
                            Icons.shopping_cart_outlined,
                            size: 38,
                            color: mutedColor.withOpacity(0.7),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            'Your cart is currently empty.',
                            style: TextStyle(
                              color: mutedColor,
                              fontSize: 13,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            'Add an item to get started.',
                            style: TextStyle(
                              color: mutedColor.withOpacity(0.8),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    )

                  else ...[

                    ...cart.map((item) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),

                        child: Row(
                          children: [

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    item.product.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: colors.onSurface,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    '${item.quantity} × '
                                        '${currencyFormat.format(item.product.price)}',
                                    style: TextStyle(
                                      color: mutedColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Text(
                              currencyFormat.format(item.totalPrice),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: colors.onSurface,
                                fontSize: 13,
                              ),
                            ),

                            const SizedBox(width: 5),

                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => removeFromCart(item),
                              icon: Icon(
                                Icons.delete_outline,
                                color: colors.error,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    Divider(
                      color: colors.outlineVariant,
                      height: 20,
                    ),

                    // CART TOTAL
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Text(
                          'Cart Total',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: colors.onSurface,
                          ),
                        ),

                        Text(
                          currencyFormat.format(cartTotal),
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 22),

            // CONFIRM ORDER BUTTON
            SizedBox(
              width: double.infinity,
              height: 53,

              child: ElevatedButton(
                onPressed: cart.isEmpty ? null : confirmOrder,

                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor:
                  isDarkMode
                      ? Colors.grey.shade800
                      : Colors.grey.shade300,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    const Icon(
                      Icons.lock_outline,
                      size: 18,
                    ),

                    const SizedBox(width: 9),

                    Text(
                      cart.isEmpty
                          ? 'Add Items to Continue'
                          : 'Confirm Order ($cartCount items)',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
