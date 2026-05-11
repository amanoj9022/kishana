/// Firebase configuration placeholder
/// Follow setup guide in README.md to configure Firebase
class FirebaseConfig {
  static const bool isConfigured = false;

  // Firebase project settings - update after running flutterfire configure
  static const String projectId = 'kishana-app';
  static const String storageBucket = 'kishana-app.appspot.com';

  // Firestore indexes needed:
  // - scans: userId (ASC) + scannedAt (DESC)
  // - alerts: location (GEO) + reportedAt (DESC)
  // - products: category (ASC) + rating (DESC)
  // - orders: userId (ASC) + createdAt (DESC)
}
