import 'package:flutter/material.dart';

class VatCard extends StatelessWidget {
  final String title;
  final String amount;
  final String sub;
  final Color color;

  const VatCard({
    super.key,
    required this.title,
    required this.amount,
    required this.sub,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title),
            const SizedBox(height: 5),
            Text(
              amount,
              style: TextStyle(
                  color: color, fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 5),
            Text(sub, style: const TextStyle(fontSize: 10))
          ],
        ),
      ),
    );
  }
}