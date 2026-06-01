import 'package:flutter/material.dart';

import 'package:smart_village_backend/services/ai_chat_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/chat_bubble.dart';
import '../../widgets/info_card.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _ai = const AiChatService();
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text: 'Halo, saya asisten AI Smart Village. Ada yang bisa dibantu?',
      isMe: false,
    ),
  ];
  bool _isTyping = false;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _send([String? customText]) async {
    final message = (customText ?? _messageController.text).trim();
    if (message.isEmpty || _isTyping) return;

    setState(() {
      _messages.add(_ChatMessage(text: message, isMe: true));
      _messageController.clear();
      _isTyping = true;
    });
    _scrollToBottom();

    final answer = await _ai.answer(message);
    if (!mounted) return;

    setState(() {
      _messages.add(_ChatMessage(text: answer, isMe: false));
      _isTyping = false;
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: InfoCard(
            title: 'Chat Kami + AI',
            description:
                'Asisten otomatis siap menjawab layanan desa, akun, '
                'pengaduan, survey, kependudukan, dan lokasi.',
            icon: Icons.smart_toy_outlined,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _SuggestionChip(
                label: 'Surat domisili',
                onTap: () => _send('Bagaimana cara mengurus surat domisili?'),
              ),
              _SuggestionChip(
                label: 'KK',
                onTap: () => _send('Bagaimana mengurus Kartu Keluarga?'),
              ),
              _SuggestionChip(
                label: 'Pengaduan',
                onTap: () => _send('Bagaimana cara membuat pengaduan?'),
              ),
              _SuggestionChip(
                label: 'Layanan kesehatan',
                onTap: () =>
                    _send('Bagaimana cara menggunakan layanan kesehatan desa?'),
              ),
              _SuggestionChip(
                label: 'Bansos',
                onTap: () => _send('Bagaimana cara mendaftar bantuan sosial?'),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppTheme.border),
            ),
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              children: [
                for (final message in _messages)
                  ChatBubble(text: message.text, isMe: message.isMe),
                if (_isTyping)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: ChatBubble(
                      text: 'AI sedang mengetik...',
                      isMe: false,
                    ),
                  ),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: const InputDecoration(
                        hintText: 'Tanya layanan desa...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: _send,
                    icon: const Icon(
                      Icons.send_rounded,
                      color: AppTheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      backgroundColor: const Color(0xFFF3FAF9),
      onPressed: onTap,
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.text, required this.isMe});

  final String text;
  final bool isMe;
}
