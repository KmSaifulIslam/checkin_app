import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/checkin_provider.dart';
import '../providers/live_count_provider.dart';
import '../services/auth_service.dart';

class CheckInStatusPage extends StatelessWidget {
  const CheckInStatusPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final checkInProvider = context.watch<CheckInProvider>();
    final liveCountProvider = context.watch<LiveCountProvider>();
    final authService = context.read<AuthService>();

    String statusText;
    Color statusColor;

    switch (checkInProvider.status) {
      case CheckInStatus.initial:
        statusText = "Not tracking";
        statusColor = Colors.white;
        break;
      case CheckInStatus.checking:
        statusText = "Checking location...";
        statusColor = Colors.orange;
        break;
      case CheckInStatus.checkedIn:
        statusText = "Checked In ✅";
        statusColor = Colors.green;
        break;
      case CheckInStatus.checkedOut:
        statusText = "Checked Out ❌";
        statusColor = Colors.red;
        break;
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Check-In Status", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff6a11cb), Color(0xff2575fc)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.purple, Colors.blueAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 8,
                        offset: Offset(2, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Live Users Checked In: ${liveCountProvider.count}",
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                _buildGradientButton(
                  context,
                  icon: Icons.logout,
                  label: "Stop Tracking",
                  colors: const [Colors.red, Colors.deepOrange],
                  onTap: () {
                    checkInProvider.stopTracking();
                    liveCountProvider.stopListening();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Stopped tracking")),
                    );
                  },
                ),

                const SizedBox(height: 16),

                _buildGradientButton(
                  context,
                  icon: Icons.exit_to_app,
                  label: "Logout",
                  colors: const [Colors.orange, Colors.redAccent],
                  onTap: () async {
                    await authService.logout();
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGradientButton(BuildContext context,
      {required IconData icon,
        required String label,
        required VoidCallback onTap,
        List<Color>? colors}) {
    colors ??= const [Colors.blue, Colors.purple];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 6,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
