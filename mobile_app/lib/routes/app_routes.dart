import 'package:flutter/material.dart';

// Import all screens
import '../screens/dcp_login_screen.dart';
import '../screens/control_room_screen.dart';
import '../screens/kaidi_profile_screen.dart';
import '../screens/geofence_breach_screen.dart';
import '../screens/activity_timeline_screen.dart';
import '../screens/upload_evidence_screen.dart';
import '../screens/live_tracking_page.dart';
import '../screens/settings_page.dart';

class AppRoutes {
  // 🔑 Route Names
  static const String login = '/login';
  static const String controlRoom = '/control-room';
  static const String kaidiProfile = '/kaidi-profile';
  static const String geofenceBreach = '/geofence-breach';
  static const String activityTimeline = '/activity-timeline';
  static const String uploadEvidence = '/upload-evidence';
  static const String liveTracking = '/live-tracking';
  static const String settings = '/settings';

  // 🧭 Route Map
  static final Map<String, WidgetBuilder> routes = {
    login: (context) => const DcpLoginScreen(),
    controlRoom: (context) => const ControlRoomScreen(),
    kaidiProfile: (context) => const KaidiProfileScreen(),
    geofenceBreach: (context) => const GeofenceBreachScreen(),
    activityTimeline: (context) => const ActivityTimelineScreen(),
    uploadEvidence: (context) => const UploadEvidenceScreen(),
    liveTracking: (context) => const LiveTrackingPage(),
    settings: (context) => const SettingsPage(),
  };
}
