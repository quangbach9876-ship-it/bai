import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(
      12,
          (index) => 'Item ${index + 1}',
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView Exercises'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Fixed Column Grid',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: items.map((label) {
                return _GridItem(
                  label: label,
                  icon: Icons.favorite,
                  color: Colors.blue.shade100,
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Responsive Grid',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.extent(
              maxCrossAxisExtent: 150,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: items.map((label) {
                return _GridItem(
                  label: label,
                  icon: Icons.star,
                  color: Colors.green.shade100,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _GridItem({
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 4),
          Icon(
            icon,
            size: 40,
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }
}
