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

  final TextEditingController _reasonController = TextEditingController();

  final List<String> _roles = const [
    'Editör',
    'Yazar',
    'Okur',
    'Yönetici',
  ];

  String _selectedRole = 'Editör';
  int _selectedNavIndex = 1; // 1: Kullanıcılar
  String? _statusBanner;

  late Map<String, bool> _permissions;

  @override
  void initState() {
    super.initState();
    _permissions = _defaultsForRole(_selectedRole);
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Map<String, bool> _defaultsForRole(String role) {
    switch (role) {
      case 'Yönetici':
        return {
          'Kitap inceleme': true,
          'İçerik düzenleme': true,
          'Kitap onaylama / reddetme': true,
          'Kullanıcı yönetimi': true,
          'Sistem ayarları': true,
        };
      case 'Yazar':
        return {
          'Kitap inceleme': false,
          'İçerik düzenleme': true,
          'Kitap onaylama / reddetme': false,
          'Kullanıcı yönetimi': false,
          'Sistem ayarları': false,
        };
      case 'Okur':
        return {
          'Kitap inceleme': false,
          'İçerik düzenleme': false,
          'Kitap onaylama / reddetme': false,
          'Kullanıcı yönetimi': false,
          'Sistem ayarları': false,
        };
      case 'Editör':
      default:
        return {
          'Kitap inceleme': true,
          'İçerik düzenleme': true,
          'Kitap onaylama / reddetme': true,
          'Kullanıcı yönetimi': false,
          'Sistem ayarları': false,
        };
    }
  }

  void _applyRoleDefaults() {
    setState(() {
      _permissions = _defaultsForRole(_selectedRole);
      _statusBanner = '$_selectedRole rolünün varsayılan izinleri uygulandı.';
    });
  }

  void _cancelChanges() {
    setState(() {
      _selectedRole = 'Editör';
      _permissions = _defaultsForRole('Editör');
      _reasonController.clear();
      _statusBanner = 'Yetki değişiklikleri iptal edildi.';
    });
  }

  void _savePermissions() {
    setState(() {
      _statusBanner =
          'Deniz Arslan için $_selectedRole yetkileri güncellendi.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final permissionKeys = _permissions.keys.toList();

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

                // Ekran başlığı ve breadcrumb
                const Text(
                  'Yetki Düzenle',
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
                  'Kullanıcı Yönetimi / Deniz Arslan',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 18),

                // Kullanıcı kimlik kartı
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deniz Arslan',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: textDark,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'deniz.arslan@ornek.com',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13.5,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Rol seçici
                const Text(
                  'Rol',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  icon: const Icon(
                    Icons.arrow_drop_down_rounded,
                    size: 20,
                    color: textMuted,
                  ),
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textDark,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: surfaceWhite,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 15,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(
                        color: borderLight,
                        width: 1.2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(
                        color: primaryPurple,
                        width: 1.5,
                      ),
                    ),
                  ),
                  items: _roles.map((role) {
                    return DropdownMenuItem<String>(
                      value: role,
                      child: Text(role),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedRole = value;
                        _permissions = _defaultsForRole(value);
                      });
                    }
                  },
                ),
                const SizedBox(height: 16),

                // Erişim izinleri kartı
                Container(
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
                      const Text(
                        'Erişim izinleri',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...List.generate(permissionKeys.length, (index) {
                        final key = permissionKeys[index];
                        final isOpen = _permissions[key] ?? false;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  key,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    color: textDark,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _permissions[key] = !isOpen;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isOpen
                                        ? chipBg
                                        : softPurpleBg.withValues(alpha: 0.65),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Text(
                                    isOpen ? 'Açık' : 'Kapalı',
                                    style: const TextStyle(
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
                        );
                      }),
                      const SizedBox(height: 2),
                      GestureDetector(
                        onTap: _applyRoleDefaults,
                        child: const Text(
                          'Rol varsayılanlarını kullan',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: primaryPurple,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Değişiklik gerekçesi
                const Text(
                  'Değişiklik gerekçesi',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _reasonController,
                  maxLines: 4,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Yetki değişikliği nedenini yaz...',
                    hintStyle: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      color: textMuted,
                    ),
                    filled: true,
                    fillColor: surfaceWhite,
                    contentPadding: const EdgeInsets.all(16),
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

                // Erişim kapsamını gözden geçir bilgi kartı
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
                        'Erişim kapsamını gözden geçir',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: primaryPurple,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Kaydedilen değişiklik yönetici işlem geçmişine eklenir.',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Vazgeç ve Yetkileri Kaydet butonları
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _cancelChanges,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: softPurpleBg,
                            foregroundColor: primaryPurple,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Vazgeç',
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
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _savePermissions,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryPurple,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Yetkileri Kaydet',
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