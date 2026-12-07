import 'package:flutter/material.dart';

void main() {
  runApp(const BookRead());
}

class BookRead extends StatefulWidget {
  const BookRead({super.key});

  @override
  State<BookRead> createState() => _BookReadState();
}

class _BookReadState extends State<BookRead> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color softPurpleBg = Color(0xFFEBE0FC);
  static const Color chipBg = Color(0xFFECE2FC);
  static const Color bgLight = Color(0xFFF7F4FB);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE6E1EE);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  int _currentPage = 42;
  final int _totalPages = 248;
  double _fontSize = 17.0;

  final List<String> _paragraphs = const [
    'Lara, bahçenin demir kapısını usulca araladı. Gecenin sessizliğinde yalnızca lavantaların arasından geçen rüzgârın sesi duyuluyordu. Gökyüzündeki ay, taş yolun üzerine gümüş bir iz bırakmıştı.',
    'Büyükannesinin anlattığı hikâyelerdeki yer tam da burası olmalıydı. Mor çiçekler, sanki onu bekliyormuş gibi yolun iki yanına eğilmişti. Her adımında havaya tanıdık bir koku yayılıyordu.',
    'Yolun sonunda, dalları yıldızlara uzanan yaşlı bir ağaç vardı. Gövdesindeki küçük oyukta, kapağı ay ışığında parlayan bir kitap duruyordu. Lara elini uzattığında yapraklar hafifçe kıpırdadı.',
    'İlk sayfada tek bir cümle yazıyordu:\n“Bazı kapılar, yalnızca hikâyelere inananlar için açılır.”',
  ];

  @override
  Widget build(BuildContext context) {
    final double progress = _currentPage / _totalPages;
    final int percent = (progress * 100).round();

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
              // TODO: Kitap detay veya kitaplık ekranına dön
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
                  fontWeight: FontWeight.w700,
                  color: textDark,
                ),
              ),
              SizedBox(height: 1),
              Text(
                'Elif Yılmaz',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  color: textMuted,
                ),
              ),
            ],
          ),
          actions: [
            InkWell(
              onTap: () {
                setState(() {
                  if (_fontSize == 17.0) {
                    _fontSize = 19.0;
                  } else if (_fontSize == 19.0) {
                    _fontSize = 15.0;
                  } else {
                    _fontSize = 17.0;
                  }
                });
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: borderLight, width: 1),
                ),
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
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () {
                // TODO: Bölüm listesi / içindekiler
              },
              icon: const Icon(
                Icons.menu_book_outlined,
                size: 24,
                color: textMuted,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'BÖLÜM 03',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: primaryPurple,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Ay Işığındaki Bahçe',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Yeni bir dünyanın eşiğinde',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 28),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(_paragraphs.length, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < _paragraphs.length - 1 ? 22 : 0,
                      ),
                      child: Text(
                        _paragraphs[index],
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: _fontSize,
                          fontWeight: FontWeight.w400,
                          color: textDark,
                          height: 1.62,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            boxShadow: [
              BoxShadow(
                color: Color(0x10231F30),
                blurRadius: 14,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 16, 22, 14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 5,
                      backgroundColor: chipBg,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        primaryPurple,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: _currentPage > 1
                            ? () => setState(() => _currentPage--)
                            : null,
                        icon: Icon(
                          Icons.chevron_left_rounded,
                          size: 28,
                          color: _currentPage > 1 ? primaryPurple : textMuted,
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '$_currentPage / $_totalPages',
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Kitabın %$percent\'si tamamlandı',
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: textMuted,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: _currentPage < _totalPages
                            ? () => setState(() => _currentPage++)
                            : null,
                        icon: Icon(
                          Icons.chevron_right_rounded,
                          size: 28,
                          color: _currentPage < _totalPages
                              ? primaryPurple
                              : textMuted,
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