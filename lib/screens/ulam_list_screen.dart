import 'package:flutter/material.dart';

class UlamListScreen extends StatelessWidget {
  const UlamListScreen({super.key});

  static const List<String> _sampleUlam = [
    'Adobo',
    'Sinigang',
    'Kare-Kare',
    'Tinola',
    'Menudo',
    'Bistek',
    'Pinakbet',
    'Sisig',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ulam')),
      body: ListView.builder(
        itemCount: _sampleUlam.length,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.restaurant),
          title: Text(_sampleUlam[index]),
        ),
      ),
    );
  }
}
