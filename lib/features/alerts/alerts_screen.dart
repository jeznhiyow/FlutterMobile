import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF08131F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF08131F),
        elevation: 0,
        title: const Text(
          "Notifications",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.settings),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _toggleTabs(),
          const SizedBox(height: 20),

          _alertCard(
            color: Colors.red,
            icon: Icons.flood,
            title: "Flood risk High",
            desc:
                "Local river levels rising. Avoid low-lying areas and prepare for potential evacuation.",
            time: "6:30 PM",
            tag: "CRITICAL",
          ),

          _alertCard(
            color: Colors.blue,
            icon: Icons.cloud,
            title: "Heavy Rainfall",
            desc:
                "Starting in 1 hour. Visibility may be reduced on highways.",
            time: "5:15 PM",
          ),

          _alertCard(
            color: Colors.green,
            icon: Icons.check_circle,
            title: "All Clear",
            desc: "Wind advisory has ended. Conditions are stable.",
            time: "2:00 PM",
          ),

          const SizedBox(height: 30),

          const Center(
            child: Text(
              "YESTERDAY",
              style: TextStyle(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 20),

          _alertCard(
            color: Colors.orange,
            icon: Icons.air,
            title: "Strong Winds",
            desc: "Gusts up to 45mph expected in the valley.",
            time: "Yesterday",
          ),

          const SizedBox(height: 40),

          const Center(
            child: Text(
              "No earlier notifications",
              style: TextStyle(color: Colors.grey),
            ),
          )
        ],
      ),
    );
  }

  Widget _toggleTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF2E3F50),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(child: Text("Today")),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                "Past Week",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _alertCard({
    required Color color,
    required IconData icon,
    required String title,
    required String desc,
    required String time,
    String? tag,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF122334),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 120,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            if (tag != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.red.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  tag,
                                  style: const TextStyle(
                                      color: Colors.red, fontSize: 12),
                                ),
                              )
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          desc,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.access_time,
                                size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              time,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            if (tag != null)
                              const Text(
                                "View Map →",
                                style: TextStyle(color: Colors.blue),
                              )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}