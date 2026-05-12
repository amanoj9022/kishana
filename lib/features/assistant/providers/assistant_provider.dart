import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/ai_service.dart';

/// Chat message model
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

/// Assistant state
class AssistantState {
  final List<ChatMessage> messages;
  final bool isListening;
  final bool isTyping;
  final String? error;

  const AssistantState({
    this.messages = const [],
    this.isListening = false,
    this.isTyping = false,
    this.error,
  });

  AssistantState copyWith({
    List<ChatMessage>? messages,
    bool? isListening,
    bool? isTyping,
    String? error,
  }) {
    return AssistantState(
      messages: messages ?? this.messages,
      isListening: isListening ?? this.isListening,
      isTyping: isTyping ?? this.isTyping,
      error: error,
    );
  }
}

class AssistantNotifier extends StateNotifier<AssistantState> {
  final AiService _aiService;

  AssistantNotifier(this._aiService)
      : super(AssistantState(messages: [
          ChatMessage(
            text: 'Namaste! 🙏 I\'m your AI farming assistant. Ask me anything about crops, diseases, weather, or market prices.',
            isUser: false,
          ),
        ]));

  /// Send a message and get AI response
  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // Add user message
    final userMsg = ChatMessage(text: text.trim(), isUser: true);
    state = state.copyWith(
      messages: [...state.messages, userMsg],
      isTyping: true,
      isListening: false,
    );

    try {
      // Build chat history for context
      final history = state.messages
          .map((m) => {
                'role': m.isUser ? 'user' : 'model',
                'text': m.text,
              })
          .toList();

      final response = await _aiService.chat(text, history: history);

      final aiMsg = ChatMessage(text: response, isUser: false);
      state = state.copyWith(
        messages: [...state.messages, aiMsg],
        isTyping: false,
      );
    } catch (e) {
      // Fallback response
      final fallback = ChatMessage(
        text: 'I understand your concern. Based on the current conditions in your area, I recommend monitoring your crops closely. Would you like to scan your crop for a detailed AI analysis?',
        isUser: false,
      );
      state = state.copyWith(
        messages: [...state.messages, fallback],
        isTyping: false,
      );
    }
  }

  /// Toggle voice listening
  void toggleListening() {
    state = state.copyWith(isListening: !state.isListening);
  }

  /// Clear chat
  void clearChat() {
    state = AssistantState(messages: [
      ChatMessage(
        text: 'Chat cleared. How can I help you today? 🌾',
        isUser: false,
      ),
    ]);
  }
}

/// AI service provider
final aiServiceProvider = Provider<AiService>((ref) {
  return AiService();
});

/// Assistant state provider
final assistantProvider = StateNotifierProvider<AssistantNotifier, AssistantState>((ref) {
  final aiService = ref.watch(aiServiceProvider);
  return AssistantNotifier(aiService);
});
