import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 🗺 Google Map
          const GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(14.5995, 120.9842), // sample (Manila)
              zoom: 12,
            ),
            zoomControlsEnabled: false,
          ),

          // 🔴 Risk overlay gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.red.withValues(alpha: 0.4),
                  Colors.orange.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 🔝 Top bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xFF1A2A3A),
                    child: Icon(Icons.water_drop, color: Colors.blue),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "RISKBOX",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications),
                  const SizedBox(width: 10),
                  const CircleAvatar(
                    backgroundColor: Color(0xFF1A2A3A),
                    child: Icon(Icons.person),
                  )
                ],
              ),
            ),
          ),

          // 🔍 Search bar
          Positioned(
            top: 90,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF1A2A3A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                  Text(
                    "Search city or zip code",
                    style: TextStyle(color: Colors.grey),
                  )
                ],
              ),
            ),
          ),

          // 📍 Center marker (fake UI)
          const Center(
            child: CircleAvatar(
              radius: 10,
              backgroundColor: Colors.blue,
            ),
          ),

          // ➕ Map controls
          Positioned(
            right: 16,
            bottom: 200,
            child: Column(
              children: [
                _mapButton(Icons.add),
                const SizedBox(height: 10),
                _mapButton(Icons.remove),
                const SizedBox(height: 10),
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.blue,
                  child: const Icon(Icons.my_location),
                )
              ],
            ),
          ),

          // 🔽 Bottom sheet panel
          _bottomPanel(),
        ],
      ),
    );
  }

  // 🔘 Map button
  static Widget _mapButton(IconData icon) {
    return CircleAvatar(
      backgroundColor: const Color(0xFF1A2A3A),
      child: Icon(icon),
    );
  }

  // 📦 Bottom panel
  static Widget _bottomPanel() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xFF08131F),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 16),

            // STATUS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("CURRENT STATUS",
                        style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        CircleAvatar(radius: 6, backgroundColor: Colors.orange),
                        SizedBox(width: 6),
                        Text(
                          "Medium Risk Detected",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Water levels rising in your sector.",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2A3A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    children: [
                      Text("Depth", style: TextStyle(color: Colors.grey)),
                      Text("2.4ft",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                )
              ],
            ),

            const SizedBox(height: 16),

            // TOGGLE
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2A3A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color:Colors.blue,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Center(child: Text("Flood Risk")),
                    ),
                  ),
              
                  Expanded(
                    child: Center(
                      child: Text("Shelters",
                          style: TextStyle(color: Colors.grey)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // LEGEND
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _legend(Colors.red, "High"),
                _legend(Colors.orange, "Medium"),
                _legend(Colors.green, "Safe"),
              ],
            ),

            const SizedBox(height: 16),

            // BUTTON
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Center(
                child: Text(
                  "Find Nearest Shelter",
                  style: TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// 🟢 Legend widget
class _legend extends StatelessWidget {
  final Color color;
  final String text;

  const _legend(this.color, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 6, backgroundColor: color),
        const SizedBox(width: 6),
        Text(text),
      ],
    );
  }
}