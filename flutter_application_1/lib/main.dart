import 'package:flutter/material.dart';
import 'package:flutter_application_1/ProductDetailPage.dart'; // apne file path ke hisaab se change karo

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Grid',
      debugShowCheckedModeBanner: false,
      home: ProductHomePage(),
    );
  }
}

class ProductHomePage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      'name': 'Apple',
      'price': 1.99,
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/1/15/Red_Apple.jpg',
    },
    {
      'name': 'Banana',
      'price': 0.99,
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/8/8a/Banana-Single.jpg',
    },
    {
      'name': 'Orange',
      'price': 1.49,
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/c/c4/Orange-Fruit-Pieces.jpg',
    },
    {
      'name': 'Mango',
      'price': 2.99,
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/9/90/Hapus_Mango.jpg',
    },
    {
      'name': 'Pineapple',
      'price': 3.49,
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/c/cb/Pineapple_and_cross_section.jpg',
    },
    {
      'name': 'Strawberry',
      'price': 2.79,
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/2/29/PerfectStrawberry.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(8),
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        children: products.map((product) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(product: product),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.network(
                        product['image'],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      product['name'],
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text('\$${product['price'].toStringAsFixed(2)}'),
                  ),
                  SizedBox(height: 8),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
