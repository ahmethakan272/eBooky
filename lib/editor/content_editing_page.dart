import 'package:flutter/material.dart';
import 'package:ebooky/common/notifications.dart';
import 'editor_home_page.dart';
import 'editor_profile_page.dart';
import 'pending_books_page.dart';
import 'approved_books_page.dart';
import 'rejected_books_page.dart';

class ContentEditingPage extends StatefulWidget {
  const ContentEditingPage({super.key});

  @override
  State<ContentEditingPage> createState() => _ContentEditingPageState();
}

class _ContentEditingPageState extends State<ContentEditingPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _selectedNavIndex = 1;
  int _selectedChapterIndex = 0;

  bool _isBold = false;
  bool _isItalic = false;
  double _editorFontSize = 15.0;
  bool _isPreviewMode = false;

  String _lastSavedText = 'Son kayıt: bugün 14.32';

  final List<Map<String, String>> _chapters = const [
    {
      'chipLabel': '01 Sessiz Sokaklar',
      'chapterBadge': 'Ay Işığı • Bölüm 1 / 12',
      'status': 'Taslak',
      'heading': 'Sessiz Sokaklar',
      'editorNote': 'İkinci paragraftaki zaman geçişini netleştirin.',
      'content':
          'Kasabanın sokakları o gece her zamankinden daha sessizdi. Pencerelerden sızan solgun ışık, taş kaldırımların üzerine ince çizgiler düşürüyordu.\n\n'
          'Lina, elindeki eski mektubu bir kez daha açtı. Kâğıdın kenarları yıpranmıştı ama son cümle hâlâ bütün açıklığıyla okunuyordu:\n\n'
          '“Ay kaybolduğunda, yolunu yıldızlar gösterecek.”\n\n'
          'Derin bir nefes aldı ve meydandaki saat kulesine doğru yürümeye başladı.',
    },
    {
      'chipLabel': '02 Saat Kulesi',
      'chapterBadge': 'Ay Işığı • Bölüm 2 / 12',
      'status': 'Taslak',
      'heading': 'Saat Kulesi',
      'editorNote': 'Kuledeki atmosfer betimlemesini biraz daha sadeleştirin.',
      'content':
          'Saat kulesinin ağır meşe kapısı rüzgârla birlikte gıcırdadı. Basamaklar yukarı çıktıkça kasabanın ışıkları geride kalıyordu.\n\n'
          'Lina, üst katta duran pirinç pusulanın ibresinin kuzeye değil, doğrudan kuzeydoğudaki ormana döndüğünü fark etti.',
    },
  ];

  late final TextEditingController _contentController;

  @override
  void initState() {
    super.initState();

    _contentController = TextEditingController(
      text: _chapters[_selectedChapterIndex]['content']!,
    );
  }

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationsPage()),
    );
  }

  // Profil ekranı
  void _openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditorProfilePage()),
    );
  }

  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PendingBooksPage()),
      );
    }
  }

  // Alt menü navigasyonu
  void _onNavTap(int index) {
    Widget page;

    switch (index) {
      case 0:
        page = const EditorHomePage();
        break;
      case 1:
        page = const PendingBooksPage();
        break;
      case 2:
        page = const ApprovedBooksPage();
        break;
      case 3:
        page = const RejectedBooksPage();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  int get _wordCount {
    final trimmed = _contentController.text.trim();

    if (trimmed.isEmpty) return 0;

    return trimmed.split(RegExp(r'\s+')).length;
  }

  String _formatWordCount(int count) {
    final s = count.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) {
        buffer.write('.');
      }

      buffer.write(s[i]);
    }

    return '$buffer kelime';
  }

  void _selectChapter(int index) {
    setState(() {
      _selectedChapterIndex = index;
      _contentController.text = _chapters[index]['content']!;
      _isPreviewMode = false;
      _isBold = false;
      _isItalic = false;
      _editorFontSize = 15.0;
    });
  }

  void _saveChanges() {
    final now = TimeOfDay.now();

    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');

    setState(() {
      _lastSavedText = 'Son kayıt: bugün $hh.$mm';
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Değişiklikler kaydedildi.')));
  }

  @override
  Widget build(BuildContext context) {
    final chapter = _chapters[_selectedChapterIndex];

    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Üst bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: _goBack,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        size: 21,
                        color: primaryPurple,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: _openNotifications,
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 24,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: _openProfile,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: chipBg,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.person_outline_rounded,
                            size: 21,
                            color: textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 18),

              const Text(
                'İçerik Düzenleme',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: textDark,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                chapter['chapterBadge']!,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  color: textMuted,
                ),
              ),

              const SizedBox(height: 16),

              // Bölüm seçici ve durum
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GestureDetector(
                    onTap: () {
                      final next =
                          (_selectedChapterIndex + 1) % _chapters.length;

                      _selectChapter(next);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            chapter['chipLabel']!,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_drop_down_rounded,
                            size: 16,
                            color: primaryPurple,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: softPurpleBg.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      chapter['status']!,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: primaryPurple,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Biçimlendirme araç çubuğu
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: borderLight, width: 1),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() => _isBold = !_isBold);
                      },
                      child: Text(
                        'B',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: _isBold ? textDark : primaryPurple,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    GestureDetector(
                      onTap: () {
                        setState(() => _isItalic = !_isItalic);
                      },
                      child: Text(
                        'I',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 15,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w700,
                          color: _isItalic ? textDark : primaryPurple,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _editorFontSize = _editorFontSize >= 18.0
                              ? 15.0
                              : 17.0;
                        });
                      },
                      child: const Text(
                        'Aa',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: primaryPurple,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _editorFontSize = _editorFontSize == 18.0
                              ? 15.0
                              : 18.0;
                        });
                      },
                      child: const Text(
                        'H1',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: primaryPurple,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    GestureDetector(
                      onTap: () {
                        _contentController.text = chapter['content']!;

                        setState(() {});
                      },
                      child: const Icon(
                        Icons.undo_rounded,
                        size: 19,
                        color: primaryPurple,
                      ),
                    ),

                    const SizedBox(width: 18),

                    GestureDetector(
                      onTap: _saveChanges,
                      child: const Icon(
                        Icons.redo_rounded,
                        size: 19,
                        color: primaryPurple,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Bölüm içeriği
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: borderLight, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chapter['heading']!,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                      ),
                    ),

                    const SizedBox(height: 14),

                    if (_isPreviewMode)
                      Text(
                        _contentController.text,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: _editorFontSize,
                          fontWeight: _isBold
                              ? FontWeight.w700
                              : FontWeight.w400,
                          fontStyle: _isItalic
                              ? FontStyle.italic
                              : FontStyle.normal,
                          color: textDark,
                          height: 1.58,
                        ),
                      )
                    else
                      TextField(
                        controller: _contentController,
                        maxLines: null,
                        onChanged: (_) => setState(() {}),
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: _editorFontSize,
                          fontWeight: _isBold
                              ? FontWeight.w700
                              : FontWeight.w400,
                          fontStyle: _isItalic
                              ? FontStyle.italic
                              : FontStyle.normal,
                          color: textDark,
                          height: 1.58,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),

                    const SizedBox(height: 22),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Bölüm uzunluğu',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12.5,
                            color: textMuted,
                          ),
                        ),
                        Text(
                          _formatWordCount(_wordCount),
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Editör notu
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: softPurpleBg.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Editör notu',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: primaryPurple,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      chapter['editorNote']!,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: textMuted,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Önizle ve kaydet
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _isPreviewMode = !_isPreviewMode;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: softPurpleBg,
                          foregroundColor: primaryPurple,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          _isPreviewMode ? 'Düzenle' : 'Önizle',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _saveChanges,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPurple,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Değişiklikleri Kaydet',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                _lastSavedText,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12.5,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildEditorBottomNavBar(),
    );
  }

  Widget _buildEditorBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Bekleyen', 'icon': Icons.schedule_outlined},
      {'label': 'Onaylanan', 'icon': Icons.check_circle_outline_rounded},
      {'label': 'Reddedilen', 'icon': Icons.cancel_outlined},
    ];

    return Container(
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: borderLight, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = _selectedNavIndex == index;
              final item = items[index];

              return GestureDetector(
                onTap: () => _onNavTap(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? chipBg : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        size: 22,
                        color: isSelected ? primaryPurple : textMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected ? primaryPurple : textMuted,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
