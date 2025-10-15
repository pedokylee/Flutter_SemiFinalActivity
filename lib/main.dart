import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant Menu',
      home: MenuPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MenuPage extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {'name': 'Spaghetti', 'price': 120, 'icon': Icons.ramen_dining},
    {'name': 'Cheeseburger', 'price': 150, 'icon': Icons.lunch_dining},
    {'name': 'Caesar Salad', 'price': 100, 'icon': Icons.eco},
    {'name': 'Grilled Chicken', 'price': 180, 'icon': Icons.set_meal},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.orange,
            padding: EdgeInsets.all(20),
            width: double.infinity,
            child: Center(
              child: Text(
                'Restaurant Menu App',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                var item = menuItems[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: Icon(item['icon'], color: Colors.orange),
                    title: Text(item['name']),
                    subtitle: Text('₱${item['price']}'),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'You selected ${item['name']} – ₱${item['price']}.',
                          ),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('You ordered ${item['name']}!'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Text(
                        'Order',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: Colors.orange,
            padding: EdgeInsets.all(30),
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
