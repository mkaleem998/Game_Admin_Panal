import 'package:flutter/material.dart';
import '../services/api_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<dynamic> _stats = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    final result = await ApiService.getDashboard();

    if (result['success'] == true) {
      setState(() {
        _stats = result['data']['stats'] ?? [];
        _loading = false;
      });
    } else {
      setState(() {
        _error = result['message'] ?? 'Failed to load';
        _loading = false;
      });
    }
  }

  String _formatValue(dynamic value, String format) {
    if (value == null) return '0';
    if (format == 'currency') {
      final num = double.tryParse(value.toString()) ?? 0;
      return 'Rs ${num.toStringAsFixed(2)}';
    }
    return value.toString();
  }

  Color _colorForIndex(int i) {
    const colors = [
      Color(0xFF3b82f6),
      Color(0xFF22c55e),
      Color(0xFFf59e0b),
      Color(0xFFa855f7),
      Color(0xFFef4444),
      Color(0xFF06b6d4),
    ];
    return colors[i % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _load, child: const Text('Retry')),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          childAspectRatio: 1.3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: _stats.length,
        itemBuilder: (context, index) {
          final s = _stats[index];
          final color = _colorForIndex(index);
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1e293b),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF334155)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.analytics, color: color, size: 20),
                ),
                const Spacer(),
                Text(
                  _formatValue(s['value'], s['format'] ?? 'number'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  s['label'] ?? '',
                  style: const TextStyle(color: Color(0xFF94a3b8), fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
