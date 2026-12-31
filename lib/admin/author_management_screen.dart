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

  final TextEditingController _searchController = TextEditingController();
  int _selectedFilterIndex = 0; // 0: Tümü, 1: Başvurular (8), 2: Onaylı
  int _selectedNavIndex = 1; // 1: Kullanıcılar
  String? _statusBanner;

 final List<Map<String, dynamic>> _authors = [
  {
    'id': 'YZ-0186',
    'name': 'Elif Yılmaz',
    'email': 'elif.yilmaz@ornek.com',
    'badge': 'Onaylı',
    'meta': '8 kitap • 1.280 takipçi',
    'state': 'Aktif',
    'isApplicant': false,
  },
  {
    'id': 'YZ-0219',
    'name': 'Selin Aydın',
    'email': 'selin.aydin@ornek.com',
    'badge': 'Başvuru',
    'meta': 'Başvuru: 29 Kasım 2026',
    'state': 'Yeni',
    'isApplicant': true,
  },
];

@override
void dispose() {
  _searchController.dispose();
  super.dispose();
}

List<Map<String, dynamic>> get _filteredAuthors {
  final query = _searchController.text.trim().toLowerCase();

  return _authors.where((author) {
    final isApplicant = author['isApplicant'] as bool;

    if (_selectedFilterIndex == 1 && !isApplicant) return false;
    if (_selectedFilterIndex == 2 && isApplicant) return false;

    if (query.isEmpty) return true;

    final name = (author['name'] as String).toLowerCase();
    final email = (author['email'] as String).toLowerCase();
    final id = (author['id'] as String).toLowerCase();

    return name.contains(query) ||
        email.contains(query) ||
        id.contains(query);
  }).toList();
}

  @override
  Widget build(BuildContext context) {
    final authors = _filteredAuthors;
    final filters = [
      'Tümü',
      'Başvurular (8)',
      'Onaylı',
    ];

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
                // Üst bar: sol logo + sağ bildirim ve profil (YÖNETİCİ PANELİ kaldırıldı)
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
                            // TODO: Yönetici Profil / Ayarlar ekranına git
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

                // Ekran başlığı ve alt metin
                const Text(
                  'Yazar Yönetimi',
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
                  'Yazar başvurularını ve yayın yetkilerini yönet.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 18),

                // Kayıtlı yazar ve Yeni başvuru 2'li özet kartı
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: borderLight, width: 1),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Kayıtlı yazar',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12.5,
                                color: textMuted,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '186',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: textDark,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '178 onaylı',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: primaryPurple,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: borderLight, width: 1),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Yeni başvuru',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12.5,
                                color: textMuted,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '8',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: textDark,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'İnceleme bekliyor',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: primaryPurple,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Yazar ara alanı
                const Text(
                  'Yazar ara',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Yazar adı veya e-posta...',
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

                // Filtre chipleri
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(filters.length, (index) {
                    final isSelected = _selectedFilterIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedFilterIndex = index);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? primaryPurple : chipBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          filters[index],
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? Colors.white : primaryPurple,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 18),

                // Yazar / başvuru kartları
                if (authors.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: surfaceWhite,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: borderLight, width: 1),
                    ),
                    child: const Text(
                      'Bu filtreye uygun yazar veya başvuru bulunamadı.',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        color: textMuted,
                      ),
                    ),
                  )
                else
                  ...authors.map((author) => _buildAuthorCard(author)),

                // Yayın erişimini buradan yönet bilgi kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: softPurpleBg.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Yayın erişimini buradan yönet',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: primaryPurple,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Başvuru belgelerini incele ve yazar yetkilerini düzenle.',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                ),

                if (_statusBanner != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: chipBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      _statusBanner!,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: primaryPurple,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildAdminBottomNavBar(),
      ),
    );
  }

  Widget _buildAuthorCard(Map<String, dynamic> author) {
    final String name = author['name'] as String;
    final bool isApplicant = author['isApplicant'] as bool;
    final String secondaryLabel =
        isApplicant ? 'Başvuruyu İncele' : 'Yetkileri Düzenle';

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: borderLight, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: textDark,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: chipBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    author['badge'] as String,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: primaryPurple,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              author['email'] as String,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13.5,
                color: textMuted,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  author['meta'] as String,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12.5,
                    color: textMuted,
                  ),
                ),
                Text(
                  author['state'] as String,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _statusBanner = '$name yazar detayı açıldı.';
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
                      child: const Text(
                        'Detaylar',
                        style: TextStyle(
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
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _statusBanner = isApplicant
                              ? '$name başvurusu incelemeye açıldı.'
                              : '$name yayın yetkileri düzenlemeye açıldı.';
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
                        secondaryLabel,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminBottomNavBar() {
    final items = [
      {'label': 'Ana Sayfa', 'icon': Icons.home_outlined},
      {'label': 'Kullanıcılar', 'icon': Icons.person_outline_rounded},
      {'label': 'Kitaplar', 'icon': Icons.menu_book_outlined},
      {'label': 'Ayarlar', 'icon': Icons.settings_outlined},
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