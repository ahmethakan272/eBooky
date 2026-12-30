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

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController =
      TextEditingController(text: 'Kayıp Zaman');
  final TextEditingController _authorController =
      TextEditingController(text: 'Deniz Arslan');
  final TextEditingController _pageCountController =
      TextEditingController(text: '320');

  final List<String> _categories = const [
    'Fantastik',
    'Roman',
    'Bilim Kurgu',
    'Romantik',
    'Tarih',
  ];
  String _selectedCategory = 'Fantastik';

  int _readingStatusIndex = 0; // 0: Okuyacağım, 1: Okuyorum, 2: Bitirdim
  String _fileName = 'Kayıp Zaman.epub';
  String _fileMeta = 'EPUB · 2,4 MB';
  String _coverAsset = 'assets/images/kayip_zaman.png';

 final List<Map<String, String>> _readingStatuses = const [
  {
    'label': 'Okuyacağım',
    'hint': 'Kitabını daha sonra okumak üzere kaydet.',
  },
  {
    'label': 'Okuyorum',
    'hint': 'Şu an aktif olarak okuduğun kitaplar arasına ekle.',
  },
  {
    'label': 'Bitirdim',
    'hint': 'Tamamladığın kitaplar listesine kaydet.',
  },
];

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _pageCountController.dispose();
    super.dispose();
  }

  void _changeFile() {
    setState(() {
      if (_fileName == 'Kayıp Zaman.epub') {
        _fileName = 'Mor Krallık.epub';
        _fileMeta = 'EPUB · 1,8 MB';
        _coverAsset = 'assets/images/mor_krallik.png';
        _titleController.text = 'Mor Krallık';
        _authorController.text = 'Elif Yılmaz';
        _pageCountController.text = '276';
        _selectedCategory = 'Roman';
      } else {
        _fileName = 'Kayıp Zaman.epub';
        _fileMeta = 'EPUB · 2,4 MB';
        _coverAsset = 'assets/images/kayip_zaman.png';
        _titleController.text = 'Kayıp Zaman';
        _authorController.text = 'Deniz Arslan';
        _pageCountController.text = '320';
        _selectedCategory = 'Fantastik';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentStatus = _readingStatuses[_readingStatusIndex];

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
            'Kitap Ekle',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: textDark,
            ),
          ),
        ),
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 28),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Yeni bir hikâyeye yer aç.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: textMuted,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Seçilen dosya kartı
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: surfaceWhite,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: borderLight, width: 1),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: SizedBox(
                            width: 78,
                            height: 112,
                            child: Image.asset(
                              _coverAsset,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: softPurpleBg,
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.menu_book_rounded,
                                  size: 32,
                                  color: primaryPurple,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _fileName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w700,
                                  color: textDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _fileMeta,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12.5,
                                  color: textMuted,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: chipBg,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Dosya seçildi',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: primaryPurple,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              GestureDetector(
                                onTap: _changeFile,
                                child: const Text(
                                  'Dosyayı değiştir',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: primaryPurple,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Kitap adı
                  const Text(
                    'Kitap adı',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _titleController,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Lütfen kitap adını gir';
                      }
                      return null;
                    },
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14.5,
                      color: textDark,
                    ),
                    decoration: _inputDecoration(),
                  ),
                  const SizedBox(height: 16),

                  // Yazar
                  const Text(
                    'Yazar',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _authorController,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Lütfen yazar adını gir';
                      }
                      return null;
                    },
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14.5,
                      color: textDark,
                    ),
                    decoration: _inputDecoration(),
                  ),
                  const SizedBox(height: 16),

                  // Kategori & Sayfa sayısı yan yana
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Kategori',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: textDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              value: _selectedCategory,
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: textMuted,
                              ),
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14.5,
                                color: textDark,
                              ),
                              decoration: _inputDecoration(),
                              items: _categories.map((category) {
                                return DropdownMenuItem<String>(
                                  value: category,
                                  child: Text(category),
                                );
                              }).toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _selectedCategory = value);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Sayfa sayısı',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: textDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _pageCountController,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.done,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Sayfa gir';
                                }
                                if (int.tryParse(value.trim()) == null) {
                                  return 'Sayı gir';
                                }
                                return null;
                              },
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14.5,
                                color: textDark,
                              ),
                              decoration: _inputDecoration(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Okuma durumu
                  const Text(
                    'Okuma durumu',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: softPurpleBg.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: List.generate(_readingStatuses.length, (index) {
                        final isSelected = _readingStatusIndex == index;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() => _readingStatusIndex = index);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? surfaceWhite
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                _readingStatuses[index]['label']!,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 13,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected ? primaryPurple : textMuted,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    currentStatus['hint']!,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12.5,
                      color: textMuted,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Yalnızca sana özel bilgi kartı
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: softPurpleBg.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Yalnızca sana özel',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: textDark,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Eklediğin dosya kişisel kitaplığında saklanır. Yalnızca okuma hakkına sahip olduğun kitapları ekle.',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            color: textMuted,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: Container(
          color: surfaceWhite,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: SafeArea(
            top: false,
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: Kitabı kitaplığa ekle ve geri dön
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPurple,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: const Text(
                  'Kitaplığıma ekle',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: surfaceWhite,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: borderLight, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: primaryPurple, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }
}