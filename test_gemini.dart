import 'package:dio/dio.dart';

void main() async {
  final dio = Dio();
  try {
    final response = await dio.post(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent',
      queryParameters: {'key': 'AIzaSyBEWItn2zUjIaJ9PG1PA61a8SyTTCS3LFU'},
      data: {
        'contents': [
          {
            'parts': [
              {'text': 'Hello'}
            ]
          }
        ]
      },
    );
    print('SUCCESS: \${response.statusCode}');
    print(response.data);
  } on DioException catch (e) {
    print('DIO ERROR: \${e.response?.statusCode}');
    print(e.response?.data);
  } catch (e) {
    print('ERROR: $e');
  }
}
