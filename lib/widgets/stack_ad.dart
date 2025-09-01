import 'package:flutter/material.dart';

class StackAd extends StatelessWidget {
  const StackAd({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background container
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.green.shade200,
          ),
        ),

        // Image
        Positioned(top: 10,child: Image.asset("assets/pizza.png")),

        // Title
        Positioned(
          top: 40,
          left: 200,
          child: Text(
            "GOOD DEALS TODAY",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),

        // Subtitle
        Positioned(
          top: 65,
          left: 200,
          child: Text(
            "Get up to 15%\nDiscount.",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),

        // Button
        Positioned(
          top: 120,
          left: 190,
          child: Container(
            height: 30,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.green.shade800,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(
              "Order Now",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
