import 'package:flutter/material.dart';

class InputControlsDemo extends StatefulWidget {
  const InputControlsDemo({super.key});

  @override
  State<InputControlsDemo> createState() => _InputControlsDemoState();
}

class _InputControlsDemoState extends State<InputControlsDemo> {
  double price = 50;
  bool giftWrap = false;
  String paymentMethod = 'COD';
  DateTime? selectedDate;

  Future<void> _pickDate() async {
    // Exercise 2: DatePicker called from a valid BuildContext
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Exercise 2: Slider, Switch, RadioListTile, DatePicker
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 2 - Input Widgets'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Filter & Checkout Controls',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Text(
            'Maximum Price: \$${price.toStringAsFixed(0)}',
            style: const TextStyle(fontSize: 18),
          ),

          Slider(
            value: price,
            min: 10,
            max: 200,
            divisions: 19,
            label: '\$${price.toStringAsFixed(0)}',
            onChanged: (value) {
              setState(() {
                price = value;
              });
            },
          ),

          const Divider(),

          SwitchListTile(
            title: const Text('Gift Wrap'),
            subtitle: const Text('Add colorful gift wrapping'),
            value: giftWrap,
            onChanged: (value) {
              setState(() {
                giftWrap = value;
              });
            },
          ),

          const Divider(),

          const Text(
            'Payment Method',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          RadioListTile<String>(
            title: const Text('Cash On Delivery'),
            value: 'COD',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(() {
                paymentMethod = value!;
              });
            },
          ),

          RadioListTile<String>(
            title: const Text('Bank Transfer'),
            value: 'Bank',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(() {
                paymentMethod = value!;
              });
            },
          ),

          RadioListTile<String>(
            title: const Text('E-Wallet'),
            value: 'Wallet',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(() {
                paymentMethod = value!;
              });
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: const Text('Delivery Date'),
            subtitle: Text(
              selectedDate == null
                  ? 'No date selected'
                  : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
            ),
            trailing: ElevatedButton(
              onPressed: _pickDate,
              child: const Text('Pick Date'),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Summary:\n'
                    'Max Price: \$${price.toStringAsFixed(0)}\n'
                    'Gift Wrap: ${giftWrap ? "Yes" : "No"}\n'
                    'Payment: $paymentMethod',
              ),
            ),
          ),
        ],
      ),
    );
  }
}