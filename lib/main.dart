import 'package:flutter/material.dart';
import 'restorant_model.dart';
import 'restorant_details.dart';
import 'my_order.dart';
import 'add_food.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
  ));
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int selectedIndex = 0;

  List<Food> foods = [
    Food(
      name: 'Nasi Lemak',
      price: 5.00,
      description: 'Delicious nasi lemak with sambal.',
    ),
    Food(
      name: 'Chicken Rice',
      price: 7.00,
      description: 'Rice served with chicken.',
    ),
    Food(
      name: 'Fried Rice',
      price: 6.00,
      description: 'Delicious homemade fried rice.',
    ),
  ];

  List<Order> orders = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text(
          selectedIndex == 0 ? 'Food Menu' : 'My Orders',
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: selectedIndex == 0
          ? ListView.builder(
        itemCount: foods.length,

        itemBuilder: (context, index) {
          final food = foods[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.restaurant),
              title: Text(food.name),
              subtitle: Text(
                'RM ${food.price.toStringAsFixed(2)}',
              ),
              trailing: const Icon(Icons.chevron_right),

              onTap: () async {
                final order = await Navigator.push<Order>(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FoodDetails(food: food),
                  ),
                );

                if (order != null && mounted) {
                  setState(() {
                    orders.add(order);
                    selectedIndex = 1;
                  });
                }
              },
            ),
          );
        },
      )
          : MyOrders(orders: orders),

      // add button
      floatingActionButton: selectedIndex == 0
          ? FloatingActionButton(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,

        onPressed: () async {
          final newFood = await Navigator.push<Food>(
            context,
            MaterialPageRoute(
              builder: (context) => const AddFood(),
            ),
          );

          if (newFood != null && mounted) {
            setState(() {
              foods.add(newFood);
            });
          }
        },

        child: const Icon(Icons.add),
      )
          : null,


      //button navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.teal,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Orders',
          ),
        ],
      ),
    );
  }
}