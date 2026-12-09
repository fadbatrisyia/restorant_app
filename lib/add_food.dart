import 'package:flutter/material.dart';
import 'restorant_model.dart';

class AddFood extends StatefulWidget {
  const AddFood({super.key});

  @override
  State<AddFood> createState() => _AddFoodState();
}

class _AddFoodState extends State<AddFood> {

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text('Add Food'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: ListView(
            children: [

              // FOOD NAME
              TextFormField(
                controller: nameController,

                decoration: const InputDecoration(
                  labelText: 'Food Name',
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter food name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // PRICE
              TextFormField(
                controller: priceController,

                keyboardType:
                const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Price (RM)',
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  final price = double.tryParse(value ?? '');

                  if (price == null ||
                      !price.isFinite ||
                      price <= 0) {
                    return 'Please enter a valid price';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // DESCRIPTION
              TextFormField(
                controller: descriptionController,

                maxLines: 3,

                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // ADD BUTTON
              ElevatedButton(
                onPressed: () {

                  if (formKey.currentState!.validate()) {

                    final food = Food(
                      name: nameController.text.trim(),
                      price: double.parse(priceController.text),
                      description: descriptionController.text.trim(),
                    );

                    Navigator.pop(context, food);
                  }
                },

                child: const Text('Add Food'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}