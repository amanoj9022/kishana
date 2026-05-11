import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class AssistantPage extends StatefulWidget {
  const AssistantPage({super.key});

  @override
  State<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends State<AssistantPage> with TickerProviderStateMixin {
  final _msgController = TextEditingController();
  final _scrollController = ScrollController();
  bool _isListening = false;
  late AnimationController _micPulse;

  final List<_ChatMsg> _messages = [
    _ChatMsg(text: 'Namaste! 🙏 I\'m your AI farming assistant. Ask me anything about crops, diseases, weather, or market prices.', isUser: false),
    _ChatMsg(text: 'My rice leaves have yellow spots, what should I do?', isUser: true),
    _ChatMsg(text: 'Yellow spots on rice leaves could indicate:\n\n🔸 **Bacterial Leaf Blight** — If spots are watery and elongated\n🔸 **Brown Spot** — If spots are oval with brown centers\n🔸 **Nitrogen deficiency** — If yellowing starts from older leaves\n\n📸 Please scan your crop using the Scanner for accurate AI diagnosis. Would you like me to guide you?', isUser: false),
  ];

  @override
  void initState() {
    super.initState();
    _micPulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _msgController.dispose();
    _scrollController.dispose();
    _micPulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(child: _buildChatList()),
            if (_isListening) _buildListeningIndicator(),
            _buildInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))]),
      child: Row(children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(14)),
          child: const Center(child: Icon(Icons.smart_toy_rounded, color: Colors.white, size: 24)),
        ),
        const SizedBox(width: 12),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Kishana AI', style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w700)),
          Text('Online • Ready to help', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.success)),
        ])),
        Container(
          padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)),
          child: const Icon(Icons.translate_rounded, color: AppColors.primary, size: 20),
        ),
      ]),
    );
  }

  Widget _buildChatList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(20),
      itemCount: _messages.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) return _buildSuggestions();
        return _buildMessageBubble(_messages[index - 1]);
      },
    );
  }

  Widget _buildSuggestions() {
    final suggestions = ['Crop disease help', 'Weather forecast', 'Market prices', 'Fertilizer advice'];
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Wrap(
        spacing: 8, runSpacing: 8,
        children: suggestions.map((s) => GestureDetector(
          onTap: () => _sendMessage(s),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(20)),
            child: Text(s, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary)),
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildMessageBubble(_ChatMsg msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
        decoration: BoxDecoration(
          color: msg.isUser ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18), topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(msg.isUser ? 18 : 4),
            bottomRight: Radius.circular(msg.isUser ? 4 : 18),
          ),
          boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            fontFamily: 'Poppins', fontSize: 13, height: 1.5,
            color: msg.isUser ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildListeningIndicator() {
    return AnimatedBuilder(
      animation: _micPulse,
      builder: (context, _) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.error.withOpacity(0.05 + _micPulse.value * 0.05),
            borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.error.withOpacity(0.3)),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.mic, color: AppColors.error, size: 20),
            const SizedBox(width: 8),
            const Text('Listening...', style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.error)),
          ]),
        );
      },
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: AppColors.shadow.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))]),
      child: SafeArea(
        top: false,
        child: Row(children: [
          // Mic button
          GestureDetector(
            onTap: () => setState(() => _isListening = !_isListening),
            child: Container(
              width: 46, height: 46,
              decoration: BoxDecoration(
                color: _isListening ? AppColors.error : AppColors.primarySurface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(_isListening ? Icons.stop_rounded : Icons.mic_rounded,
                color: _isListening ? Colors.white : AppColors.primary, size: 22),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _msgController,
              style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Ask about farming...',
                filled: true, fillColor: AppColors.inputFill,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _sendMessage(_msgController.text),
            child: Container(
              width: 46, height: 46,
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
            ),
          ),
        ]),
      ),
    );
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(_ChatMsg(text: text.trim(), isUser: true));
      _msgController.clear();
      _isListening = false;
    });
    // Simulate AI response
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _messages.add(_ChatMsg(text: 'I understand your concern. Let me analyze this for you... Based on the current weather and crop conditions in your area, I recommend checking for early signs of fungal infection. Would you like to scan your crop?', isUser: false));
        });
      }
    });
  }
}

class _ChatMsg {
  final String text;
  final bool isUser;
  _ChatMsg({required this.text, required this.isUser});
}
