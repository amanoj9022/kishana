import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/app_models.dart';
import 'dart:convert';
import '../../../models/app_models.dart';
import '../../../services/tflite_service.dart';
import '../../../services/ai_service.dart';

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
  final AiService _aiService;

  ScannerNotifier(this._tfliteService, this._aiService) : super(const ScannerState());

  /// Select image from gallery
  void selectImage(String path) {
    state = state.copyWith(imageSelected: true, imagePath: path);
  }

  /// Change detection type
  void setDetectionType(int type) {
    state = state.copyWith(selectedDetectionType: type);
  }

  /// Start AI scanning
  Future<ScanResultModel?> startScan(String base64Image) async {
    state = state.copyWith(isScanning: true, error: null);
    try {
      final response = await _aiService.analyzeCropImage(base64Image);
      
      final candidates = response['candidates'] as List?;
      if (candidates != null && candidates.isNotEmpty) {
        String text = candidates[0]['content']?['parts']?[0]?['text']?.toString() ?? '';
        text = text.replaceAll('```json', '').replaceAll('```', '').trim();
        
        final Map<String, dynamic> data = jsonDecode(text);
        
        if (data.containsKey('error')) {
          state = state.copyWith(isScanning: false, error: data['error']);
          return null;
        }

        double parsedConfidence = 0.0;
        final confData = data['confidence'];
        if (confData is num) {
          parsedConfidence = confData.toDouble();
        } else if (confData is String) {
          // If Gemini accidentally gives a string like "high", default to 0.85, else parse it
          parsedConfidence = double.tryParse(confData.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.85;
        }

        final result = ScanResultModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          diseaseName: data['diseaseName']?.toString() ?? 'Unknown',
          confidence: parsedConfidence,
          severity: data['severity']?.toString() ?? 'unknown',
          description: data['description']?.toString() ?? '',
          treatments: (data['treatments'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
          scannedAt: DateTime.now(),
        );

        state = state.copyWith(isScanning: false, result: result);
        return result;
      }
      
      state = state.copyWith(isScanning: false, error: "Failed to analyze image. Please try again.");
      return null;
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

/// Ai service provider
final aiServiceProvider = Provider<AiService>((ref) {
  return AiService();
});

/// Scanner state provider
final scannerProvider = StateNotifierProvider<ScannerNotifier, ScannerState>((ref) {
  final tfliteService = ref.watch(tfliteServiceProvider);
  final aiService = ref.watch(aiServiceProvider);
  return ScannerNotifier(tfliteService, aiService);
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
