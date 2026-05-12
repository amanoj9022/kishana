import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/weather_service.dart';

/// Weather state
class WeatherState {
  final bool isLoading;
  final double temperature;
  final double humidity;
  final double windSpeed;
  final double soilMoisture;
  final String condition;
  final String location;
  final String? error;

  const WeatherState({
    this.isLoading = false,
    this.temperature = 28,
    this.humidity = 72,
    this.windSpeed = 12,
    this.soilMoisture = 65,
    this.condition = 'Partly Cloudy',
    this.location = 'Hubli, Karnataka',
    this.error,
  });

  WeatherState copyWith({
    bool? isLoading,
    double? temperature,
    double? humidity,
    double? windSpeed,
    double? soilMoisture,
    String? condition,
    String? location,
    String? error,
  }) {
    return WeatherState(
      isLoading: isLoading ?? this.isLoading,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      windSpeed: windSpeed ?? this.windSpeed,
      soilMoisture: soilMoisture ?? this.soilMoisture,
      condition: condition ?? this.condition,
      location: location ?? this.location,
      error: error,
    );
  }
}

class WeatherNotifier extends StateNotifier<WeatherState> {
  final WeatherService _weatherService;

  WeatherNotifier(this._weatherService) : super(const WeatherState());

  /// Fetch current weather
  Future<void> fetchWeather({double lat = 15.3647, double lon = 75.1240}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final data = await _weatherService.getCurrentWeather(lat, lon);
      state = state.copyWith(
        isLoading: false,
        temperature: (data['main']?['temp'] as num?)?.toDouble() ?? 28.0,
        humidity: (data['main']?['humidity'] as num?)?.toDouble() ?? 72.0,
        windSpeed: (data['wind']?['speed'] as num?)?.toDouble() ?? 12.0,
        condition: (data['weather'] as List<dynamic>?)?.firstOrNull?['description']?.toString() ?? 'Clear',
        location: data['name']?.toString() ?? 'Unknown',
      );
    } catch (e) {
      // Use dummy data on error
      state = state.copyWith(isLoading: false);
    }
  }
}

/// Weather service provider
final weatherServiceProvider = Provider<WeatherService>((ref) {
  return WeatherService();
});

/// Weather state provider
final weatherProvider = StateNotifierProvider<WeatherNotifier, WeatherState>((ref) {
  final service = ref.watch(weatherServiceProvider);
  return WeatherNotifier(service);
});

/// Disease forecast data
class DiseaseRisk {
  final String diseaseName;
  final double probability;
  final String riskLevel;
  final String timeframe;
  final String description;

  const DiseaseRisk({
    required this.diseaseName,
    required this.probability,
    required this.riskLevel,
    required this.timeframe,
    required this.description,
  });
}

/// Disease forecast provider (computed from weather)
final diseaseForecastProvider = Provider<List<DiseaseRisk>>((ref) {
  final weather = ref.watch(weatherProvider);

  // Simple rule-based prediction based on weather
  final risks = <DiseaseRisk>[];

  if (weather.humidity > 70 && weather.temperature > 25) {
    risks.add(DiseaseRisk(
      diseaseName: 'Rice Blast',
      probability: 0.78,
      riskLevel: 'High',
      timeframe: 'Next 3 days',
      description: 'High humidity and warm temperatures favor blast development',
    ));
  }

  if (weather.humidity > 60) {
    risks.add(DiseaseRisk(
      diseaseName: 'Bacterial Leaf Blight',
      probability: 0.45,
      riskLevel: 'Medium',
      timeframe: 'Next 5 days',
      description: 'Monitor humidity levels closely',
    ));
  }

  risks.add(DiseaseRisk(
    diseaseName: 'Brown Spot',
    probability: 0.15,
    riskLevel: 'Low',
    timeframe: 'Next 10 days',
    description: 'Current conditions unfavorable for brown spot',
  ));

  return risks;
});
