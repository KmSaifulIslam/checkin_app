import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/live_count_provider.dart';

class LiveCountDisplay extends StatelessWidget {
  const LiveCountDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final liveCountProvider = context.watch<LiveCountProvider>();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        "Live Count: ${liveCountProvider.count}",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
