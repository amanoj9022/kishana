import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/app_models.dart';

/// Alerts state
class AlertsState {
  final bool isLoading;
  final List<AlertModel> alerts;
  final String? error;
  final int selectedTab; // 0=Active, 1=History

  const AlertsState({
    this.isLoading = false,
    this.alerts = const [],
    this.error,
    this.selectedTab = 0,
  });

  AlertsState copyWith({
    bool? isLoading,
    List<AlertModel>? alerts,
    String? error,
    int? selectedTab,
  }) {
    return AlertsState(
      isLoading: isLoading ?? this.isLoading,
      alerts: alerts ?? this.alerts,
      error: error,
      selectedTab: selectedTab ?? this.selectedTab,
    );
  }
}

class AlertsNotifier extends StateNotifier<AlertsState> {
  AlertsNotifier() : super(AlertsState(alerts: _dummyAlerts));

  /// Fetch nearby alerts
  Future<void> fetchAlerts({double lat = 15.3647, double lon = 75.1240}) async {
    state = state.copyWith(isLoading: true);
    try {
      // TODO: Fetch from Firestore with geo queries
      await Future.delayed(const Duration(seconds: 1));
      state = state.copyWith(isLoading: false, alerts: _dummyAlerts);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Report a new alert
  Future<void> reportAlert({
    required String diseaseName,
    required String description,
    required double lat,
    required double lon,
  }) async {
    // TODO: Upload to Firestore
    final newAlert = AlertModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      diseaseName: diseaseName,
      location: 'Your Location',
      latitude: lat,
      longitude: lon,
      severity: 'medium',
      description: description,
      distanceKm: 0,
      reportedAt: DateTime.now(),
    );
    state = state.copyWith(alerts: [newAlert, ...state.alerts]);
  }

  void setTab(int tab) {
    state = state.copyWith(selectedTab: tab);
  }
}

/// Dummy alerts for development
final _dummyAlerts = [
  AlertModel(
    id: '1',
    diseaseName: 'Rice Blast',
    location: 'Dharwad, KA',
    latitude: 15.4589,
    longitude: 75.0078,
    severity: 'high',
    description: 'Multiple reports of rice blast in the region. High humidity observed.',
    distanceKm: 12.5,
    reportedAt: DateTime.now().subtract(const Duration(hours: 3)),
  ),
  AlertModel(
    id: '2',
    diseaseName: 'Bacterial Blight',
    location: 'Hubli, KA',
    latitude: 15.3647,
    longitude: 75.1240,
    severity: 'medium',
    description: 'Moderate risk in irrigated rice fields.',
    distanceKm: 5.2,
    reportedAt: DateTime.now().subtract(const Duration(hours: 8)),
  ),
  AlertModel(
    id: '3',
    diseaseName: 'Fall Armyworm',
    location: 'Gadag, KA',
    latitude: 15.4200,
    longitude: 75.6500,
    severity: 'critical',
    description: 'Severe infestation reported in maize crops.',
    distanceKm: 28.0,
    reportedAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
];

/// Alerts provider
final alertsProvider = StateNotifierProvider<AlertsNotifier, AlertsState>((ref) {
  return AlertsNotifier();
});

/// Active alerts count (for badge)
final activeAlertCountProvider = Provider<int>((ref) {
  final alerts = ref.watch(alertsProvider);
  return alerts.alerts.where((a) =>
    a.severity == 'high' || a.severity == 'critical'
  ).length;
});
