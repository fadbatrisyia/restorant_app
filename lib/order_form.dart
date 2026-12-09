//3
import 'package:flutter/material.dart';
import 'restorant_model.dart';

class OrderForm extends StatefulWidget {

  final Food food;

  const OrderForm({
    super.key,
    required this.food,
  });

  @override
  State<OrderForm> createState() => _OrderFormState();
}

class _OrderFormState extends State<OrderForm> {

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  int quantity = 1;
  String orderType = 'Dine In';

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    double total = widget.food.price * quantity;

    return Scaffold(

      appBar: AppBar(
        title: const Text('Order Form'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: ListView(
            children: [

              Text(
                widget.food.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // CUSTOMER NAME
              TextFormField(
                controller: nameController,

                decoration: const InputDecoration(
                  labelText: 'Customer Name',
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // DROPDOWN
              DropdownButtonFormField<int>(
                initialValue: quantity,

                decoration: const InputDecoration(
                  labelText: 'Quantity',
                  border: OutlineInputBorder(),
                ),

                items: [1, 2, 3, 4, 5].map((number) {
                  return DropdownMenuItem(
                    value: number,
                    child: Text('$number'),
                  );
                }).toList(),

                onChanged: (value) {
                  setState(() {
                    quantity = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              const Text(
                'Order Type',
                style: TextStyle(fontSize: 18),
              ),

              // RADIO BUTTON
              RadioGroup<String>(
                groupValue: orderType,

                onChanged: (value) {
                  setState(() {
                    orderType = value!;
                  });
                },

                child: const Column(
                  children: [
                    RadioListTile<String>(
                      title: Text('Dine In'),
                      value: 'Dine In',
                    ),
                    RadioListTile<String>(
                      title: Text('Takeaway'),
                      value: 'Takeaway',
                    ),
                  ],
                ),
              ),

              const Divider(),

              Text(
                'Total: RM ${total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // SUBMIT ORDER
              ElevatedButton(
                onPressed: () {

                  if (formKey.currentState!.validate()) {

                    final order = Order(
                      foodName: widget.food.name,
                      customerName: nameController.text.trim(),
                      quantity: quantity,
                      orderType: orderType,
                      total: total,
                    );

                    Navigator.pop(context, order);
                  }
                },

                child: const Text('Submit Order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}