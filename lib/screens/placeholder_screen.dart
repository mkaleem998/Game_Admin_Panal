import 'package:flutter/material.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  final String menuKey;

  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.menuKey,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.construction, size: 64, color: Colors.orange.shade400),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Yeh screen abhi under development hai.\nKey: $menuKey',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF94a3b8)),
            ),
            const SizedBox(height: 16),
            const Text(
              'API ready hai. Is page ka data API se connect kiya ja sakta hai.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF64748b), fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
