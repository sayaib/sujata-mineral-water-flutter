import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'Auth/Login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'Page/Order.dart';
import 'Page/OrderHistory.dart';
import 'page/Consumptions.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _State();
}

class _State extends State<Home> {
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

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
          child: Container(
              width: screenWidth,
              height: screenHeight,
            color: Colors.white,
            child: Column(
              children: <Widget>[
              SizedBox(height: 5,),
            Padding(
                padding: EdgeInsets.all(7),
                child: Card(
                  color: Color(0xffEEF7FF),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                          padding: EdgeInsets.all(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Hi, $_username",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800),
                              ),
                              Text("Welcome again!",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700)),
                              SizedBox(height: 5,),
                              Text(
                                "Email: $_email",
                                style: TextStyle(
                                    color: Color(0xff2F3645),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800),
                              ),
                              Text(
                                "Contact: $_phone",
                                style: TextStyle(
                                    color: Color(0xff2F3645),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800),
                              ),
                            ],
                          )),
                      const Padding(
                        padding: EdgeInsets.all(10),
                        child: CircleAvatar(
                          radius: 45,
                          // Adjust the size of the circle as needed
                          backgroundImage:
                          AssetImage('assets/images/logo.png'),
                          // Replace with your image path
                        ),
                      ),
                    ],
                  ),
                )),

            // const SizedBox(height: 5),
            Expanded(
              child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: GridView.count(
                      padding: const EdgeInsets.all(5),
                      crossAxisCount: 3,
                      children: <Widget>[
                      // _buildCard('Alarms', Icons.access_alarms,
                      //     Color(0xFCFCFCFC), Colors.orange, Colors.orange),
                      // _buildCard('No Food', Icons.no_food, Color(0xFCFCFCFC),
                      //     Colors.pinkAccent, Colors.pinkAccent),
                      // _buildCard('Data', Icons.data_array, Color(0xFCFCFCFC),
                      //     Colors.blueGrey, Colors.blueGrey),
                      // _buildCard('Comment', Icons.comment, Color(0xFCFCFCFC),
                      //     Colors.blue, Colors.blue),
                      _buildCard('Order', Icons.water_drop,
                      Color(0xffEEF7FF), Colors.purple, Colors.purple,
                      onTap: () async {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Order()),
                        );
                      }),
                  _buildCard('Order History', Icons.history, Color(0xffEEF7FF),
                      Colors.indigo, Colors.indigo, onTap: () async {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => OrderHistory()),
                        );
                      }),
                  _buildCard(
                      'Consumptions', Icons.data_usage, Color(0xffEEF7FF),
                      Colors.redAccent, Colors.redAccent, onTap: () async {
              Navigator.pushReplacement(
              context,
              MaterialPageRoute(
              builder: (context) => Consumptions()),
              );

              }),

              ],
            ),
          )),
      // const Padding(
      //   padding: EdgeInsets.all(10),
      //   child: TextField(
      //     decoration: InputDecoration(
      //       hintText: 'Search...',
      //       prefixIcon: Icon(Icons.search),
      //       // border: OutlineInputBorder(),
      //
      //       filled: true,
      //       fillColor: Colors.white,
      //       border: OutlineInputBorder(),
      //     ),
      //   ),
      // ),
      Padding(
          padding: EdgeInsets.all(15),
          child: Container(
            height: 100,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // const Text("Messages"),
                _buildFileCard('FSSAI Licenses',
                    Icons.picture_as_pdf_rounded, Colors.black87),
                _buildFileCard('ISO Certification',
                    Icons.picture_as_pdf_rounded, Colors.black87),
              ],
            ),
          )),
      const SizedBox(height: 4),
      CarouselSlider(
        items: [
          Container(
            margin: EdgeInsets.all(5.0),
            child: Image.asset('assets/Carousel/1.jpg'),
          ),
          Container(
            margin: EdgeInsets.all(5.0),
            child: Image.asset('assets/Carousel/2.jpg'),
          ),
          Container(
            margin: EdgeInsets.all(5.0),
            child: Image.asset('assets/Carousel/3.jpg'),
          ),
          Container(
            margin: EdgeInsets.all(5.0),
            child: Image.asset('assets/Carousel/4.jpg'),
          ),
        ],
        options: CarouselOptions(
          height: 200,
          aspectRatio: 16 / 9,
          viewportFraction: 0.8,
          initialPage: 0,
          enableInfiniteScroll: true,
          reverse: false,
          autoPlay: true,
          autoPlayInterval: Duration(seconds: 3),
          autoPlayAnimationDuration: Duration(milliseconds: 800),
          // pauseAutoPlayOnTouch: Duration(seconds: 1),
          // enlargeCenterPage: true,
          // onPageChanged: (index) {
          //   print('Page changed to index $index');
          // },
        ),
      ),
      Expanded(
        child: SafeArea(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
              ),
              child: GridView.count(
                padding: const EdgeInsets.all(5),
                crossAxisCount: 4,
                children: <Widget>[
                  _buildCard('About Us', Icons.info, Colors.white10,
                      Colors.white, Colors.white),
                  _buildCard('Call', Icons.call, Colors.white10,
                      Colors.white, Colors.white),
                  _buildCard('Location', Icons.gps_fixed,
                      Colors.white10, Colors.white, Colors.white),
                  _buildCard('Loout', Icons.logout, Colors.white10,
                      Colors.orange, Colors.orange, onTap: () async {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Login()),
                        );
                        final prefs =
                        await SharedPreferences.getInstance();
                        await prefs.setString('email', "null");
                        await prefs.setString('name', "null");

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Signing off!'),
                          ),
                        );
                      }),
                ],
              ),
            )),
      ),
      ],
    )))
    );
  }

  //build card
  Widget _buildCard(String title, IconData icon, Color cardColor,
      Color textColor, Color iconColor,
      {VoidCallback? onTap}) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.all(10),
      color: cardColor,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Icon(
              icon,
              size: 27,
              color: iconColor,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.bold, color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  // build file card
  Widget _buildFileCard(String filename, IconData icons, Color textColor) {
    return Container(

        color: Color(0xffEEF7FF),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(5),

              child: Icon(
                icons,
                size: 25,
                color: Color(0xff2F3645),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                filename,
                style: TextStyle(
                    color: textColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ));
  }
}
