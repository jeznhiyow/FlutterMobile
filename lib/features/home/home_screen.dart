import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF08131F),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _header(),
            const SizedBox(height: 30),

            _scoreCircle(),
            const SizedBox(height: 20),

            _riskBadge(),
            const SizedBox(height: 16),

            const Text(
              "Recent heavy rainfall combined with low elevation has significantly increased water levels in your zone.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            _sectionTitle("Primary Causes"),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _causeCard(
                    icon: Icons.water_drop,
                    title: "Rainfall",
                    value: "120mm",
                    tag: "Critical",
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _causeCard(
                    icon: Icons.terrain,
                    title: "Elevation",
                    value: "-2m",
                    tag: "Moderate",
                    color: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            _sectionTitle("Affected Zone"),
            const SizedBox(height: 12),

            _mapPreview(),

            const SizedBox(height: 30),

            _primaryButton("What Should I Do Now?"),
            const SizedBox(height: 12),

            _secondaryButton("View Full Map"),
          ],
        ),
      ),
    );
  }

  // 🔝 Header
  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Row(
          children: [
            Icon(Icons.location_on, color: Colors.blue),
            SizedBox(width: 6),
            Text(
              "Riverside Area",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ],
        ),
        Icon(Icons.person, size: 28),
      ],
    );
  }

  // 🔥 Score Circle (simple version)
  Widget _scoreCircle() {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 220,
            height: 220,
            child: CircularProgressIndicator(
              value: 0.78,
              strokeWidth: 12,
              backgroundColor: Colors.grey.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation(Colors.red),
            ),
          ),
          Column(
            children: const [
              Text(
                "78",
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              Text("SCORE", style: TextStyle(color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }

  // ⚠️ Risk badge
  Widget _riskBadge() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning, color: Colors.red),
            SizedBox(width: 8),
            Text(
              "High Flood Risk",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  // 📌 Section title
  Widget _sectionTitle(String text) {
    return Row(
      children: [
        const Icon(Icons.bar_chart, color: Colors.blue),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // 📦 Cause cards
  Widget _causeCard({
    required IconData icon,
    required String title,
    required String value,
    required String tag,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF122334),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            tag,
            style: TextStyle(color: color),
          ),
        ],
      ),
    );
  }

  // 🗺 Map preview (placeholder)
  Widget _mapPreview() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(child: Text("Map Preview")),
    );
  }

  // 🔵 Primary button
  Widget _primaryButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // ⚪ Secondary button
  Widget _secondaryButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(text),
      ),
    );
  }
}