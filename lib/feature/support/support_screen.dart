import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_scaffold.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _loadInitialMessage();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _loadInitialMessage() {
    _messages.add(
      ChatMessage(
        text: "Hello! we're here to help and will be with you shortly",
        isFromSupport: true,
        timestamp: DateTime.now(),
      ),
    );
    setState(() {
      _isInitialized = true;
    });
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final message = _messageController.text.trim();
    _messages.add(
      ChatMessage(
        text: message,
        isFromSupport: false,
        timestamp: DateTime.now(),
      ),
    );

    _messageController.clear();
    setState(() {});

    // Simulate support response
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _messages.add(
          ChatMessage(
            text: "Thank you for your message. Our support team will get back to you soon.",
            isFromSupport: true,
            timestamp: DateTime.now(),
          ),
        );
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Message',
      body: Column(
        children: [
          if (!_isInitialized) _buildWelcomeMessage(),
          Expanded(
            child: _buildChatArea(),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildWelcomeMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen,
              borderRadius: BorderRadius.circular(AppTheme.radius20),
            ),
            child: const Icon(
              Icons.headset_mic,
              color: AppTheme.surface,
              size: 30,
            ),
          ),
          const SizedBox(height: AppTheme.spacing16),
          Text(
            'Macky\'s Food support',
            style: AppTheme.headline4,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            'Need help with your order or have a question? Start a conversation, and we\'ll be glad to assist!',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildChatArea() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return _buildMessageBubble(message);
      },
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spacing12),
      child: Row(
        mainAxisAlignment: message.isFromSupport
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: [
          if (message.isFromSupport) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(AppTheme.radius16),
              ),
              child: const Icon(
                Icons.headset_mic,
                color: AppTheme.surface,
                size: 16,
              ),
            ),
            const SizedBox(width: AppTheme.spacing8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacing12,
                vertical: AppTheme.spacing8,
              ),
              decoration: BoxDecoration(
                color: message.isFromSupport
                    ? AppTheme.surface
                    : AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(AppTheme.radius12),
                boxShadow: AppTheme.cardShadow,
              ),
              child: Text(
                message.text,
                style: AppTheme.body2.copyWith(
                  color: message.isFromSupport
                      ? AppTheme.textPrimary
                      : AppTheme.surface,
                ),
              ),
            ),
          ),
          if (!message.isFromSupport) ...[
            const SizedBox(width: AppTheme.spacing8),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(AppTheme.radius16),
              ),
              child: const Icon(
                Icons.person,
                color: AppTheme.surface,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Write a message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radius20),
                  borderSide: const BorderSide(color: AppTheme.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radius20),
                  borderSide: const BorderSide(color: AppTheme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radius20),
                  borderSide: const BorderSide(color: AppTheme.primaryGreen),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacing16,
                  vertical: AppTheme.spacing12,
                ),
              ),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: AppTheme.spacing12),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen,
              borderRadius: BorderRadius.circular(AppTheme.radius24),
            ),
            child: IconButton(
              onPressed: _sendMessage,
              icon: const Icon(
                Icons.send,
                color: AppTheme.surface,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isFromSupport;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isFromSupport,
    required this.timestamp,
  });
} 