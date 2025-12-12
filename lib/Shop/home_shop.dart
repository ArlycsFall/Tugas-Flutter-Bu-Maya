import 'package:flutter/material.dart';
// import 'package:get/get.dart';

class HomeShop extends StatelessWidget {
  const HomeShop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Shop'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text('jawa')],
        ),
      ),
    );
  }
}
