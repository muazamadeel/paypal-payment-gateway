import 'package:flutter/material.dart';
import 'payment_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: const Text("PayPal Demo")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Pay with PayPal"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PaymentScreen(
                  onFinish: (id) {
                    print("Payment Success ID: $id");
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
