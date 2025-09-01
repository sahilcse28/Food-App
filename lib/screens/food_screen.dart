import 'package:flutter/material.dart';
import 'package:food_app/screens/add_screen.dart';
import 'package:food_app/screens/home_screen.dart';
import 'package:food_app/screens/order_screen.dart';


class FoodScreen extends StatefulWidget {
  final Map<String, String> foodItem; // 👈 Accept food item details

  const FoodScreen({super.key, required this.foodItem});

  @override
  State<FoodScreen> createState() => _FoodScreenState();
}

class _FoodScreenState extends State<FoodScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    double basePrice = double.tryParse(widget.foodItem["price"] ?? "0") ?? 0;
    double totalPrice = basePrice * quantity;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Details"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Food Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.foodItem["image"] ?? "",
                height: 200,
                width: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // Quantity Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (quantity > 1) {
                      setState(() {
                        quantity--;
                      });
                    }
                  },
                  icon: const Icon(Icons.remove_circle, color: Colors.red, size: 32),
                ),
                Text(
                  quantity.toString(),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: const Icon(Icons.add_circle, color: Colors.green, size: 32),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Name + Price
            Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Text(
                  widget.foodItem["name"] ?? "",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  "₹${totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Extra info (Calories, time)
             Row(
               mainAxisAlignment: MainAxisAlignment.start,
               children: [
                 Text(
                  "49 Calories\n20-30 min",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                             ),
               ],
             ),
            const SizedBox(height: 20),

            // Details
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Best specific burger recipe is the delicious evening snack during the winters and monsoons.",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const Spacer(),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      int index = cartItems.indexWhere(
                            (cartItem) => cartItem["name"] == widget.foodItem["name"],
                      );

                      if (index != -1) {
                        cartItems[index]["quantity"] =
                            ((int.tryParse(cartItems[index]["quantity"] ?? "1") ?? 1) + quantity).toString();
                      } else {
                        cartItems.add({
                          "name": widget.foodItem["name"] ?? "",
                          "image": widget.foodItem["image"] ?? "",
                          "price": widget.foodItem["price"] ?? "0",
                          "quantity": quantity.toString(),
                        });
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${widget.foodItem["name"]} added to cart"),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
    cartItems.clear(); // optional: empty cart after placing order
    Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const OrderScreen()),
    );
  },
                    child: Text(
                      "Place order",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
