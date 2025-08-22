import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:gif/gif.dart';
import 'Login.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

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
                SizedBox(height: 5,),
                 SizedBox(
                  child: CircleAvatar(
                    radius: 40,
                    // Adjust the size of the circle as needed
                    backgroundImage: AssetImage('assets/images/logo.png'),
                    // Replace with your image path
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: const InputDecoration(
                            hintText: 'Name',
                            prefixIcon: Icon(Icons.person),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                          ),
                          controller: _nameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          decoration: const InputDecoration(
                            hintText: 'Phone No.',
                            prefixIcon: Icon(Icons.phone_android),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.phone,
                          // Sets keyboard type to phone number
                          controller: _phoneController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your phone number';
                            }
                            // You can add additional validation for phone number format if needed
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 15,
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
                            String pattern =
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                            RegExp regex = RegExp(pattern);
                            if (!regex.hasMatch(value)) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: 'Password',
                            prefixIcon: Icon(Icons.password),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                          ),
                          controller: _passwordController,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          decoration: const InputDecoration(
                            hintText: 'Confirm Password',
                            prefixIcon: Icon(Icons.password_sharp),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                          ),
                          controller: _confirmPasswordController,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your confirm password';
                            }
                            if (value != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Padding(
                          padding: EdgeInsets.all(3.0),
                          child: MaterialButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final database = FirebaseDatabase.instance;
                                final ref = database.ref('users');
                                final email = _emailController.text;

                                // Check if the email already exists
                                bool emailExists = false;
                                await ref.once().then((DatabaseEvent event) {
                                  DataSnapshot snapshot = event.snapshot;
                                  Map<dynamic, dynamic>? values =
                                      snapshot.value as Map?;
                                  if (values != null) {
                                    values.forEach((key, value) {
                                      if (value['email'] == email) {
                                        emailExists = true;
                                        // Show a snackbar to indicate that the email already exists
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                         const SnackBar(
                                            content:
                                                Text('Email already exists!'),
                                          ),
                                        );
                                        return;
                                      }
                                    });
                                  }

                                  // If the email does not exist, create a new user
                                  if (!emailExists) {
                                    final userData = {
                                      'name': _nameController.text,
                                      'phone': _phoneController.text,
                                      'email': _emailController.text,
                                      'password': _passwordController.text,
                                    };
                                    print(userData);
                                    ref.push().set(userData);

                                    // Show a snackbar to indicate that the data has been saved
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Welcome aboard! You have officially joined our community.'),
                                      ),
                                    );
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Login()),
                                    );
                                  }
                                });
                              }
                            },

                            child: Text(
                              "Be a member",
                              style: TextStyle(
                                color: Colors.white, // Text color
                                fontSize: 13, // Text size
                              ),
                            ),
                            color: Colors.black,
                            // Button color
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(5.0), // Rounded corners
                            ),
                            elevation: 5.0,
                            // Shadow elevation
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.0, vertical: 15.0), // Padding
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Login()),
                            );
                          },
                          child: Text("Have an account? Login here"),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(5),
                  child: SizedBox(
                    width: 150,
                    height: 150,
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
}
