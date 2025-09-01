import 'package:flutter/material.dart';
import 'package:food_app/screens/search_screen.dart';
import 'package:food_app/screens/add_screen.dart'; // Cart Page
import 'package:food_app/widgets/stack_ad.dart';
import 'package:food_app/screens/food_screen.dart'; // 👈 Navigate here

// Global cart items (temporary storage)
List<Map<String, String>> cartItems = [];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<String> categories = ["burger", "pizza", "pasta", "chicken", "sandwich"];

  Map<String, List<Map<String, String>>> categoryItems = {
    "burger": [
      {"name": "Cheese Burger", "image": "assets/burger2.png", "price": "120"},
      {"name": "Veg Burger", "image": "assets/burger3.png", "price": "90"},
      {"name": "Chicken Burger", "image": "assets/burger3.png", "price": "150"},
    ],
    "pizza": [
      {"name": "Margherita Pizza", "image": "assets/pizza.png", "price": "200"},
      {"name": "Pepperoni Pizza", "image": "assets/pizza2.png", "price": "250"},
      {"name": "Veggie Delight Pizza", "image": "assets/pizza3.png", "price": "220"},
    ],
    "pasta": [
      {"name": "White Sauce Pasta", "image": "assets/pasta1.png", "price": "180"},
      {"name": "Red Sauce Pasta", "image": "assets/pasta2.png", "price": "170"},
    ],
    "chicken": [
      {"name": "Grilled Chicken", "image": "assets/chicken1.png", "price": "300"},
      {"name": "Fried Chicken", "image": "assets/chicken2.png", "price": "280"},
    ],
    "sandwich": [
      {"name": "Club Sandwich", "image": "assets/sandwich1.png", "price": "140"},
      {"name": "Veg Sandwich", "image": "assets/sandwich2.png", "price": "100"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    String currentCategory = categories[selectedIndex];
    List<Map<String, String>> itemsToShow = categoryItems[currentCategory] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Location", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 3),
            Text("Vadodara", style: Theme.of(context).textTheme.bodyLarge),
          ],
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
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
        child: ListView(
          children: [
            // Fake search bar → Search Page
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SearchScreen(categoryItems: categoryItems),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Text(
                      "Search food and restaurant",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            const StackAd(),
            const SizedBox(height: 20),

            Text("Categories", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),

            // Categories List
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      height: 50,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: selectedIndex == index
                            ? Colors.green
                            : Colors.white,
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          fontSize: 16,
                          color: selectedIndex == index
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            Text(
              "$currentCategory Items",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),

            // Show items dynamically
            Column(
              children: itemsToShow.map((item) {
                return InkWell(
                  onTap: () {
                    // 👇 Navigate to FoodScreen with item details
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FoodScreen(foodItem: item),
                      ),
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              item["image"] ?? "",
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item["name"] ?? "",
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 5),
                                Text("₹${item["price"] ?? "100"}",
                                    style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.green,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),

                          const Icon(Icons.arrow_forward_ios,
                              size: 18, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
