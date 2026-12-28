import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ResponsiveScreen()));

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive layout')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final columns = width < 600 ? 1 : (width < 900 ? 2 : 4);

          return GridView.count(
            crossAxisCount: columns,
            childAspectRatio: columns == 1 ? 3 : 1.2,
            padding: const EdgeInsets.all(16),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              for (var i = 1; i <= 8; i++)
                Card(child: Center(child: Text('Item $i'))),
            ],
          );
        },
      ),
    );
  }
}
