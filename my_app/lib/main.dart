import 'package:flutter/material.dart';

void main() {
  runApp(const RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Restaurant Menu',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: const MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {
      "name": "Margherita Pizza",
      "price": 299,
      "rating": 4.8,
      "image":
          "https://images.unsplash.com/photo-1604382355076-af4b0eb60143?w=800",
    },
    {
      "name": "Cheese Burger",
      "price": 199,
      "rating": 4.6,
      "image":
          "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800",
    },
    {
      "name": "Pasta Alfredo",
      "price": 249,
      "rating": 4.7,
      "image":
          "https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=800",
    },
    {
      "name": "French Fries",
      "price": 99,
      "rating": 4.5,
      "image":
          "https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=800",
    },
    {
      "name": "Chocolate Shake",
      "price": 149,
      "rating": 4.9,
      "image":
          "https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=800",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Restaurant Menu"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(16),
                  ),
                  child: Image.network(
                    item["image"],
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["name"],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              item["rating"].toString(),
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "₹${item["price"]}",
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.deepOrange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text("${item["name"]} added to cart"),
                                ),
                              );
                            },
                            icon: const Icon(Icons.shopping_cart),
                            label: const Text("Add"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepOrange,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}