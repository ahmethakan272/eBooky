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
  static const Color dividerSoft = Color(0xFFF1EDF7);
  static const Color textDark = Color(0xFF231F30);
  static const Color textMuted = Color(0xFF6E677D);

  String _roleLabel = 'Okur';
  String _themeMode = 'Açık';
  String _fontSize = 'Orta';
  String _dailyGoal = '30 dakika';
  bool _readingReminder = true;
  bool _bookRecommendations = false;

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
          title: const Text(
            'Ayarlar',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 22,
              fontWeight: FontWeight.w700,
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
                  'Okuma deneyimini kendine göre düzenle.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.5,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 22),

                // Hesabım
                const Text(
                  'Hesabım',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Column(
                    children: [
                      _buildNavRow(
                        title: 'Profil bilgileri',
                        trailingText: _roleLabel,
                        onTap: () {
                          // TODO: Profil bilgileri ekranına git
                        },
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        indent: 18,
                        endIndent: 18,
                        color: dividerSoft,
                      ),
                      _buildNavRow(
                        title: 'Şifre değiştir',
                        onTap: () {
                          // TODO: Şifre değiştir ekranına git
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Okuma tercihleri
                const Text(
                  'Okuma tercihleri',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Column(
                    children: [
                      _buildNavRow(
                        title: 'Görünüm',
                        trailingText: _themeMode,
                        onTap: () {
                          setState(() {
                            _themeMode = _themeMode == 'Açık' ? 'Koyu' : 'Açık';
                          });
                        },
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        indent: 18,
                        endIndent: 18,
                        color: dividerSoft,
                      ),
                      _buildNavRow(
                        title: 'Yazı boyutu',
                        trailingText: _fontSize,
                        onTap: () {
                          setState(() {
                            if (_fontSize == 'Küçük') {
                              _fontSize = 'Orta';
                            } else if (_fontSize == 'Orta') {
                              _fontSize = 'Büyük';
                            } else {
                              _fontSize = 'Küçük';
                            }
                          });
                        },
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        indent: 18,
                        endIndent: 18,
                        color: dividerSoft,
                      ),
                      _buildNavRow(
                        title: 'Günlük okuma hedefi',
                        trailingText: _dailyGoal,
                        onTap: () {
                          setState(() {
                            if (_dailyGoal == '15 dakika') {
                              _dailyGoal = '30 dakika';
                            } else if (_dailyGoal == '30 dakika') {
                              _dailyGoal = '45 dakika';
                            } else {
                              _dailyGoal = '15 dakika';
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Bildirimler
                const Text(
                  'Bildirimler',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Column(
                    children: [
                      _buildSwitchRow(
                        title: 'Okuma hatırlatıcısı',
                        subtitle: 'Her gün 21.00',
                        value: _readingReminder,
                        onChanged: (val) {
                          setState(() => _readingReminder = val);
                        },
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        indent: 18,
                        endIndent: 18,
                        color: dividerSoft,
                      ),
                      _buildSwitchRow(
                        title: 'Kitap önerileri',
                        subtitle: 'Sana özel yeni keşifler',
                        value: _bookRecommendations,
                        onChanged: (val) {
                          setState(() => _bookRecommendations = val);
                        },
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        indent: 18,
                        endIndent: 18,
                        color: dividerSoft,
                      ),
                      _buildNavRow(
                        title: 'Bildirim Geçmişi',
                        onTap: () {
                          // TODO: Bildirim geçmişi ekranına git
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Destek ve gizlilik
                const Text(
                  'Destek ve gizlilik',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: borderLight, width: 1),
                  ),
                  child: Column(
                    children: [
                      _buildNavRow(
                        title: 'Yardım merkezi',
                        onTap: () {
                          // TODO: Yardım merkezi ekranına git
                        },
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        indent: 18,
                        endIndent: 18,
                        color: dividerSoft,
                      ),
                      _buildNavRow(
                        title: 'Gizlilik politikası',
                        onTap: () {
                          // TODO: Gizlilik politikası ekranına git
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Çıkış yap butonu
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => _roleLabel = 'Okur');
                      // TODO: Çıkış yap ve giriş ekranına dön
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
                      'Çıkış yap',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15,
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

  Widget _buildNavRow({
    required String title,
    String? trailingText,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: textDark,
                ),
              ),
            ),
            if (trailingText != null) ...[
              Text(
                trailingText,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  color: textMuted,
                ),
              ),
              const SizedBox(width: 6),
            ],
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: textMuted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12.5,
                    color: textMuted,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: surfaceWhite,
            activeTrackColor: primaryPurple,
            inactiveThumbColor: surfaceWhite,
            inactiveTrackColor: chipBg,
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
          ),
        ],
      ),
    );
  }
}