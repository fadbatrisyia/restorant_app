//2
import 'package:flutter/material.dart';
import 'restorant_model.dart';
import 'order_form.dart';

class FoodDetails extends StatelessWidget {

  final Food food;

  const FoodDetails({
    super.key,
    required this.food,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text('Food Details'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [

            const Icon(
              Icons.restaurant,
              size: 120,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            Text(
              food.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              'RM ${food.price.toStringAsFixed(2)}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            Text(
              food.description,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {

                final order = await Navigator.push<Order>(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        OrderForm(food: food),
                  ),
                );

                if (order != null && context.mounted) {
                  Navigator.pop(context, order);
                }
              },

              child: const Text('Order Now'),
            ),
          ],
        ),
      ),
    );
  }
}