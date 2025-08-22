import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import '../Home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderHistory extends StatefulWidget {
  const OrderHistory({super.key});

  @override
  State<OrderHistory> createState() => _OrderHistoryState();
}

class _OrderHistoryState extends State<OrderHistory> {
  List<Map<dynamic, dynamic>> _orders = [];
  String? _email;
  String? _phone;
  String? _username;

  @override
  void initState() {
    super.initState();
    _loadSharedPreferences();
  }

  Future<void> _loadSharedPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _email = prefs.getString('email');
      _username = prefs.getString('name');
      _phone = prefs.getString('phone');
    });

    if (_phone != null) {
      _fetchData(_phone!);
    } else {
      // Handle the case where phone number is not available
      print('Phone number not available');
    }
  }

  final FirebaseDatabase _database = FirebaseDatabase.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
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
              child: _orders.isEmpty
                  ? const Center(child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 40,),
                  Text("Loading...",style: (TextStyle(fontSize: 15,fontWeight: FontWeight.w700)),)
                ],
              ))
                  : ListView.builder(
                itemCount: _orders.length,
                itemBuilder: (context, index) {
                  final order = _orders[index];
                  return Card(
                    elevation: 4,
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      title: Text(
                        order['product_name'] ?? 'Unknown',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Price: ${order['product_price'] ?? 'N/A'}',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            'Count: ${order['count'] ?? 'N/A'}',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            'Status: ${order['status'] ?? 'N/A'}',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            'Description: ${order['product_description'] ?? 'N/A'}',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        Icons.water_drop,
                        size: 20,
                        color: Colors.indigo,
                      ),
                    ),
                  );
                },
              )
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _fetchData(String phoneNumber) async {
    try {
      // Initialize Firebase (only once)
      await Firebase.initializeApp();

      // Reference to your Firebase Realtime Database
      final dbRef = FirebaseDatabase.instance.reference();

      // Query to retrieve orders for a specific phone number
      final event = await dbRef.child("orders").child(phoneNumber).child("orders").once();

      // Extract DataSnapshot from DatabaseEvent
      final snapshot = event.snapshot;

      // Check if any data exists
      final data = snapshot.value;

      if (data != null && data is Map<dynamic, dynamic>) {
        List<Map<dynamic, dynamic>> dataSet = [];

        // Loop through all orders
        data.forEach((key, value) {
          if (value is Map<dynamic, dynamic>) {
            dataSet.add(value);
          }
        });

        setState(() {
          _orders = dataSet;
        });
      } else {
        print('No orders found for the provided phone number.');
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
