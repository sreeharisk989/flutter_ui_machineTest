import 'package:flutter/material.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
        double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    final List<Map<String, String>> products = [
      {
        "name": "iPhone 15 Pro",
        "brand": "Apple",
        "description":
            "The latest iPhone with A17 Pro chip and advanced camera system.",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVzMymuNV7mD76ZTo1Nu1gtJ3OQC28yoE-ueRSJGA9_g&s=10",
      },
      {
        "name": "MacBook Pro",
        "brand": "Apple",
        "description":
            "Powerful laptop designed for developers and creative professionals.",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqYHrWhnRwqBsDG7rSl_viK_e_RFmWGN-iF4DZm0pLxg&s=10",
      },
      {
        "name": "Headphones",
        "brand": "Sony",
        "description":
            "Premium noise-cancelling headphones with amazing sound quality.",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRL1J7JzdyhpGYSUxhJxd9v4fcOfz0Etj9pHx8vwcfdXA&s=10",
      },
      {
        "name": "Smart Watch",
        "brand": "Samsung",
        "description":
            "Premium noise-cancelling headphones with amazing sound quality.",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQjTaYJcnaTNOaCCP4cjTrkAs2LTzNie5-a-3XAYiTs4w&s",
      },
      {
        "name": "Air Pod",
        "brand": "Apple",
        "description":
            "Premium noise-cancelling headphones with amazing sound quality.",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR0FiqMVea31IyY_86Qls9RgEWfaQ8qD6si8OiQsdyagw&s=10",
      },
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Products",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search Field
            TextField(
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            product["image"]!,
                            width: screenwidth*0.2,
                            height: screenheight*0.1,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product["name"]!,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                product["brand"]!,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                product["description"]!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 15),
                              ),

                              const SizedBox(height: 12),

                              Row(
                                children: const [
                                  Icon(Icons.favorite, color: Colors.red),
                                  SizedBox(width: 20),
                                  Icon(Icons.share, color: Colors.blue),
                                  SizedBox(width: 20),
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.green,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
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
