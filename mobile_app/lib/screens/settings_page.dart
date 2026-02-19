import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool biometricEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1C3F),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔹 Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Settings",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "System Config & Access",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            /// 🔹 Main Card
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F7FB),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// 🔹 ACCOUNT
                    _sectionTitle("ACCOUNT"),
                    _card(
                      children: [
                        _tile(
                          icon: Icons.person,
                          title: "Profile Settings",
                          subtitle: "Update badge info, contact",
                          trailing: Icons.chevron_right,
                        ),
                        _divider(),
                        SwitchListTile(
                          secondary: const Icon(Icons.fingerprint, color: Colors.blue),
                          title: const Text("Biometric Login"),
                          subtitle: const Text("Enabled"),
                          value: biometricEnabled,
                          activeThumbColor: Colors.green,
                          onChanged: (value) {
                            setState(() {
                              biometricEnabled = value;
                            });
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    /// 🔹 SYSTEM
                    _sectionTitle("SYSTEM"),
                    _card(
                      children: [
                        _tile(
                          icon: Icons.notifications,
                          title: "Notifications",
                          subtitle: "High priority alerts only",
                          trailing: Icons.chevron_right,
                        ),
                        _divider(),
                        _tile(
                          icon: Icons.cloud_sync,
                          title: "Offline Data Sync",
                          subtitle: "Last synced: 10 mins ago",
                          trailing: Icons.sync,
                          trailingColor: Colors.blue,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    /// 🔹 LOGOUT
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "LOGOUT",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),

                    const Spacer(),

                    /// 🔹 Footer
                    Center(
                      child: Column(
                        children: const [
                          Text(
                            "VERSION 4.2.0 (OFFICIAL BUILD)",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "GOVT OF INDIA PROPERTY",
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Section Title
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// 🔹 Card Wrapper
  Widget _card({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(children: children),
    );
  }

  /// 🔹 List Tile
  Widget _tile({
    required IconData icon,
    required String title,
    required String subtitle,
    required IconData trailing,
    Color trailingColor = Colors.grey,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.withOpacity(0.1),
        child: Icon(icon, color: Colors.blue),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(trailing, color: trailingColor),
    );
  }

  /// 🔹 Divider
  Widget _divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1),
    );
  }
}
