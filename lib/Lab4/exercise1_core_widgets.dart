import 'package:flutter/material.dart';

class CoreWidgetsDemo extends StatelessWidget {
  const CoreWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 1'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'MyKingdom',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Icon(
              Icons.toys,
              size: 80,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            Image.network(
              'https://picsum.photos/300',
              height: 200,
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,
              child: const ListTile(
                leading: Icon(Icons.shopping_cart),
                title: Text('Toy Car'),
                subtitle: Text('\$15'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
          ],
        ),
      ),
    );
  }
}