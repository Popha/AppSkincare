import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';
import 'product_model.dart';
import 'product_service.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    final products = ProductService.getProducts();
    final themeProvider = Provider.of<ThemeProvider>(context);

    // Filter products by category
    final filteredProducts = selectedCategory == "All"
        ? products
        : products.where((p) => p.category == selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Skincare Products"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.pushNamed(context, '/search');
            },
          ),
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
          child:ListView(
              scrollDirection: Axis.horizontal,
              shrinkWrap:true,//ensures horizontal swipe gestures are recognized.
              physics:const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              
                children: [
                  _buildCategoryButton("All"),
                  _buildCategoryButton("Cleanser"),
                  _buildCategoryButton("Sunscreen"),
                  _buildCategoryButton("Mask"),
                  _buildCategoryButton("Eye Cream"),
                  _buildCategoryButton("Moisturizer"),
                  _buildCategoryButton("Cleansing Oil"),
                  _buildCategoryButton("Peel"),
                  _buildCategoryButton("Toner"),
                  _buildCategoryButton("Serum"),
                  _buildCategoryButton("Lip Care"),
                ],
              
            ),
          ),
          const Divider(height: 1),
          // Product grid
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = 2;
                if (constraints.maxWidth > 600) crossAxisCount = 3;
                if (constraints.maxWidth > 900) crossAxisCount = 4;

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 1/ 1, 
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailScreen(product: product),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(color: Colors.grey, width: 0.5),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          mainAxisSize: MainAxisSize.min, 
                          children: [
                            Image.network(
                              product.image,
                              fit: BoxFit.contain, 
                              width:double.infinity,
                              height: 120,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.broken_image, size: 80);
                              },
                            ),
                            const SizedBox(height: 8),
                            Flexible(
                              child: Text(
                                product.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(product.price),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for category buttons
  Widget _buildCategoryButton(String category) {
    final isSelected = selectedCategory == category;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(category),
        selected: isSelected,
        selectedColor: Colors.blue.shade200, 
        onSelected: (_) {
          setState(() {
            selectedCategory = category;
          });
        },
      ),
    );
  }
}
