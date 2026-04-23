import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _msgCtrl = TextEditingController();
  final _scroll = ScrollController();
  final List<Map<String, String>> _messages = List.from(DummyData.chatMessages);
  bool _typing = false;

  final _suggestions = [
    'يتابن ضرم صيخشت',
    'يلزنم دامس لضفأ',
    'كيتابن ةياعر فيك',
    'تابن فرعا',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Directionality(textDirection: TextDirection.rtl,
          child: Column(children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 10, offset: const Offset(0, 2))]),
              child: Row(children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF43A047)]),
                    borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.psychology_rounded, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('المساعد النباتي الذكي', style: GoogleFonts.cairo(
                    fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.textDark)),
                  Row(children: [
                    Container(width: 8, height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.green, shape: BoxShape.circle)),
                    const SizedBox(width: 4),
                    Text('متاح 24 ساعة', style: GoogleFonts.cairo(
                      color: Colors.green, fontSize: 11)),
                  ]),
                ])),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: AppColors.textLight),
                  onPressed: () {},
                ),
              ]),
            ),
            // Messages
            Expanded(child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_typing ? 1 : 0),
              itemBuilder: (_, i) {
                if (i == _messages.length) return _typingIndicator();
                final msg = _messages[i];
                final isBot = msg['role'] == 'bot';
                return _messageBubble(msg['text']!, isBot);
              },
            )),
            // Suggestions
            if (_messages.length <= 3)
              SizedBox(
                height: 46,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  itemCount: _suggestions.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) => GestureDetector(
                    onTap: () => _sendMessage(_suggestions[i]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.accentLight,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3))),
                      child: Text(_suggestions[i], style: GoogleFonts.cairo(
                        color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            // Input
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12, offset: const Offset(0, -4))]),
              child: Row(children: [
                Expanded(child: TextField(
                  controller: _msgCtrl,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    hintText: 'اكتب رسالتك...',
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  onSubmitted: (v) { if (v.isNotEmpty) _sendMessage(v); },
                )),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    if (_msgCtrl.text.isNotEmpty) _sendMessage(_msgCtrl.text);
                  },
                  child: Container(
                    width: 46, height: 46,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2E7D32), Color(0xFF43A047)]),
                      shape: BoxShape.circle),
                    child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _messageBubble(String text, bool isBot) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isBot) ...[
            Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF43A047)]),
                borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.eco, color: Colors.white, size: 18)),
            const SizedBox(width: 8),
          ],
          Flexible(child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isBot ? Colors.white : AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft: isBot ? Radius.zero : const Radius.circular(18),
                bottomRight: isBot ? const Radius.circular(18) : Radius.zero,
              ),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8, offset: const Offset(0, 2))],
            ),
            child: Text(text, style: GoogleFonts.cairo(
              color: isBot ? AppColors.textDark : Colors.white,
              fontSize: 13, height: 1.6)),
          )),
          if (!isBot) const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _typingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(children: [
        Container(
          width: 34, height: 34,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1B5E20), Color(0xFF43A047)]),
            borderRadius: BorderRadius.circular(10)),
          child: const Icon(Icons.eco, color: Colors.white, size: 18)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18), topRight: Radius.circular(18),
              bottomRight: Radius.circular(18)),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8, offset: const Offset(0, 2))]),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            _dot(0), const SizedBox(width: 4),
            _dot(1), const SizedBox(width: 4),
            _dot(2),
          ]),
        ),
      ]),
    );
  }

  Widget _dot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 600 + index * 200),
      builder: (_, v, __) => Container(
        width: 8, height: 8,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.3 + v * 0.7),
          shape: BoxShape.circle)),
    );
  }

  void _sendMessage(String text) {
    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _msgCtrl.clear();
      _typing = true;
    });
    _scroll.animateTo(_scroll.position.maxScrollExtent + 100,
      duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() {
        _typing = false;
        _messages.add({'role': 'bot',
          'text': 'شكراً على سؤالك! أنا دائماً هنا لمساعدتك في العناية بنباتاتك 🌱 يمكنني مساعدتك في تشخيص أمراض النباتات، ونصائح الري والتسميد.'});
      });
    });
  }
}
