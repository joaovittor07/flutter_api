import 'package:flutter/material.dart';

class AboutUI extends StatelessWidget {
  const AboutUI({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: const Text(
          "Feito por João Vittor"
          "\n\n06/12/2025",
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }
}
