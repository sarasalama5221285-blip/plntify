import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});
  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen>
    with TickerProviderStateMixin {
  final _msgCtrl = TextEditingController();
  final _scroll = ScrollController();
  final List<_Message> _messages = [];
  bool _typing = false;
  int _selectedFeature = -1;

  final _features = [
    {'icon': '🔬', 'title': 'تشخيص مرض نباتي', 'color': Color(0xFFE53935),
      'prompt': 'ساعدني في تشخيص مرض نبتتي'},
    {'icon': '💧', 'title': 'جدول الري الذكي', 'color': Color(0xFF1565C0),
      'prompt': 'أنشئ لي جدول ري مناسب'},
    {'icon': '🌱', 'title': 'نصيحة العناية', 'color': Color(0xFF2E7D32),
      'prompt': 'ما هي أفضل نصيحة لعناية النباتات؟'},
    {'icon': '🪴', 'title': 'اختر نبتة مناسبة', 'color': Color(0xFF6A1B9A),
      'prompt': 'ساعدني في اختيار نبتة مناسبة لمنزلي'},
    {'icon': '☀️', 'title': 'تحليل بيئة النبات', 'color': Color(0xFFF57F17),
      'prompt': 'حلل البيئة المناسبة لنباتاتي'},
    {'icon': '🌿', 'title': 'دليل الزراعة', 'color': Color(0xFF00796B),
      'prompt': 'أعطني دليل زراعة شامل'},
  ];

  final _quickReplies = [
    'يتابن ضرم صيخشت',
    'يلزنم دامس لضفأ',
    'كيتابن ةياعر فيك',
    'تابن فرعا',
    'يرلا تارم مك',
  ];

  final _botReplies = [
    'بالطبع! يمكنني مساعدتك في ذلك 🌱 أخبرني أكثر عن نبتتك وسأقدم لك أفضل النصائح.',
    'رائع! بناءً على معطياتك، أنصحك بـ الري مرة كل 3 أيام خلال فصل الصيف 💧',
    'هذا سؤال ممتاز! النباتات تحتاج إلى ضوء غير مباشر لمدة 6-8 ساعات يومياً ☀️',
    'أرى المشكلة! الأوراق الصفراء غالباً تدل على كثرة الري أو نقص المغنيسيوم 🍃',
    'يسعدني مساعدتك! هل يمكنك إرسال صورة للنبات لأقدم تشخيصاً أدق؟ 📸',
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      _addBotMessage('مرحباً! أنا مساعدك النباتي الذكي 🌿\nيمكنني مساعدتك في:\n• تشخيص أمراض النباتات\n• جداول الري والعناية\n• اختيار النباتات المناسبة\nكيف يمكنني مساعدتك اليوم؟');
    });
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _addBotMessage(String text) {
    setState(() => _messages.add(_Message(text: text, isUser: false)));
    _scrollToBottom();
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(_Message(text: text, isUser: true));
      _msgCtrl.clear();
      _typing = true;
    });
    _scrollToBottom();
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() {
          _typing = false;
          final reply = _botReplies[_messages.length % _botReplies.length];
          _messages.add(_Message(text: reply, isUser: false));
        });
        _scrollToBottom();
      }
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(children: [
          _buildHeader(context),
          if (_messages.isEmpty) _buildFeatureGrid(),
          if (_messages.isNotEmpty) Expanded(child: _buildMessages()),
          if (_messages.isEmpty) _buildQuickReplies(),
          _buildInputBar(),
        ]),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
              begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: SafeArea(bottom: false, child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
        child: Row(children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 17)),
          ),
          const SizedBox(width: 12),
          Container(
              width: 42, height: 42,
              decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.3))),
              child: const Icon(Icons.psychology_rounded, color: Colors.white, size: 22)),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('المساعد النباتي الذكي', style: GoogleFonts.cairo(
                color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
            Row(children: [
              Container(
                  width: 7, height: 7,
                  decoration: const BoxDecoration(
                      color: Color(0xFF69F0AE), shape: BoxShape.circle)),
              const SizedBox(width: 5),
              Text('متاح الآن • ذكاء اصطناعي متقدم', style: GoogleFonts.cairo(
                  color: Colors.white70, fontSize: 11)),
            ]),
          ])),
          GestureDetector(
            onTap: () => setState(() => _messages.clear()),
            child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.refresh, color: Colors.white, size: 18)),
          ),
        ]),
      )),
    );
  }

  Widget _buildFeatureGrid() {
    return Expanded(child: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 8),
        Text('ماذا تريد أن تعرف؟', style: GoogleFonts.cairo(
            fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 4),
        Text('اختر أحد الخيارات أو اكتب سؤالك', style: GoogleFonts.cairo(
            fontSize: 13, color: AppColors.textLight)),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, childAspectRatio: 1.5,
              crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemCount: _features.length,
          itemBuilder: (_, i) {
            final f = _features[i];
            final sel = _selectedFeature == i;
            return GestureDetector(
              onTap: () {
                setState(() => _selectedFeature = i);
                _sendMessage(f['prompt'] as String);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: sel
                      ? (f['color'] as Color).withValues(alpha: 0.15)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: sel
                          ? f['color'] as Color
                          : const Color(0xFFEEEEEE),
                      width: sel ? 1.5 : 1),
                  boxShadow: [BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(f['icon'] as String, style: const TextStyle(fontSize: 26)),
                    const SizedBox(height: 6),
                    Text(f['title'] as String,
                        style: GoogleFonts.cairo(
                            fontSize: 12, fontWeight: FontWeight.w700,
                            color: sel ? f['color'] as Color : AppColors.textDark),
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 20),
        // Plant quick-select
        Text('سؤال عن نبتة محددة', style: GoogleFonts.cairo(
            fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 10),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            reverse: true,
            itemCount: DummyData.plants.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final p = DummyData.plants[i];
              return GestureDetector(
                onTap: () => _sendMessage('كيف أعتني بنبات ${p.nameAr}؟'),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(p.imageUrl,
                          width: 52, height: 52, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                              width: 52, height: 52, color: AppColors.accentLight,
                              child: const Icon(Icons.eco, color: AppColors.primary)))),
                  const SizedBox(height: 4),
                  Text(p.nameAr, style: GoogleFonts.cairo(
                      fontSize: 9, color: AppColors.textMedium),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                ]),
              );
            },
          ),
        ),
      ]),
    ));
  }

  Widget _buildMessages() {
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.all(16),
      itemCount: _messages.length + (_typing ? 1 : 0),
      itemBuilder: (_, i) {
        if (i == _messages.length) return _typingBubble();
        return _messageBubble(_messages[i]);
      },
    );
  }

  Widget _messageBubble(_Message msg) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: msg.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!msg.isUser) ...[
            Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [Color(0xFF1B5E20), Color(0xFF43A047)]),
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.eco, color: Colors.white, size: 17)),
            const SizedBox(width: 8),
          ],
          Flexible(child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: msg.isUser ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: msg.isUser ? const Radius.circular(18) : Radius.zero,
                  bottomRight: msg.isUser ? Radius.zero : const Radius.circular(18)),
              boxShadow: [BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 8, offset: const Offset(0, 2))],
            ),
            child: Text(msg.text,
                style: GoogleFonts.cairo(
                    color: msg.isUser ? Colors.white : AppColors.textDark,
                    fontSize: 13, height: 1.6)),
          )),
          if (msg.isUser) const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _typingBubble() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF43A047)]),
                borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.eco, color: Colors.white, size: 17)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                  bottomRight: Radius.circular(18)),
              boxShadow: [BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 8, offset: const Offset(0, 2))]),
          child: _TypingDots(),
        ),
      ]),
    );
  }

  Widget _buildQuickReplies() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: SizedBox(
        height: 38,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          reverse: true,
          itemCount: _quickReplies.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => _sendMessage(_quickReplies[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.3))),
              child: Text(_quickReplies[i], style: GoogleFonts.cairo(
                  color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 10, 16,
          MediaQuery.of(context).padding.bottom + 10),
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12, offset: const Offset(0, -4))]),
      child: Row(children: [
        Expanded(child: TextField(
          controller: _msgCtrl,
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: 'اسألني عن نباتاتك...',
            filled: true,
            fillColor: const Color(0xFFF5F5F5),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            suffixIcon: IconButton(
              icon: const Icon(Icons.mic_outlined, color: AppColors.textLight),
              onPressed: () {},
            ),
          ),
          onSubmitted: _sendMessage,
        )),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => _sendMessage(_msgCtrl.text),
          child: Container(
              width: 46, height: 46,
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFF2E7D32), Color(0xFF43A047)]),
                  shape: BoxShape.circle),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 20)),
        ),
      ]),
    );
  }
}

class _Message {
  final String text;
  final bool isUser;
  _Message({required this.text, required this.isUser});
}

class _TypingDots extends StatefulWidget {
  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Row(mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) {
          final delay = i / 3;
          final val = ((_ctrl.value - delay) % 1.0);
          final y = val < 0.5 ? val * 2 : (1 - val) * 2;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: Transform.translate(
              offset: Offset(0, -6 * y),
              child: Container(
                  width: 8, height: 8,
                  decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.4 + y * 0.6),
                      shape: BoxShape.circle)),
            ),
          );
        }),
      ),
    );
  }
}
