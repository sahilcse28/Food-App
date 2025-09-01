import 'package:flutter/material.dart';
import 'home_screen.dart'; // 👈 to access cartItems
import 'order_screen.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  int calculateTotal() {
    int total = 0;
    for (var item in cartItems) {
      int unitPrice = int.tryParse(item["price"].toString()) ?? 0;
      int qty = int.tryParse(item["quantity"] ?? "1") ?? 1;
      total += unitPrice * qty;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add to Cart"),
      centerTitle: true,
      ),
      body: cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : Column(
        children: [
          // 🛒 Cart Items
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                int unitPrice =
                    int.tryParse(item["price"].toString()) ?? 0;
                int qty =
                    int.tryParse(item["quantity"] ?? "1") ?? 1;
                int totalPrice = unitPrice * qty;

                return Container(
                  margin:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      // 🖼 Food Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          item["image"] ?? "",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),

                      // 🍔 Item details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item["name"] ?? "",
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            const Text("Food Mart",
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 13)),
                            const SizedBox(height: 6),
                            Text("\$$totalPrice.00",
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.green)),

                          ],
                        ),
                      ),

                      // ➕➖ Counter
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove, color: Colors.black),
                              onPressed: () {
                                setState(() {
                                  int currentQty = int.tryParse(cartItems[index]["quantity"] ?? "1") ?? 1;
                                  if (currentQty > 1) {
                                    cartItems[index]["quantity"] = (currentQty - 1).toString();
                                  } else {
                                    cartItems.removeAt(index);
                                  }
                                });
                              },

                            ),
                            Text(qty.toString(),
                                style: const TextStyle(fontSize: 16)),
                            IconButton(
                              icon: const Icon(Icons.add, color: Colors.black),
                              onPressed: () {
                                setState(() {
                                  int currentQty = int.tryParse(cartItems[index]["quantity"] ?? "1") ?? 1;
                                  cartItems[index]["quantity"] = (currentQty + 1).toString();
                                });
                              },
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // 📌 Bottom Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Selected Food",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),

                // Selected items
                ...cartItems.map((item) {
                  int unitPrice =
                      int.tryParse(item["price"].toString()) ?? 0;
                  int qty =
                      int.tryParse(item["quantity"] ?? "1") ?? 1;
                  int totalPrice = unitPrice * qty;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item["name"] ?? "",
                            style: const TextStyle(fontSize: 15)),
                        Text("\$$totalPrice.00",
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.green)),
                      ],
                    ),
                  );
                }),

                const Divider(thickness: 1),

                // Total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Text("\$${calculateTotal()}.00",
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),

                const SizedBox(height: 12),

                // Order Now button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      // optional: clear cart after placing order
                      cartItems.clear();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const OrderScreen()),
                      );
                    },

                    child: const Text("Order Now",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
