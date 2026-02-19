import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class ActivityTimelineScreen extends StatelessWidget {
  const ActivityTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F3C88),
        elevation: 0,
        title: const Text(
          "Activity Timeline",
          style: TextStyle(fontSize: 18),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HEADER USER INFO
            Row(
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=12",
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Arun Kumar (Tadipaar)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Today, 14 Oct 2023",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// TIMELINE
            Expanded(
              child: ListView(
                children: const [

                  _TimelineItem(
                    time: "18:30",
                    title: "Check-in",
                    subtitle: "Biometric Verification",
                    description:
                        "Verified at Bandra Police Station. Officer on duty: PSI Jadhav.",
                    color: Colors.green,
                  ),

                  _TimelineItem(
                    time: "14:15",
                    title: "System",
                    subtitle: "Location Update",
                    description:
                        "Routine GPS Ping. Coordinates: 19.0760° N, 72.8777° E",
                    color: Colors.blue,
                  ),

                  _TimelineItem(
                    time: "10:00",
                    title: "Warning",
                    subtitle: "Battery Low Alert",
                    description:
                        "Device battery below 15%, SMS sent to subject.",
                    color: Colors.orange,
                  ),

                  _TimelineItem(
                    time: "08:00",
                    title: "System",
                    subtitle: "Day Started",
                    description: "Tracking activated.",
                    color: Colors.grey,
                  ),
                ],
              ),
            ),

            /// UPLOAD EVIDENCE BUTTON
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.uploadEvidence,
                  );
                },
                icon: const Icon(Icons.upload_file),
                label: const Text("UPLOAD EVIDENCE"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1F3C88),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// TIMELINE ITEM
class _TimelineItem extends StatelessWidget {
  final String time;
  final String title;
  final String subtitle;
  final String description;
  final Color color;

  const _TimelineItem({
    required this.time,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// TIME & DOT
        Column(
          children: [
            Text(
              time,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 2,
              height: 60,
              color: Colors.grey.shade300,
            ),
          ],
        ),

        const SizedBox(width: 16),

        /// CONTENT
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$title • $subtitle",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
