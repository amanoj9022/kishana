import 'package:dio/dio.dart';
import '../core/constants/app_constants.dart';

/// Weather API service using OpenWeatherMap
class WeatherService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: AppConstants.weatherBaseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  /// Fetch current weather data
  Future<Map<String, dynamic>> getCurrentWeather(double lat, double lon) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/weather', queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': AppConstants.weatherApiKey,
        'units': 'metric',
      });
      return response.data ?? {};
    } catch (e) {
      throw Exception('Failed to fetch weather: $e');
    }
  }

  /// Fetch 7-day forecast
  Future<Map<String, dynamic>> getForecast(double lat, double lon) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/forecast', queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': AppConstants.weatherApiKey,
        'units': 'metric',
      });
      return response.data ?? {};
    } catch (e) {
      throw Exception('Failed to fetch forecast: $e');
    }
  }
}
