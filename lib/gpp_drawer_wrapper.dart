import 'package:flutter/material.dart';
import 'package:gppdrawer/gpp_drawer.dart';

class GppDrawerWrapper extends StatelessWidget {
  final Widget child;
  const GppDrawerWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'กระเทียมศรีสะเกษ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 193, 114, 114),
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 166, 114, 128),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 166, 84, 84)),
      ),
      drawer: const GppDrawer(),
      body: child,
    );
  }
}
