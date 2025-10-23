import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AIService {
  final Dio _dio = Dio();

  // OpenAI GPT-4o-mini (Fast & Affordable)
  Future<String> sendToOpenAI({
    required String message,
    required List<Map<String, String>> history,
  }) async {
    try {
      final response = await _dio.post(
        'https://api.openai.com/v1/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer ${dotenv.env['OPENAI_API_KEY']}',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': 'gpt-4o-mini',
          'messages': [
            {'role': 'system', 'content': 'You are a helpful AI tutor for students. Provide clear, educational responses.'},
            ...history,
            {'role': 'user', 'content': message},
          ],
          'temperature': 0.7,
          'max_tokens': 1000,
        },
      );
      return response.data['choices'][0]['message']['content'];
    } on DioException catch (e) {
      return _handleError(e, 'OpenAI');
    }
  }

  // Google Gemini Pro
  Future<String> sendToGemini({
    required String message,
    required List<Map<String, String>> history,
  }) async {
    try {
      final response = await _dio.post(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
        queryParameters: {
          'key': dotenv.env['GOOGLE_API_KEY'],
        },
        data: {
          'contents': [
            {
              'parts': [
                {'text': message}
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 1000,
          }
        },
      );
      return response.data['candidates'][0]['content']['parts'][0]['text'];
    } on DioException catch (e) {
      return _handleError(e, 'Gemini');
    }
  }

  // Claude API (Anthropic)
  Future<String> sendToClaude({
    required String message,
    required List<Map<String, String>> history,
  }) async {
    try {
      final response = await _dio.post(
        'https://api.anthropic.com/v1/messages',
        options: Options(
          headers: {
            'x-api-key': dotenv.env['ANTHROPIC_API_KEY'],
            'anthropic-version': '2023-06-01',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': 'claude-3-haiku-20240307',
          'messages': [
            ...history,
            {'role': 'user', 'content': message},
          ],
          'max_tokens': 1000,
        },
      );
      return response.data['content'][0]['text'];
    } on DioException catch (e) {
      return _handleError(e, 'Claude');
    }
  }

  // Generic send based on AI type
  Future<String> sendMessage({
    required String aiType,
    required String message,
    required List<Map<String, String>> history,
  }) async {
    switch (aiType) {
      case 'chatgpt':
        return await sendToOpenAI(message: message, history: history);
      case 'gemini':
        return await sendToGemini(message: message, history: history);
      case 'claude':
        return await sendToClaude(message: message, history: history);
      case 'perplexity':
        return 'Perplexity API integration coming soon!';
      case 'grok':
        return 'Grok API is not publicly available yet. Try other AI assistants!';
      default:
        return 'Unknown AI type';
    }
  }

  String _handleError(DioException e, String provider) {
    if (e.response?.statusCode == 401) {
      return '❌ $provider API key is invalid. Please check your .env file.';
    } else if (e.response?.statusCode == 429) {
      return '⚠️ $provider rate limit exceeded. Please try again in a few minutes.';
    } else if (e.type == DioExceptionType.connectionTimeout) {
      return '🔌 Connection timeout. Please check your internet connection.';
    } else {
      return '❌ Error: ${e.message ?? "Unknown error occurred"}';
    }
  }
}
