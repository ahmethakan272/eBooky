import 'package:ebook_app/loginstandard.dart';
import 'package:ebook_app/register.dart';
import 'package:flutter/gestures.dart'; // Tab Gesture Recognizer İçin
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// double.infinity yatayda mümkün olan tüm alan
//

void main() {
  runApp(const LoginChoice());
}

class LoginChoice extends StatefulWidget {
  const LoginChoice({super.key});

  @override
  State<LoginChoice> createState() => _LoginChoiceState();
}

class _LoginChoiceState extends State<LoginChoice> {
  static const Color primaryPurple = Color(0xFF6332C8);
  static const Color textDark = Color(0xFF29243A);
  static const Color textMuted = Color(0xFF6F687C);
  static const Color googleBtnBg = Color(0xFFECEBEF);

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: const Color(0xFFFAF5FD),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/Purple Open Book Discovery Icon.png',
                  width: 196,
                  height: 196,
                ),

                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'e',
                        style: TextStyle(
                          color: Color(0xFF6847B8),
                          fontFamily: 'Inter',
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      TextSpan(
                        text: 'Booky',
                        style: TextStyle(
                          color: Color(0xFF29243A),
                          fontFamily: 'Inter',
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Daha fazla oku, daha fazlasını keşfet.',
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6F687C),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                Image.asset('assets/images/books.png', width: 402, height: 210),

                const SizedBox(height: 24),

                // Giriş Yap Butonu
                SizedBox(
                  // Buton en ve boyu
                  width: double.infinity, // üstte tanımlanan paddingden kalan alanı kullanır
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context)=>const LoginStandard(),
                          )
                        );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryPurple,
                      foregroundColor: Colors.white, // yazı,ikon rengi
                      elevation: 0, // gölge yok
                      shape: const StadiumBorder(), // 2 ucu yuvarlak olmasını saglar butonun
                    ),
                    child: const Row(
                      children: [
                        SizedBox(width: 24), // sol boşluk
                        Expanded(
                          // ikon harici alanı text alır
                          child: Text(
                            'Giriş Yap',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Icon(Icons.arrow_forward_rounded, size: 22),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Kayıt Ol Butonu
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder: (context)=>const Register(),
                          ),
                          );
                      // TODO: Kayıt ekranına yönlendir
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryPurple,
                      side: const BorderSide(color: primaryPurple, width: 1.6),
                      shape: const StadiumBorder(),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Kayıt Ol',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.person_add_alt_1_rounded, size: 20),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // "veya" Ayırıcı
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        // Yatay Çizgi
                        color: Colors.grey.shade300,
                        thickness: 1,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        'veya',
                        style: TextStyle(
                          fontSize: 13,
                          fontFamily: 'Inter',
                          color: textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Colors.grey.shade300, thickness: 1),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Google ile Devam Et Butonu
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton(
                    onPressed: () {
                      // TODO: Google ile giriş akışı
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: googleBtnBg,
                      foregroundColor: textDark,
                      side: BorderSide(color: Colors.grey.shade300, width: 1),
                      shape: const StadiumBorder(),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/google-icon.svg',
                          height: 24,
                          width: 24,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Google ile Devam Et',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Hesabın var mı? Giriş Yap
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontFamily: 'Inter',
                      color: textMuted,
                    ),
                    children: [
                      const TextSpan(text: 'Hesabın var mı? '),
                      TextSpan(
                        text: 'Giriş Yap',
                        style: const TextStyle(
                          color: primaryPurple,
                          fontWeight: FontWeight.w700,
                        ),
                        recognizer:
                            TapGestureRecognizer() // Yazıya Tıklanmasını Algılar
                              ..onTap = () {
                                // TODO: Giriş ekranına yönlendir
                              },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      );
  }
}
