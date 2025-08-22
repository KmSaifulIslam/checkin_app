import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../models/checkin_point.dart';
import '../providers/active_point_provider.dart';
import '../providers/checkin_provider.dart';
import '../providers/live_count_provider.dart';
import 'dart:math';

class MapPage extends StatefulWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  _MapPageState createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;
  final Set<Marker> _markers = {};
  final TextEditingController _radiusController =
  TextEditingController(text: "50"); // default 50m

  LatLng? _selectedLatLng;

  @override
  Widget build(BuildContext context) {
    final activePointProvider = context.watch<ActivePointProvider>();
    final checkInProvider = context.watch<CheckInProvider>();
    final liveCountProvider = context.watch<LiveCountProvider>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff6a11cb), Color(0xff2575fc)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(23.8103, 90.4125),
                zoom: 14,
              ),
              onMapCreated: (controller) => _mapController = controller,
              markers: _markers,
              onTap: (latLng) {
                setState(() {
                  _selectedLatLng = latLng;
                  _markers.clear();
                  _markers.add(
                    Marker(
                      markerId: const MarkerId('active_point'),
                      position: latLng,
                    ),
                  );
                });
              },
            ),

            Positioned(
              top: 50,
              left: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.orange, Colors.red],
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
                child: Text(
                  "Live Count: ${liveCountProvider.count}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            _buildGradientButton(
              icon: Icons.add_location,
              label: "Create Point",
              onTap: () async {
                if (_selectedLatLng == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Tap on map to select location first")),
                  );
                  return;
                }

                final radius = double.tryParse(_radiusController.text) ?? 50;
                final pointId = Random().nextInt(100000).toString();
                final point = CheckInPoint(
                  id: pointId,
                  name: "Active Point",
                  lat: _selectedLatLng!.latitude,
                  lng: _selectedLatLng!.longitude,
                  radius: radius,
                );

                await activePointProvider.setActivePoint(point);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Check-in point created!")),
                );
              },
            ),
            const SizedBox(height: 12),

            _buildGradientButton(
              icon: Icons.login,
              label: "Start Tracking",
              onTap: () {
                final point = activePointProvider.activePoint;
                if (point == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Create an active point first")),
                  );
                  return;
                }

                checkInProvider.startTracking(point);
                liveCountProvider.startListening(point.id);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Started tracking check-in")),
                );
              },
            ),
            const SizedBox(height: 12),

            _buildGradientButton(
              icon: Icons.logout,
              label: "Stop Tracking",
              colors: const [Colors.red, Colors.deepOrange],
              onTap: () {
                checkInProvider.stopTracking();
                liveCountProvider.stopListening();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Stopped tracking check-in")),
                );
              },
            ),
            const SizedBox(height: 12),

            _buildGradientButton(
              icon: Icons.info,
              label: "Status",
              colors: const [Colors.green, Colors.teal],
              onTap: () {
                Navigator.pushNamed(context, '/checkin_status');
              },
            ),
          ],
        ),
      ),

      bottomSheet: _selectedLatLng != null
          ? Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            const Text(
              "Radius (meters): ",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: TextField(
                controller: _radiusController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Enter radius",
                ),
              ),
            ),
          ],
        ),
      )
          : null,
    );
  }

  Widget _buildGradientButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    List<Color>? colors,
  }) {
    colors ??= const [Colors.blue, Colors.purple];

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
