import 'package:flutter/material.dart';
import 'product_model.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product.image,
              height:250,
              fit:BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.broken_image, size:120);
              },
            ),
            const SizedBox(height: 16),
            Text(
              product.name,
              style:const TextStyle(
                fontSize:24,
                fontWeight:FontWeight.bold,
              ),
            ),
            Text(
              product.price, 
              style: const TextStyle(
                fontSize:18, 
                color:Colors.grey,
                ),
                ),
            const SizedBox(height: 16),
            Text(
              product.description,
              textAlign:TextAlign.center,
              style: const TextStyle(fontSize:16),
              ),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Add to Cart"),
            ),
          ],
        ),
      ),
    );
  }
}
