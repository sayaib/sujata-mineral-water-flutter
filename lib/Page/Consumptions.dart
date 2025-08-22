import 'package:flutter/material.dart';
import '../Home.dart';


class Consumptions extends StatefulWidget {
  const Consumptions({super.key});

  @override
  State<Consumptions> createState() => _ConsumptionsState();
}

class _ConsumptionsState extends State<Consumptions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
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
                          MaterialPageRoute(
                              builder: (context) => Home()),
                        );
                      },
                      color: Colors.black,
                      iconSize: 35.0,
                      tooltip: 'Like',
                    ),
                  )
              ),

            ],
          ),
        ),
      ),
    );
  }
}
