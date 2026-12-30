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

  final List<Map<String, String>> _sections = const [
  {
    'title': '1. Toplanan bilgiler',
    'description':
        'Hesap, profil, okuma etkinliği ve ödeme işlemlerine ilişkin verilerin kapsamı burada açıklanacak.',
  },
  {
    'title': '2. Kullanım amaçları',
    'description':
        'Veriler; hizmet sunumu, hesap güvenliği ve kişiselleştirme amaçlarıyla kullanılacaktır.',
  },
  {
    'title': '3. Paylaşım ve saklama',
    'description':
        'Verilerin kimlerle paylaşılacağı, ne kadar süre saklanacağı ve hangi güvenlik tedbirlerinin uygulanacağı belirtilecektir.',
  },
  {
    'title': '4. Haklarınız ve iletişim',
    'description':
        'Kişisel verilerinize ilişkin erişim, düzeltme ve silme taleplerinizi iletebileceğiniz yöntemler ve iletişim bilgileri açıklanacaktır.',
  },
];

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
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Gizlilik Politikası',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Politika taslağı',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: primaryPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Bu ekran örnek içerik içerir. Yayın öncesinde hukuki inceleme ve platform bilgileri tamamlanmalıdır.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textMuted,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 20),

                // Veri sorumlusu & yürürlük tarihi kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Veri sorumlusu',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13.5,
                              color: textMuted,
                            ),
                          ),
                          Text(
                            'Bilgi eklenecek',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: textDark,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Yürürlük tarihi',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13.5,
                              color: textMuted,
                            ),
                          ),
                          Text(
                            'Belirlenecek',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: textDark,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Politika maddeleri
                Column(
                  children: List.generate(_sections.length, (index) {
                    final section = _sections[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < _sections.length - 1 ? 14 : 0,
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: borderLight, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              section['title']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: textDark,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              section['description']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                color: textMuted,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 18),

                // Gizlilik Tercihlerim butonu
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Gizlilik tercihleri ekranı veya modal aç
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: softPurpleBg,
                      foregroundColor: primaryPurple,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'Gizlilik Tercihlerim',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}