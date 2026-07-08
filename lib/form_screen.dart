import 'package:flutter/material.dart';

// 1. We create the Order class to hold our saved form data
class Order {
  String item = '';
  int quantity = 0;
}

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  // 2. We create the GlobalKey to identify and control the Form
  final GlobalKey<FormState> _formStateKey = GlobalKey<FormState>();
  
  // 3. We initialize our Order object
  final Order _order = Order();

  // 4. Modern Null-Safe Validator for the Item string
  String? _validateItemRequired(String? value) {
    return value == null || value.isEmpty ? 'Item Required' : null;
  }

  // 5. Modern Null-Safe Validator for the Quantity integer
  String? _validateItemCount(String? value) {
    // Check if value is not null and convert to integer safely
    int valueAsInteger = value == null || value.isEmpty ? 0 : int.tryParse(value) ?? 0;
    return valueAsInteger == 0 ? 'At least one Item is Required' : null;
  }

  // 6. The submit function that checks validation before saving
  void _submitOrder() {
    if (_formStateKey.currentState != null && _formStateKey.currentState!.validate()) {
      // If validation passes, we save the form fields into our _order object
      _formStateKey.currentState!.save();
      print('Order Item: ${_order.item}');
      print('Order Quantity: ${_order.quantity}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Validation'),
        backgroundColor: Colors.lightGreen,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 7. The Form widget wrapping our input fields
            Form(
              key: _formStateKey,
              autovalidateMode: AutovalidateMode.always, // Modern replacement for autovalidate: true
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // 8 & 9 & 10. The Item TextField
                    TextFormField(
                      decoration: const InputDecoration(
                        hintText: 'Espresso',
                        labelText: 'Item',
                      ),
                      validator: (value) => _validateItemRequired(value),
                      onSaved: (value) => _order.item = value ?? '',
                    ),
                    // The Quantity TextField
                    TextFormField(
                      decoration: const InputDecoration(
                        hintText: '3',
                        labelText: 'Quantity',
                      ),
                      validator: (value) => _validateItemCount(value),
                      onSaved: (value) => _order.quantity = int.tryParse(value ?? '') ?? 0,
                    ),
                    // 11. The Save Button
                    const Divider(height: 32.0),
                    ElevatedButton( // Modern replacement for RaisedButton
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                      ),
                      onPressed: () => _submitOrder(),
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}