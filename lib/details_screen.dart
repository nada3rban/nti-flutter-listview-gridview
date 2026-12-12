import 'package:flutter/material.dart';
import 'item_model.dart';

class DetailsScreen extends StatelessWidget {
  final ItemModel item;
  const DetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Column(
        children: [
          Image.asset(
            item.image,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => Container(
              height: 250,
              color: Colors.purple,
              child: const Icon(Icons.image, color: Colors.white, size: 60),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            item.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}