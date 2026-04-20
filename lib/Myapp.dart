import 'package:flutter/material.dart';
import 'package:simple_login_ui/input.dart';


class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Input UI",
      home: input(),
    );
  }
}
