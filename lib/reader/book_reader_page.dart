
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class ReaderPage extends StatefulWidget {
  const ReaderPage({super.key});

  @override
  State<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends State<ReaderPage> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFFAF8FC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _currentPage = 42;
  final int _totalPages = 248;

  double _bodyFontSize = 16.5;
  bool _showFontControls = false;

  final List<String> _savedWords = [];
  final List<Map<String, String>> _notes = [];
  final List<LongPressGestureRecognizer> _wordRecognizers = [];

  final List<String> _paragraphs = const [
    'Lara, bahçenin demir kapısını usulca araladı. Gecenin sessizliğinde yalnızca lavantaların arasından geçen rüzgârın sesi duyuluyordu. Gökyüzündeki ay, taş yolun üzerine gümüş bir iz bırakmıştı.',
    'Büyükannesinin anlattığı hikâyelerdeki yer tam da burası olmalıydı. Mor çiçekler, sanki onu bekliyormuş gibi yolun iki yanına eğilmişti. Her adımında havaya tanıdık bir koku yayılıyordu.',
    'Yolun sonunda, dalları yıldızlara uzanan yaşlı bir ağaç vardı. Gövdesindeki küçük oyukta, kapağı ay ışığında parlayan bir kitap duruyordu. Lara elini uzattığında yapraklar hafifçe kıpırdadı.',
    'İlk sayfada tek bir cümle yazıyordu: “Bazı kapılar, yalnızca hikâyelere inananlar için açılır.”',
  ];

  double get _progressRatio =>
      (_currentPage / _totalPages).clamp(0.0, 1.0);

  int get _completionPercent => (_progressRatio * 100).round();

  @override
  void dispose() {
    for (final recognizer in _wordRecognizers) {
      recognizer.dispose();
    }
    super.dispose();
  }

  void _previousPage() {
    if (_currentPage > 1) {
      setState(() => _currentPage--);
    }
  }

  void _nextPage() {
    if (_currentPage < _totalPages) {
      setState(() => _currentPage++);
    }
  }

  // Kelimeye basılı tutulunca açılan menü.
  void _showWordActions(String word) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.all(22),
          decoration: const BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: borderLight,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                word,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: primaryPurple,
                ),
              ),
              const SizedBox(height: 18),
              ListTile(
                leading: const Icon(
                  Icons.edit_note_rounded,
                  color: primaryPurple,
                ),
                title: const Text('Not ekle'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _showAddNoteDialog(word);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmark_add_outlined,
                  color: primaryPurple,
                ),
                title: const Text('Kelimeyi kaydet'),
                onTap: () {
                  Navigator.pop(sheetContext);

                  if (!_savedWords.contains(word)) {
                    setState(() {
                      _savedWords.add(word);
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('"$word" kelimesi kaydedildi.'),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Bu kelime zaten kayıtlı.'),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  // Kelime için not yazma penceresi.
  void _showAddNoteDialog(String word) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: surfaceWhite,
          title: const Text(
            'Not ekle',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: textDark,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Seçilen kelime: $word',
                style: const TextStyle(
                  color: primaryPurple,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: controller,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Notunu buraya yaz...',
                  filled: true,
                  fillColor: bgLight,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: borderLight),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: borderLight),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: primaryPurple),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Vazgeç'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPurple,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (controller.text.trim().isEmpty) return;

                setState(() {
                  _notes.add({
                    'word': word,
                    'note': controller.text.trim(),
                  });
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Notun kaydedildi.'),
                  ),
                );
              },
              child: const Text('Kaydet'),
            ),
          ],
        );
      },
    ).then((_) {
      controller.dispose();
    });
  }

  // Paragraftaki kelimelere basılı tutma özelliği ekler.
  Widget _buildInteractiveParagraph(String paragraph) {
    final parts = RegExp(r'\S+|\s+').allMatches(paragraph);

    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: _bodyFontSize,
          color: textDark,
          height: 1.62,
        ),
        children: parts.map((part) {
          final text = part.group(0)!;

          if (text.trim().isEmpty) {
            return TextSpan(text: text);
          }

          final cleanWord = text.replaceAll(
            RegExp(
              r'^[^\wçğıöşüÇĞİÖŞÜ]+|[^\wçğıöşüÇĞİÖŞÜ]+$',
            ),
            '',
          );

          final recognizer = LongPressGestureRecognizer()
            ..onLongPress = () {
              if (cleanWord.isNotEmpty) {
                _showWordActions(cleanWord);
              }
            };

          _wordRecognizers.add(recognizer);

          return TextSpan(
            text: text,
            recognizer: recognizer,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildChapterItem(
    int number,
    String title,
    bool isSelected,
    BuildContext context,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: isSelected ? primaryPurple : chipBg,
        child: Text(
          '$number',
          style: TextStyle(
            color: isSelected ? Colors.white : primaryPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
          color: isSelected ? primaryPurple : textDark,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.menu_book, color: primaryPurple)
          : null,
      onTap: () {
        Navigator.pop(context);
        // Daha sonra seçilen bölüme geçişi bağlayacağız.
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 28,
            color: textDark,
          ),
        ),
        titleSpacing: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mor Krallık',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                color: textDark,
              ),
            ),
            Text(
              'Elif Yılmaz',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12.5,
                color: textMuted,
              ),
            ),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: () {
              setState(() {
                _showFontControls = !_showFontControls;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: chipBg.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Aa',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: primaryPurple,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              showGeneralDialog(
                context: context,
                barrierDismissible: true,
                barrierLabel: 'Bölüm listesi',
                barrierColor: Colors.black.withValues(alpha: 0.35),
                transitionDuration: const Duration(milliseconds: 280),
                pageBuilder: (context, animation, secondaryAnimation) {
                  return Align(
                    alignment: Alignment.centerRight,
                    child: Material(
                      color: Colors.transparent,
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.82,
                        height: double.infinity,
                        decoration: const BoxDecoration(
                          color: bgLight,
                          borderRadius: BorderRadius.horizontal(
                            left: Radius.circular(24),
                          ),
                        ),
                        child: SafeArea(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Kitabın İçindekiler',
                                      style: TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w800,
                                        color: textDark,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () =>
                                          Navigator.pop(context),
                                      icon: const Icon(Icons.close_rounded),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(),
                              Expanded(
                                child: ListView(
                                  children: [
                                    _buildChapterItem(
                                      1,
                                      'Gizemli Mektup',
                                      false,
                                      context,
                                    ),
                                    _buildChapterItem(
                                      2,
                                      'Eski Kasaba',
                                      false,
                                      context,
                                    ),
                                    _buildChapterItem(
                                      3,
                                      'Ay Işığındaki Bahçe',
                                      true,
                                      context,
                                    ),
                                    _buildChapterItem(
                                      4,
                                      'Gizli Geçit',
                                      false,
                                      context,
                                    ),
                                    _buildChapterItem(
                                      5,
                                      'Kayıp Anahtar',
                                      false,
                                      context,
                                    ),
                                    _buildChapterItem(
                                      6,
                                      'Sonun Başlangıcı',
                                      false,
                                      context,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
                transitionBuilder:
                    (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  );
                },
              );
            },
            icon: const Icon(
              Icons.menu_book_outlined,
              size: 22,
              color: textDark,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            if (_showFontControls)
              Container(
                margin: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: borderLight,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Yazı boyutu',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: textDark,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                          onPressed: () {
                            setState(() {
                              _bodyFontSize =
                                  (_bodyFontSize - 1.5).clamp(13.5, 22.5);
                            });
                          },
                          icon: const Icon(
                            Icons.remove_rounded,
                            size: 18,
                            color: primaryPurple,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            '${_bodyFontSize.toStringAsFixed(0)} pt',
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                          ),
                        ),
                        IconButton(
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                          onPressed: () {
                            setState(() {
                              _bodyFontSize =
                                  (_bodyFontSize + 1.5).clamp(13.5, 22.5);
                            });
                          },
                          icon: const Icon(
                            Icons.add_rounded,
                            size: 18,
                            color: primaryPurple,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'BÖLÜM 03',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: primaryPurple,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Ay Işığındaki Bahçe',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Yeni bir dünyanın eşiğinde',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        color: textMuted,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ...List.generate(_paragraphs.length, (index) {
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom:
                              index < _paragraphs.length - 1 ? 20 : 0,
                        ),
                        child: _buildInteractiveParagraph(
                          _paragraphs[index],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(24),
          ),
          border: Border(
            top: BorderSide(
              color: borderLight,
              width: 1,
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: _progressRatio,
                    minHeight: 5,
                    backgroundColor: softPurpleBg,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      primaryPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: _previousPage,
                      icon: const Icon(
                        Icons.chevron_left_rounded,
                        size: 26,
                        color: primaryPurple,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          '$_currentPage / $_totalPages',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Kitabın %$_completionPercent\'si tamamlandı',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            color: textMuted,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: _nextPage,
                      icon: const Icon(
                        Icons.chevron_right_rounded,
                        size: 26,
                        color: primaryPurple,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
