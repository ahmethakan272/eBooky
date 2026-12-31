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
  int _selectedRoleFilterIndex = 0; // 0: Tüm roller, 1: Yazar, 2: Editör, 3: Okur
  bool _onlyActive = true;
  int _selectedNavIndex = 1; // 1: Kullanıcılar
  String? _statusBanner;

  final List<String> _roleFilters = const [
  'Tüm roller',
  'Yazar',
  'Editör',
  'Okur',
];

final List<Map<String, dynamic>> _users = [
  {
    'id': 'USR-1041',
    'name': 'Zeynep Demir',
    'email': 'zeynep.demir@ornek.com',
    'role': 'Okur',
    'joined': '24 Kasım 2026',
    'status': 'Aktif',
    'isReader': true,
  },
  {
    'id': 'USR-0892',
    'name': 'Elif Yılmaz',
    'email': 'elif.yilmaz@ornek.com',
    'role': 'Yazar',
    'joined': '12 Mart 2026',
    'status': 'Aktif',
    'isReader': false,
  },
  {
    'id': 'USR-0614',
    'name': 'Deniz Arslan',
    'email': 'deniz.arslan@ornek.com',
    'role': 'Editör',
    'joined': '08 Şubat 2026',
    'status': 'Aktif',
    'isReader': false,
  },
];

@override
void dispose() {
  _searchController.dispose();
  super.dispose();
}

List<Map<String, dynamic>> get _filteredUsers {
  final query = _searchController.text.trim().toLowerCase();
  final selectedRole = _roleFilters[_selectedRoleFilterIndex];

  return _users.where((user) {
    final role = user['role'] as String;
    final status = user['status'] as String;

    if (_selectedRoleFilterIndex != 0 && role != selectedRole) {
      return false;
    }

    if (_onlyActive && status != 'Aktif') {
      return false;
    }

    if (query.isEmpty) return true;

    final name = (user['name'] as String).toLowerCase();
    final email = (user['email'] as String).toLowerCase();
    final id = (user['id'] as String).toLowerCase();

    return name.contains(query) ||
        email.contains(query) ||
        id.contains(query);
  }).toList();
}

  void _toggleSuspend(Map<String, dynamic> user) {
    setState(() {
      final current = user['status'] as String;
      final name = user['name'] as String;
      if (current == 'Aktif') {
        user['status'] = 'Askıda';
        _statusBanner = '$name hesabı askıya alındı.';
      } else {
        user['status'] = 'Aktif';
        _statusBanner = '$name hesabı yeniden aktif edildi.';
      }
    });
  }

  void _cycleRole(Map<String, dynamic> user) {
    final roles = ['Okur', 'Yazar', 'Editör'];
    setState(() {
      final current = user['role'] as String;
      final nextIndex = (roles.indexOf(current) + 1) % roles.length;
      user['role'] = roles[nextIndex];
      _statusBanner =
          '${user['name']} rolü ${user['role']} olarak güncellendi.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final users = _filteredUsers;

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
                  'Kullanıcı Yönetimi',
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
                  '12.840 hesabı ve erişim durumunu yönet.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 18),

                // Kullanıcı ara alanı
                const Text(
                  'Kullanıcı ara',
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
                    hintText: 'Ad, e-posta veya kullanıcı ID...',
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

                // Filtre chipleri: Tüm roller / Aktif / Filtrele
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRoleFilterIndex =
                              (_selectedRoleFilterIndex + 1) %
                                  _roleFilters.length;
                        });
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
                              _roleFilters[_selectedRoleFilterIndex],
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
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
                    GestureDetector(
                      onTap: () => setState(() => _onlyActive = !_onlyActive),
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
                              _onlyActive ? 'Aktif' : 'Tümü',
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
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
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRoleFilterIndex = 0;
                          _onlyActive = false;
                          _searchController.clear();
                          _statusBanner = 'Tüm filtreler sıfırlandı.';
                        });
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
                        child: const Text(
                          'Filtrele',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Kullanıcı kartları
                if (users.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: surfaceWhite,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: borderLight, width: 1),
                    ),
                    child: const Text(
                      'Arama ve filtre kriterlerine uygun kullanıcı bulunamadı.',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5,
                        color: textMuted,
                      ),
                    ),
                  )
                else
                  ...users.map((user) => _buildUserCard(user)),

                const SizedBox(height: 4),

                // Alt sayfalama bilgisi
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      users.isEmpty
                          ? '0 / 12.840 kullanıcı'
                          : '1–${users.length} / 12.840 kullanıcı',
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: textMuted,
                      ),
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _statusBanner = 'Önceki kullanıcı sayfası açıldı.';
                            });
                          },
                          child: const Text(
                            'Önceki',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: textDark,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            '•',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13.5,
                              color: textMuted,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _statusBanner = 'Sonraki kullanıcı sayfası açıldı.';
                            });
                          },
                          child: const Text(
                            'Sonraki',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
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

  Widget _buildUserCard(Map<String, dynamic> user) {
    final String name = user['name'] as String;
    final String status = user['status'] as String;
    final bool isReader = user['isReader'] as bool;
    final String secondaryActionText = isReader
        ? (status == 'Aktif' ? 'Askıya Al' : 'Aktifleştir')
        : 'Rolü Düzenle';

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
                    user['role'] as String,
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
              user['email'] as String,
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
                  'Katılım: ${user['joined']}',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12.5,
                    color: textMuted,
                  ),
                ),
                Text(
                  status,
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
                          _statusBanner = '$name kullanıcı detayı açıldı.';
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
                        if (isReader) {
                          _toggleSuspend(user);
                        } else {
                          _cycleRole(user);
                        }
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
                        secondaryActionText,
                        style: const TextStyle(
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