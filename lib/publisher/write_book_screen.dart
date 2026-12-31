import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  late final TextEditingController _chapterTitleController;
  late final TextEditingController _bodyController;

  static const String _initialChapterTitle = 'Yıldızların Ötesinde';
  static const String _initialBodyText =
      'Mira, mor kapının önünde bir an durdu. Ardında bıraktığı şehir, sabahın ilk ışıklarıyla yavaşça uyanıyordu. Önündeyse henüz adı konmamış bir yol uzanıyordu.\n\n'
      'Avucundaki pusula artık kuzeyi göstermiyordu. İnce ibre, dağların ötesindeki o bilinmeyen noktaya dönmüştü.\n\n'
      '“Demek buraya kadar gelmem gerekiyormuş,” diye fısıldadı.\n\n'
      'İlk adımını attığında gökyüzündeki son yıldız da kayboldu. Ama bu kez karanlık onu korkutmuyordu.';

  String _statusLabel = 'Taslak';
  String _lastSavedChip = 'Son kayıt: 14.32';
  bool _isBold = false;
  bool _isItalic = false;
  double _fontSize = 15.0;
  bool _isPreviewMode = false;
  int _selectedNavIndex = 1; // 1: Kitaplarım

  @override
  void initState() {
    super.initState();
    _chapterTitleController = TextEditingController(
      text: _initialChapterTitle,
    );
    _bodyController = TextEditingController(text: _initialBodyText);
  }

  @override
  void dispose() {
    _chapterTitleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  int get _wordCount {
    final trimmed = _bodyController.text.trim();
    if (trimmed.isEmpty) return 0;
    return trimmed.split(RegExp(r'\s+')).length;
  }

  int get _readingMinutes {
    if (_wordCount == 0) return 1;
    final calculated = (_wordCount / 180).ceil();
    return calculated < 7 ? 7 : calculated;
  }

  String _formatWords(int count) {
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

  void _saveDraft() {
    final now = TimeOfDay.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    setState(() {
      _statusLabel = 'Taslak';
      _lastSavedChip = 'Son kayıt: $hh.$mm';
    });
  }

  void _completeChapter() {
    final now = TimeOfDay.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    setState(() {
      _statusLabel = 'Tamamlandı';
      _lastSavedChip = 'Son kayıt: $hh.$mm';
    });
  }

  @override
  Widget build(BuildContext context) {
    final headingText = _chapterTitleController.text.trim().isEmpty
        ? _initialChapterTitle
        : _chapterTitleController.text.trim();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: bgLight,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Üst bar: sol logo + sağ bildirim ve profil (YAZAR PANELİ kaldırıldı)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        size: 21,
                        color: primaryPurple,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            // TODO: Bildirim Geçmişi ekranına git
                          },
                          icon: const Icon(
                            Icons.notifications_none_rounded,
                            size: 24,
                            color: textDark,
                          ),
                        ),
                        const SizedBox(width: 4),
                        GestureDetector(
                          onTap: () {
                            // TODO: Profil / Ayarlar ekranına git
                          },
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

                // Ekran başlığı ve bölüm bilgisi
                const Text(
                  'Kitap Yazma',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Mor Krallık • Bölüm 25',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 16),

                // Durum ve son kayıt chipleri
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        _statusLabel,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: primaryPurple,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: softPurpleBg.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        _lastSavedChip,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: primaryPurple,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Bölüm başlığı alanı
                const Text(
                  'Bölüm başlığı',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _chapterTitleController,
                  onChanged: (_) => setState(() {}),
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Yıldızların Ötesinde',
                    hintStyle: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      color: textMuted,
                    ),
                    filled: true,
                    fillColor: surfaceWhite,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(
                        color: borderLight,
                        width: 1.2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(
                        color: primaryPurple,
                        width: 1.5,
                      ),
                    ),
                  ),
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
                        onTap: () => setState(() => _isBold = !_isBold),
                        child: const Text(
                          'B',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: primaryPurple,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () => setState(() => _isItalic = !_isItalic),
                        child: const Text(
                          'I',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 15,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _fontSize = _fontSize >= 17.5 ? 15.0 : 17.0;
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
                            _fontSize = _fontSize == 18.0 ? 15.0 : 18.0;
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
                          final current = _bodyController.text;
                          _bodyController.text = '$current\n\n“...”';
                          setState(() {});
                        },
                        child: const Text(
                          '“ ”',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          _bodyController.text = _initialBodyText;
                          _chapterTitleController.text = _initialChapterTitle;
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
                        onTap: _saveDraft,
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

                // Yazma alanı kartı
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
                        headingText,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_isPreviewMode)
                        Text(
                          _bodyController.text,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: _fontSize,
                            fontWeight:
                                _isBold ? FontWeight.w700 : FontWeight.w400,
                            fontStyle:
                                _isItalic ? FontStyle.italic : FontStyle.normal,
                            color: textDark,
                            height: 1.55,
                          ),
                        )
                      else
                        TextField(
                          controller: _bodyController,
                          maxLines: null,
                          onChanged: (_) => setState(() {}),
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: _fontSize,
                            fontWeight:
                                _isBold ? FontWeight.w700 : FontWeight.w400,
                            fontStyle:
                                _isItalic ? FontStyle.italic : FontStyle.normal,
                            color: textDark,
                            height: 1.55,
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
                          Text(
                            _formatWords(_wordCount),
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12.5,
                              color: textMuted,
                            ),
                          ),
                          Text(
                            '$_readingMinutes dk okuma',
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12.5,
                              color: textMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Önizle ve Taslağı Kaydet butonları
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() => _isPreviewMode = !_isPreviewMode);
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
                          onPressed: _saveDraft,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryPurple,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Taslağı Kaydet',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Bölümü Tamamla butonu
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _completeChapter,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: softPurpleBg,
                      foregroundColor: primaryPurple,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Bölümü Tamamla',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildAuthorBottomNavBar(),
      ),
    );
  }

  Widget _buildAuthorBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Kitaplarım', 'icon': Icons.menu_book_outlined},
      {'label': 'İstatistik', 'icon': Icons.bar_chart_rounded},
      {'label': 'Ödemelerim', 'icon': Icons.account_balance_wallet_outlined},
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
                onTap: () {
                  setState(() => _selectedNavIndex = index);
                },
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
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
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