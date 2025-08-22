import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Home.dart';
import 'OrderHistory.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  int _productCount = 1;

  String? _email;
  String? _phone;
  String? _username;

  @override
  void initState() {
    super.initState();
    _loadSharedPreferences();
  }

  _loadSharedPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _email = prefs.getString('email');
      _username = prefs.getString('name');
      _phone = prefs.getString('phone');
    });
  }

  final _database = FirebaseDatabase.instance.reference();

  void _incrementCount() {
    setState(() {
      _productCount++;
    });
  }

  void _decrementCount() {
    if (_productCount > 1) {
      setState(() {
        _productCount--;
      });
    }
  }

  void _requestOrder() async {


    final userRef = _database.child('orders').child(_phone!);
    final ordersRef = userRef.child('orders');

    // Check if user node exists
    final userSnapshot = await userRef.once();
    if (userSnapshot.snapshot.value == null) {
      // Create new user node
      await userRef.set({'status': 'active'});
    }

    // Generate new order ID
    final orderId = ordersRef.push().key;

    // Create new order data
    final orderData = {
      'product_name': '20L Water Drum (Per Piece)',
      'product_description': 'This is a detailed description of the product.',
      'product_price': "50 rs.",
      'status': 'pending',
      'count': _productCount.toString(),
    };

    // Push new order data to orders node
    await ordersRef.child(orderId!).set(orderData);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$_productCount product order requested!')),
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
          builder: (context) => OrderHistory()),
    );
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: screenWidth,
          height: screenHeight,
          child: Column(
            children: [
              // Header with back button
              Container(
                width: double.infinity,
                color: Color(0xffF6F5F5),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: Icon(Icons.arrow_back_rounded),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    },
                    color: Colors.black,
                    iconSize: 35.0,
                    tooltip: 'Back',
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  color: Color(0xffF6F6F6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Product image
                      Card(
                        child: Padding(
                          padding: EdgeInsets.all(5),
                          child: Image.network(
                            'https://5.imimg.com/data5/ANDROID/Default/2022/10/OS/IQ/OJ/82355018/product-jpeg-500x500.jpg',
                            width: 220,
                            height: 220,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // Product details
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            // Product name
                            Text(
                              '20L Water Drum (Per Piece)',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),

                            // Product description
                            Text(
                              'This is a detailed description of the product. It includes key features, benefits, and other important information.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Product count and increment/decrement buttons
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: Icon(Icons.remove),
                              onPressed: _decrementCount,
                            ),
                            Text(
                              '$_productCount',
                              style: TextStyle(fontSize: 24),
                            ),
                            IconButton(
                              icon: Icon(Icons.add),
                              onPressed: _incrementCount,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      // Buy button
                      ElevatedButton(
                        onPressed: _requestOrder,
                        child: Text(
                          'Request a order',
                          style: TextStyle(
                              color: Color(0xFF05595B),
                              fontWeight: FontWeight.w700,
                              fontSize: 17),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}