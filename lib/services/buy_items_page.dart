
import 'package:flutter/material.dart';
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

  // Check if product is already in cart
  CartItem? findCartItem(ShopItem product) {
    for (var item in cart) {
      if (item.product.name == product.name) {
        return item;
      }
    }
    return null;
  }

  // Add product to cart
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

  // Remove one quantity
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

  // Confirm order and transfer cart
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

    return Scaffold(
      appBar: AppBar(
        title: const Text("Buy Items"),
        centerTitle: true,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Center(
              child: Badge(
                label: Text("$cartCount"),
                isLabelVisible: cartCount > 0,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Available Items",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Product catalogue
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: products.length,

              itemBuilder: (context, index) {

                final product = products[index];
                final cartItem = findCartItem(product);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),

                  child: Padding(
                    padding: const EdgeInsets.all(12),

                    child: Row(
                      children: [

                        Icon(
                          product.icon,
                          size: 35,
                          color: Colors.blue,
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              Text(
                                product.description,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "₦${product.price}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Add/remove controls
                        if (cartItem == null)

                          ElevatedButton(
                            onPressed: () {
                              addToCart(product);
                            },
                            child: const Text("Add"),
                          )

                        else

                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [

                              IconButton(
                                onPressed: () {
                                  decreaseQuantity(product);
                                },
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                ),
                              ),

                              Text(
                                "${cartItem.quantity}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  addToCart(product);
                                },
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            const Divider(),

            // Cart section
            const Text(
              "Shopping Cart",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (cart.isEmpty)

              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    "Your cart is currently empty.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )

            else

              ...cart.map((item) {

                return ListTile(
                  contentPadding: EdgeInsets.zero,

                  title: Text(item.product.name),

                  subtitle: Text(
                    "${item.quantity} x ₦${item.product.price}",
                  ),

                  trailing: Text(
                    "₦${item.totalPrice}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }),

            const Divider(),

            // Cart total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                const Text(
                  "Cart Total",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "₦$cartTotal",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Confirm order
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: cart.isEmpty ? null : confirmOrder,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),

                child: Text(
                  "Confirm Order ($cartCount items)",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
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
