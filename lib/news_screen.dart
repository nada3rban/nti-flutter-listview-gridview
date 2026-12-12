import 'package:flutter/material.dart';
import 'item_model.dart';
import 'details_screen.dart';

class NewsScreen extends StatelessWidget {
  NewsScreen({super.key});

  final List<ItemModel> items = [
    ItemModel(title: 'مجلة الاقتصاد', image: 'assets/images/الاقتصاد.jpg'),
    ItemModel(title: 'مجلة التكنولوجيا', image: 'assets/images/التكنولوجيا.jpg'),
    ItemModel(title: 'مجلة الرياضة', image: 'assets/images/الرياضة.jpg'),
    ItemModel(title: 'مجلة السياحة', image: 'assets/images/السياحة.jpg'),
    ItemModel(title: 'مجلة السيارات', image: 'assets/images/السيارات.jpg'),
    ItemModel(title: 'مجلة السياسة', image: 'assets/images/السياسة.jpg'),
    ItemModel(title: 'مجلة الصحة', image: 'assets/images/الصحة.png'),
    ItemModel(title: 'مجلة الطهى', image: 'assets/images/الطهى.jpg'),
    ItemModel(title: 'مجلة المعرفة', image: 'assets/images/المعرفة.jpg'),
    ItemModel(title: 'مجلة حواء', image: 'assets/images/حواء.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text('المجلات')),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: width > 600 ? 3 : 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(item: item),
                ),
              );
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    item.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stack) => Container(
                      color: Colors.purple,
                      child: const Icon(Icons.image, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    color: Colors.purple,
                    child: Text(
                      item.title,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}