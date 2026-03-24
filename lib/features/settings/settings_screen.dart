import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double riskLevel = 0.6;
  bool darkMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Settings"),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Text(
              "Done",
              style: TextStyle(color: Colors.blue, fontSize: 16),
            ),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "ALERTS & SENSITIVITY",
            style: TextStyle(color: Colors.grey, letterSpacing: 1),
          ),
          const SizedBox(height: 12),

          // 🔥 Slider Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: _cardStyle(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Risk Alert Threshold",
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 4),
                const Text(
                  "High sensitivity may cause more alerts",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    const Icon(Icons.notifications_off, color: Colors.grey),
                    Expanded(
                      child: Slider(
                        value: riskLevel,
                        onChanged: (value) =>
                            setState(() => riskLevel = value),
                      ),
                    ),
                    const Icon(Icons.notifications, color: Colors.blue),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text("Low", style: TextStyle(color: Colors.grey)),
                    Text("High", style: TextStyle(color: Colors.blue)),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 12),
          const Text(
            "Adjust how sensitive the app is to potential flood risks in your monitored zones.",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          // CONFIG
          const Text(
            "CONFIGURATION",
            style: TextStyle(color: Colors.grey, letterSpacing: 1),
          ),
          const SizedBox(height: 12),

          _tile(
            icon: Icons.flood,
            title: "Disaster Type",
            trailing: "Flood Only 🔒",
          ),

          _tile(
            icon: Icons.location_on,
            title: "Location Settings",
            trailing: "Current Location",
            showArrow: true,
          ),

          const SizedBox(height: 30),

          // APPEARANCE
          const Text(
            "APPEARANCE",
            style: TextStyle(color: Colors.grey, letterSpacing: 1),
          ),
          const SizedBox(height: 12),

          Container(
            decoration: _cardStyle(),
            child: ListTile(
              leading: const Icon(Icons.dark_mode, color: Colors.purple),
              title: const Text("Dark Mode"),
              trailing: Switch(
                value: darkMode,
                onChanged: (val) => setState(() => darkMode = val),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // INFO
          const Text(
            "INFORMATION",
            style: TextStyle(color: Colors.grey, letterSpacing: 1),
          ),
          const SizedBox(height: 12),

          _tile(
            icon: Icons.info,
            title: "About RISKBOX",
            showArrow: true,
          ),

          _tile(
            icon: Icons.privacy_tip,
            title: "Privacy Policy",
            showArrow: true,
          ),

          const SizedBox(height: 40),

          // FOOTER
          Column(
            children: const [
              Icon(Icons.grid_view, size: 60, color: Colors.blue),
              SizedBox(height: 10),
              Text("RISKBOX", style: TextStyle(fontSize: 16)),
              Text(
                "Version 1.0 (MVP)",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          )
        ],
      ),
    );
  }

  // 🔥 Reusable tile
  Widget _tile({
    required IconData icon,
    required String title,
    String? trailing,
    bool showArrow = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: _cardStyle(),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailing != null)
              Text(trailing, style: const TextStyle(color: Colors.grey)),
            if (showArrow)
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardStyle() {
    return BoxDecoration(
      color: const Color(0xFF1A1A1A),
      borderRadius: BorderRadius.circular(16),
    );
  }
}