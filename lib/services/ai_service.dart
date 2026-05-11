import 'package:dio/dio.dart';
import '../core/constants/app_constants.dart';

/// AI Service for Gemini/OpenAI integration
class AiService {
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  ));

  /// Analyze crop image using Gemini Vision API
  Future<Map<String, dynamic>> analyzeCropImage(String base64Image) async {
    try {
      final response = await _dio.post(
        '${AppConstants.geminiBaseUrl}/models/gemini-1.5-flash:generateContent',
        queryParameters: {'key': AppConstants.geminiApiKey},
        data: {
          'contents': [
            {
              'parts': [
                {
                  'text': 'Analyze this crop image. Detect any diseases, pest attacks, nutrient deficiency, or water stress. Provide: disease name, confidence score, severity (low/medium/high/critical), description, and treatment recommendations in JSON format.',
                },
                {
                  'inline_data': {
                    'mime_type': 'image/jpeg',
                    'data': base64Image,
                  },
                },
              ],
            },
          ],
          'generationConfig': {
            'temperature': 0.3,
            'maxOutputTokens': 2048,
          },
        },
      );
      return response.data;
    } catch (e) {
      throw Exception('AI analysis failed: $e');
    }
  }

  /// Chat with AI assistant
  Future<String> chat(String message, {List<Map<String, String>>? history}) async {
    try {
      final contents = <Map<String, dynamic>>[];
      if (history != null) {
        for (final msg in history) {
          contents.add({
            'role': msg['role'],
            'parts': [{'text': msg['text']}],
          });
        }
      }
      contents.add({
        'role': 'user',
        'parts': [{'text': message}],
      });

      final response = await _dio.post(
        '${AppConstants.geminiBaseUrl}/models/gemini-1.5-flash:generateContent',
        queryParameters: {'key': AppConstants.geminiApiKey},
        data: {
          'contents': contents,
          'systemInstruction': {
            'parts': [
              {
                'text': 'You are Kishana AI, an expert agriculture assistant for Indian farmers. Provide practical, actionable advice about crops, diseases, weather, market prices, and farming techniques. Be concise and farmer-friendly. Support Hindi farming terminology when appropriate.',
              },
            ],
          },
        },
      );

      final candidates = response.data['candidates'] as List;
      if (candidates.isNotEmpty) {
        return candidates[0]['content']['parts'][0]['text'] ?? 'No response';
      }
      return 'Sorry, I could not process your request.';
    } catch (e) {
      throw Exception('Chat failed: $e');
    }
  }

  /// Predict disease risk based on weather data
  Future<Map<String, dynamic>> predictDiseaseRisk({
    required double temperature,
    required double humidity,
    required double windSpeed,
    required double soilMoisture,
    required String cropType,
  }) async {
    try {
      final response = await _dio.post(
        '${AppConstants.geminiBaseUrl}/models/gemini-1.5-flash:generateContent',
        queryParameters: {'key': AppConstants.geminiApiKey},
        data: {
          'contents': [
            {
              'parts': [
                {
                  'text': '''Based on these conditions, predict disease risks for the next 3-10 days:
                    - Temperature: ${temperature}°C
                    - Humidity: ${humidity}%
                    - Wind Speed: ${windSpeed} km/h
                    - Soil Moisture: ${soilMoisture}%
                    - Crop: $cropType
                    Provide disease names, probability percentages, risk levels, and preventive measures in JSON format.''',
                },
              ],
            },
          ],
        },
      );
      return response.data;
    } catch (e) {
      throw Exception('Prediction failed: $e');
    }
  }
}
