import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class ProductJsonScreen extends StatefulWidget {
  const ProductJsonScreen({super.key});

  @override
  State<ProductJsonScreen> createState() => _ProductJsonScreenState();
}

class _ProductJsonScreenState extends State<ProductJsonScreen> {
  List<Map<String, dynamic>> products = [];
  List<Map<String, dynamic>> filteredProducts = [];

  final searchController = TextEditingController();
  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final priceController = TextEditingController();

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<File> getLocalFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/products.json');
  }

  Future<void> loadProducts() async {
    try {
      print("START LOAD");

      final jsonString =
      await rootBundle.loadString('assets/data/products.json');

      print(jsonString);

      final List data = jsonDecode(jsonString);

      products = data.map((e) => Map<String, dynamic>.from(e)).toList();

      filteredProducts = List.from(products);

      setState(() {
        loading = false;
      });

      print("LOAD SUCCESS");
    } catch (e) {
      print("JSON ERROR: $e");

      setState(() {
        loading = false;
      });
    }
  }

  Future<void> saveProducts() async {
    final file = await getLocalFile();
    await file.writeAsString(jsonEncode(products));
  }

  void search(String keyword) {
    setState(() {
      filteredProducts = products.where((product) {
        final name = product['name'].toString().toLowerCase();
        final category = product['category'].toString().toLowerCase();
        final key = keyword.toLowerCase();

        return name.contains(key) || category.contains(key);
      }).toList();
    });
  }

  Future<void> addProduct() async {
    nameController.clear();
    categoryController.clear();
    priceController.clear();

    showProductDialog(
      title: 'Thêm sản phẩm',
      onSave: () async {
        final name = nameController.text.trim();
        final category = categoryController.text.trim();
        final price = int.tryParse(priceController.text.trim()) ?? 0;

        if (name.isEmpty || category.isEmpty || price <= 0) {
          showMessage('Vui lòng nhập đầy đủ thông tin.');
          return;
        }

        final newProduct = {
          'id': DateTime.now().millisecondsSinceEpoch,
          'name': name,
          'category': category,
          'price': price,
        };

        setState(() {
          products.add(newProduct);
          filteredProducts = List.from(products);
          searchController.clear();
        });

        await saveProducts();

        if (!mounted) return;
        Navigator.pop(context);
        showMessage('Đã thêm sản phẩm.');
      },
    );
  }

  Future<void> editProduct(Map<String, dynamic> product) async {
    nameController.text = product['name'].toString();
    categoryController.text = product['category'].toString();
    priceController.text = product['price'].toString();

    showProductDialog(
      title: 'Sửa sản phẩm',
      onSave: () async {
        final name = nameController.text.trim();
        final category = categoryController.text.trim();
        final price = int.tryParse(priceController.text.trim()) ?? 0;

        if (name.isEmpty || category.isEmpty || price <= 0) {
          showMessage('Vui lòng nhập đầy đủ thông tin.');
          return;
        }

        setState(() {
          product['name'] = name;
          product['category'] = category;
          product['price'] = price;
          filteredProducts = List.from(products);
          searchController.clear();
        });

        await saveProducts();

        if (!mounted) return;
        Navigator.pop(context);
        showMessage('Đã cập nhật sản phẩm.');
      },
    );
  }

  Future<void> deleteProduct(Map<String, dynamic> product) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Xóa sản phẩm'),
          content: Text('Bạn có chắc muốn xóa "${product['name']}" không?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Xóa'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    setState(() {
      products.remove(product);
      filteredProducts = List.from(products);
      searchController.clear();
    });

    await saveProducts();
    showMessage('Đã xóa sản phẩm.');
  }

  Future<void> showProductDialog({
    required String title,
    required Future<void> Function() onSave,
  }) async {
    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Tên sản phẩm',
                ),
              ),
              TextField(
                controller: categoryController,
                decoration: const InputDecoration(
                  labelText: 'Danh mục',
                ),
              ),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Giá',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: onSave,
              child: const Text('Lưu'),
            ),
          ],
        );
      },
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  String formatPrice(int price) {
    return '${price.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]}.',
    )}đ';
  }

  @override
  void dispose() {
    searchController.dispose();
    nameController.dispose();
    categoryController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 9 - JSON CRUD'),
        actions: [
          IconButton(
            onPressed: loadProducts,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addProduct,
        child: const Icon(Icons.add),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              onChanged: search,
              decoration: InputDecoration(
                hintText: 'Tìm kiếm theo tên hoặc danh mục...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(
              child: Text('Không có sản phẩm'),
            )
                : ListView.builder(
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        product['id'].toString(),
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                    title: Text(
                      product['name'].toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${product['category']} • ${formatPrice(product['price'])}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => editProduct(product),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => deleteProduct(product),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}