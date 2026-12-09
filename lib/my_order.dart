import 'package:flutter/material.dart';
import 'restorant_model.dart';

class MyOrders extends StatefulWidget {

  final List<Order> orders;

  const MyOrders({
    super.key,
    required this.orders,
  });

  @override
  State<MyOrders> createState() => _MyOrdersState();
}

class _MyOrdersState extends State<MyOrders> {

  @override
  Widget build(BuildContext context) {

    if (widget.orders.isEmpty) {
      return const Center(
        child: Text('No orders yet'),
      );
    }

    return ListView.builder(

      itemCount: widget.orders.length,

      itemBuilder: (context, index) {

        final order = widget.orders[index];

        return Card(
          margin: const EdgeInsets.all(10),

          child: ListTile(

            title: Text(order.foodName),

            subtitle: Text(
              'Customer: ${order.customerName}\n'
                  'Quantity: ${order.quantity}\n'
                  'Type: ${order.orderType}\n'
                  'Total: RM ${order.total.toStringAsFixed(2)}',
            ),

            trailing: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),

              onPressed: () {
                setState(() {
                  widget.orders.removeAt(index);
                });
              },
            ),
          ),
        );
      },
    );
  }
}