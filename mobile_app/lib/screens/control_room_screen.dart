import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class ControlRoomScreen extends StatelessWidget {
  const ControlRoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF1F3C88),
        elevation: 0,
        toolbarHeight: 90,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "WELCOME, DCP SHARMA",
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
            SizedBox(height: 4),
            Text(
              "Control Room",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),

        /// 🔹 ACTION ICONS
        actions: [
          /// ⚙️ SETTINGS
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),

          /// 🔔 NOTIFICATIONS
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.geofenceBreach);
              },
              child: const CircleAvatar(
                backgroundColor: Colors.white24,
                child: Icon(Icons.notifications, color: Colors.white),
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔹 STAT CARDS
            Row(
              children: [
                _statCard(
                  context,
                  "TOTAL TADIPAAR",
                  "142",
                  Colors.blue,
                  AppRoutes.kaidiProfile,
                ),
                const SizedBox(width: 12),
                _statCard(
                  context,
                  "VIOLATIONS",
                  "05",
                  Colors.red,
                  AppRoutes.geofenceBreach,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _statCard(
                  context,
                  "ACTIVE ALERTS",
                  "12",
                  Colors.orange,
                  AppRoutes.geofenceBreach,
                ),
                const SizedBox(width: 12),
                _statCard(
                  context,
                  "OFFICERS ACTIVE",
                  "28",
                  Colors.green,
                  AppRoutes.activityTimeline,
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// 🔹 RECENT VIOLATIONS
            const Text(
              "RECENT VIOLATIONS",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 12),

            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.activityTimeline);
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1F1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage(
                        "https://i.pravatar.cc/150?img=3",
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Raju Silva",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Geofence Breach · 2m ago",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// 🔹 TRACK → KAIDI PROFILE
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.kaidiProfile,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1F3C88),
                      ),
                      child: const Text("TRACK"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// 🔹 LIVE MAP
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDF4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.liveTracking,
                    );
                  },
                  icon: const Icon(Icons.map),
                  label: const Text("View Live Map"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1F3C88),
                    elevation: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 STAT CARD (CLICKABLE)
  Widget _statCard(
    BuildContext context,
    String title,
    String value,
    Color color,
    String route,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3),
              )
            ],
            border: Border(
              left: BorderSide(color: color, width: 4),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
