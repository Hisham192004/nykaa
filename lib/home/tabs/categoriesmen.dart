import 'package:flutter/material.dart';

class Categoriesmen extends StatelessWidget {
  const Categoriesmen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> highlights = [
    {'title': 'Sale\n70% Off', 'icon': Icons.local_offer, 'color': Colors.red},
    {'title': 'Best\nSellers', 'icon': Icons.star, 'color': Colors.amber},
    {'title': 'What\'s\nNew', 'icon': Icons.new_releases, 'color': Colors.blue},
    {'title': 'Express\nShipping', 'icon': Icons.local_shipping, 'color': Colors.green},
  ];

    return Column(
      children: [
        Text('hello')
      ],
    );
  }
}