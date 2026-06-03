import 'package:flutter/material.dart';

class CommonFixesDemo extends StatefulWidget {
  const CommonFixesDemo({super.key});

  @override
  State<CommonFixesDemo> createState() => _CommonFixesDemoState();
}

class _CommonFixesDemoState extends State<CommonFixesDemo> {
  int quantity = 1;
  DateTime? selectedDate;

  Future<void> _pickDate() async {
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
    final cartItems = [
      'Teddy Bear',
      'Toy Car',
      'Puzzle Box',
      'Robot Toy',
      'Building Blocks',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5 - Common UI Fixes'),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _chip('Overflow fixed'),
                _chip('SingleChildScrollView'),
                _chip('Small screen safe'),
                _chip('Responsive UI'),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text('Quantity State Update'),
                subtitle: Text('Quantity: $quantity'),
                trailing: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.date_range),
                title: const Text('Delivery Date'),
                subtitle: Text(
                  selectedDate == null
                      ? 'No date selected'
                      : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                ),
                trailing: ElevatedButton(
                  onPressed: _pickDate,
                  child: const Text('Pick'),
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Cart Items - ListView inside Column fixed by Expanded',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.toys),
                    title: Text(cartItems[index]),
                    subtitle: const Text('Common UI fix example'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(text),
      ),
    );
  }
}