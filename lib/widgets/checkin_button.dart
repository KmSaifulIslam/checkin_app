import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/checkin_provider.dart';
import '../providers/live_count_provider.dart';
import '../providers/active_point_provider.dart';

class CheckInButton extends StatelessWidget {
  const CheckInButton({super.key});

  @override
  Widget build(BuildContext context) {
    final activePointProvider = context.watch<ActivePointProvider>();
    final checkInProvider = context.watch<CheckInProvider>();
    final liveCountProvider = context.read<LiveCountProvider>();

    final activePoint = activePointProvider.activePoint;

    return ElevatedButton.icon(
      onPressed: () {
        if (activePoint == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("No active check-in point!")),
          );
          return;
        }

        if (checkInProvider.status == CheckInStatus.initial ||
            checkInProvider.status == CheckInStatus.checkedOut) {

          checkInProvider.startTracking(activePoint);
          liveCountProvider.startListening(activePoint.id);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Started check-in tracking")),
          );
        } else if (checkInProvider.status == CheckInStatus.checkedIn ||
            checkInProvider.status == CheckInStatus.checking) {
          // Stop tracking
          checkInProvider.stopTracking();
          liveCountProvider.stopListening();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Stopped check-in tracking")),
          );
        }
      },
      icon: Icon(
        checkInProvider.status == CheckInStatus.checkedIn ||
            checkInProvider.status == CheckInStatus.checking
            ? Icons.logout
            : Icons.login,
      ),
      label: Text(
        checkInProvider.status == CheckInStatus.checkedIn ||
            checkInProvider.status == CheckInStatus.checking
            ? "Stop Check-In"
            : "Start Check-In",
      ),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    );
  }
}
