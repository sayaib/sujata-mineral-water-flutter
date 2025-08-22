// login.dart
import 'package:flutter/material.dart';
import 'package:gif/gif.dart';
import 'registration.dart';
import '../Home.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20,),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    radius: 65,
                    backgroundImage: AssetImage('assets/images/logo.png'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        decoration: const InputDecoration(
                          hintText: 'Email',
                          prefixIcon: Icon(Icons.email),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        // Sets keyboard type to email address
                        controller: _emailController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          // Email validation using regex pattern
                          String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                          RegExp regex = RegExp(pattern);
                          if (!regex.hasMatch(value)) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextField(
                        decoration: const InputDecoration(
                          hintText: 'Password',
                          prefixIcon: Icon(Icons.password),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(),
                        ),
                        controller: _passwordController,
                        obscureText: true,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: MaterialButton(
                          onPressed: () {
                            _loginUser();
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                          color: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                          elevation: 5.0,
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 15.0),
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Registration()),
                    );
                  },
                  child: Text("Don't have an account? Register here"),
                ),
                Padding(
                  padding: EdgeInsets.all(5),
                  child: SizedBox(
                    width: 200,
                    height: 200,
                    child: Gif(
                      image: AssetImage("assets/images/login.gif"),
                      autostart: Autostart.no,
                      placeholder: (context) => const Text('Loading...'),
                      onFetchCompleted: () {},
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _loginUser() async {
    final email = _emailController.text;
    final password = _passwordController.text;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Please wait while login...'),
      ),
    );
    // Assume you have a function to check if the email and password match
    bool isValid = await _checkCredentials(email, password);

    if (isValid) {
      // Navigate to the Home screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Home()),
      );
    } else {
      // Show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Invalid credentials'),
        ),
      );
    }
  }

  // checking the credential for loging

  Future<bool> _checkCredentials(String email, String password) async {
    try {
      // Initialize Firebase (only once)
      await Firebase.initializeApp();

      // Reference to your Firebase Realtime Database
      final dbRef = FirebaseDatabase.instance.reference();

      // Query to check credentials
      final event = await dbRef
          .child('users')
          .orderByChild('email')
          .equalTo(email)
          .once();

      // Extract DataSnapshot from DatabaseEvent
      final snapshot = event.snapshot;

      // Check if any user with the given email exists
      final data = snapshot.value; // data is of type Object?

      print(data);

      if (data != null && data is Map<dynamic, dynamic>) {
        // If data is not null and is a Map<dynamic, dynamic>
        final users = data as Map<dynamic, dynamic>;

        // Loop through all users (though in most cases, email should be unique)
        for (final user in users.values) {
          if (user['password'] == password) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('email', email);
            await prefs.setString('name', user['name']);
            await prefs.setString('phone', user['phone']);


            return true; // Credentials matched
          }
        }
      }
    } catch (e) {
      print('Error: $e');
    }
    return false; // Credentials not matched or error occurred
  }
}
