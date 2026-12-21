import 'package:material_ui/material_ui.dart';

class RealtimeListUI extends StatelessWidget {
  final List<int> items;

  const RealtimeListUI({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final value = items[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text('Item $value', style: const TextStyle(fontSize: 18)),
        );
      },
    );
  }
}
