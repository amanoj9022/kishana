import 'package:intl/intl.dart';

/// Utility helpers used across the app
class AppUtils {
  AppUtils._();

  /// Format price with ₹ symbol
  static String formatPrice(double price) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );
    return formatter.format(price);
  }

  /// Format date to readable string
  static String formatDate(DateTime date) {
    return DateFormat('MMM d, yyyy').format(date);
  }

  /// Format date to relative time (e.g., "2h ago")
  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return DateFormat('MMM d').format(date);
  }

  /// Get greeting based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning! ☀️';
    if (hour < 17) return 'Good Afternoon! 🌤️';
    if (hour < 21) return 'Good Evening! 🌅';
    return 'Good Night! 🌙';
  }

  /// Get severity color
  static int getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'low':
        return 0xFF66BB6A;
      case 'medium':
        return 0xFFFFA726;
      case 'high':
        return 0xFFEF5350;
      case 'critical':
        return 0xFFB71C1C;
      default:
        return 0xFF9E9E9E;
    }
  }

  /// Get weather emoji
  static String getWeatherEmoji(String condition) {
    final lower = condition.toLowerCase();
    if (lower.contains('clear') || lower.contains('sunny')) return '☀️';
    if (lower.contains('cloud')) return '⛅';
    if (lower.contains('rain')) return '🌧️';
    if (lower.contains('thunder')) return '⛈️';
    if (lower.contains('snow')) return '❄️';
    if (lower.contains('fog') || lower.contains('mist')) return '🌫️';
    return '🌤️';
  }

  /// Validate phone number (Indian)
  static bool isValidPhone(String phone) {
    return RegExp(r'^[6-9]\d{9}$').hasMatch(phone);
  }

  /// Validate email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Truncate text
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Calculate discount percentage
  static int discountPercent(double original, double current) {
    if (original <= 0) return 0;
    return ((original - current) / original * 100).round();
  }
}
