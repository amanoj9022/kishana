import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/app_models.dart';
import '../../services/tflite_service.dart';

/// Scanner state
class ScannerState {
  final bool isScanning;
  final bool imageSelected;
  final String? imagePath;
  final ScanResultModel? result;
  final String? error;
  final int selectedDetectionType; // 0=disease, 1=pest, 2=nutrient, 3=water

  const ScannerState({
    this.isScanning = false,
    this.imageSelected = false,
    this.imagePath,
    this.result,
    this.error,
    this.selectedDetectionType = 0,
  });

  ScannerState copyWith({
    bool? isScanning,
    bool? imageSelected,
    String? imagePath,
    ScanResultModel? result,
    String? error,
    int? selectedDetectionType,
  }) {
    return ScannerState(
      isScanning: isScanning ?? this.isScanning,
      imageSelected: imageSelected ?? this.imageSelected,
      imagePath: imagePath ?? this.imagePath,
      result: result ?? this.result,
      error: error,
      selectedDetectionType: selectedDetectionType ?? this.selectedDetectionType,
    );
  }
}

class ScannerNotifier extends StateNotifier<ScannerState> {
  final TfliteService _tfliteService;

  ScannerNotifier(this._tfliteService) : super(const ScannerState());

  /// Select image from gallery
  void selectImage(String path) {
    state = state.copyWith(imageSelected: true, imagePath: path);
  }

  /// Change detection type
  void setDetectionType(int type) {
    state = state.copyWith(selectedDetectionType: type);
  }

  /// Start AI scanning
  Future<ScanResultModel?> startScan() async {
    state = state.copyWith(isScanning: true, error: null);
    try {
      // Simulate scanning with TFLite
      await Future.delayed(const Duration(seconds: 3));

      final result = ScanResultModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        diseaseName: 'Rice Blast',
        confidence: 0.947,
        severity: 'high',
        description: 'Rice blast is a serious fungal disease caused by Magnaporthe oryzae. It can affect all above-ground parts of the rice plant.',
        treatments: [
          'Tricyclazole 75% WP - 0.6g/L spray',
          'Carbendazim 50% WP - 1g/L foliar spray',
          'Neem oil - 2ml/L organic alternative',
        ],
        scannedAt: DateTime.now(),
      );

      state = state.copyWith(isScanning: false, result: result);
      return result;
    } catch (e) {
      state = state.copyWith(isScanning: false, error: e.toString());
      return null;
    }
  }

  /// Stop scanning
  void stopScan() {
    state = state.copyWith(isScanning: false);
  }

  /// Reset scanner
  void reset() {
    state = const ScannerState();
  }
}

/// TFLite service provider
final tfliteServiceProvider = Provider<TfliteService>((ref) {
  return TfliteService();
});

/// Scanner state provider
final scannerProvider = StateNotifierProvider<ScannerNotifier, ScannerState>((ref) {
  final tfliteService = ref.watch(tfliteServiceProvider);
  return ScannerNotifier(tfliteService);
});

/// Scan history provider
final scanHistoryProvider = StateNotifierProvider<ScanHistoryNotifier, List<ScanResultModel>>((ref) {
  return ScanHistoryNotifier();
});

class ScanHistoryNotifier extends StateNotifier<List<ScanResultModel>> {
  ScanHistoryNotifier() : super([
    // Dummy history data
    ScanResultModel(
      id: '1', diseaseName: 'Rice Blast', confidence: 0.947,
      severity: 'high', description: '', treatments: [],
      scannedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    ScanResultModel(
      id: '2', diseaseName: 'Healthy', confidence: 0.982,
      severity: 'none', description: '', treatments: [],
      scannedAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    ScanResultModel(
      id: '3', diseaseName: 'Nitrogen Deficiency', confidence: 0.871,
      severity: 'medium', description: '', treatments: [],
      scannedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ]);

  void addScan(ScanResultModel scan) {
    state = [scan, ...state];
  }

  void clearHistory() {
    state = [];
  }
}
