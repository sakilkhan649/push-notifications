import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Push Notifications"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Text("Push Notifications")
        ],
      ),
    );
  }
}
