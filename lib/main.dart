import 'package:flutter/material.dart';
import 'package:gppdrawer/gpp_drawer_wrapper.dart';
import 'package:gppdrawer/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'กระเทียมศรีสะเกษ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 209, 110, 204),
        ),
        useMaterial3: true,
      ),
      home: widget(
        child: widget(
          child: widget(child: widget(child: const ProfilePage())),
        ),
      ),
    );
  }

  Widget widget({required Widget child}) {
    return GppDrawerWrapper(child: child);
  }
}
