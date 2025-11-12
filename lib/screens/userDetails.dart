import 'package:flutter/material.dart';

class UserDetailsPage extends StatelessWidget {
  final String name;
  final String email;
  final String image;
  final String address;

  const UserDetailsPage({
    Key? key,
    required this.name,
    required this.email,
    required this.image,
    required this.address,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Details"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: 
          [
            Image.network(image),
            const SizedBox(height: 10),
            Text("Name: $name", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Email: $email", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Address: $address", style: const TextStyle(fontSize: 18)),
          ],
          
        ),
      ),
    );
  }
}
