import 'package:flutter/material.dart';

class DasboardPage extends StatefulWidget {
  const DasboardPage({super.key});

  @override
  State<DasboardPage> createState() => _DasboardPageState();
}

class _DasboardPageState extends State<DasboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DasboardPage'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'DasboardPage is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
