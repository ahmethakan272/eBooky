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

  int _currentPage = 42;
  final int _totalPages = 248;
  double _bodyFontSize = 16.5;
  bool _showFontControls = false;

  final List<String> _paragraphs = const [
    'Lara, bahçenin demir kapısını usulca araladı. Gecenin sessizliğinde yalnızca lavantaların arasından geçen rüzgârın sesi duyuluyordu. Gökyüzündeki ay, taş yolun üzerine gümüş bir iz bırakmıştı.',
    'Büyükannesinin anlattığı hikâyelerdeki yer tam da burası olmalıydı. Mor çiçekler, sanki onu bekliyormuş gibi yolun iki yanına eğilmişti. Her adımında havaya tanıdık bir koku yayılıyordu.',
    'Yolun sonunda, dalları yıldızlara uzanan yaşlı bir ağaç vardı. Gövdesindeki küçük oyukta, kapağı ay ışığında parlayan bir kitap duruyordu. Lara elini uzattığında yapraklar hafifçe kıpırdadı.',
    'İlk sayfada tek bir cümle yazıyordu: “Bazı kapılar, yalnızca hikâyelere inananlar için açılır.”',
  ];

  double get _progressRatio => (_currentPage / _totalPages).clamp(0.0, 1.0);

  int get _completionPercent => (_progressRatio * 100).round();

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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: bgLight,
        appBar: AppBar(
          backgroundColor: bgLight,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            onPressed: () {
              // TODO: Önceki ekrana geri dön
            },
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
                setState(() => _showFontControls = !_showFontControls);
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
                // TODO: İçindekiler / bölümler panelini aç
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
                    border: Border.all(color: borderLight, width: 1),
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

                      // Okuma metni paragrafları
                      ...List.generate(_paragraphs.length, (index) {
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: index < _paragraphs.length - 1 ? 20 : 0,
                          ),
                          child: Text(
                            _paragraphs[index],
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: _bodyFontSize,
                              color: textDark,
                              height: 1.62,
                            ),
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(top: BorderSide(color: borderLight, width: 1)),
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
      ),
    );
  }
}