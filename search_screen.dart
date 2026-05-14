import 'package:flutter/material.dart';
import 'product_model.dart';
import 'product_service.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Product> _results = [];

  void _searchProducts(String query) {
    final products = ProductService.getProducts();
    setState(() {
      _results = products
          .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Products")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration:  InputDecoration(
                hintText: "Search",
                border: OutlineInputBorder(
                  borderRadius:BorderRadius.circular(20),
                ),
                // make the field shorter by controlling width
    constraints: const BoxConstraints(maxWidth: 250), // adjust as you like
    suffixIcon: IconButton(
      icon: const Icon(Icons.clear),
      onPressed: () {
        _controller.clear();
        _searchProducts(""); // reset results when cleared
      },
    ),
              ),
              onChanged: _searchProducts,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _results.isEmpty
                  ? const Center(child: Text("No products found"))
                  : ListView.builder(
                      itemCount: _results.length,
                      itemBuilder: (context, index) {
                        final product = _results[index];
                        return Card(
                          child: ListTile(
                            leading: Image.network(
                              product.image,
                              width: 60,
                              fit: BoxFit.cover,
                            ),
                            title: Text(product.name),
                            subtitle: Text(product.price),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DetailScreen(product: product),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}





  