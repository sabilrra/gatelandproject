// pintu masuk app flutter, buat set tema sm rute pindah halaman
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'features/auth/views/login_screen.dart';
import 'features/auth/views/register_screen.dart';
import 'features/dashboard/views/dashboard_screen.dart';
import 'features/chatbot/views/chatbot_screen.dart';
import 'features/billing/views/tagihan_screen.dart';
import 'features/billing/views/pembayaran_screen.dart';
import 'features/billing/views/konfirmasi_pembayaran_screen.dart';
import 'features/billing/views/kwitansi_screen.dart';
import 'features/billing/views/riwayat_screen.dart';
import 'features/notification/views/notifikasi_screen.dart';
import 'features/profile/views/profile_screen.dart';
import 'features/profile/views/edit_profil_screen.dart';
import 'features/auth/views/ubah_kata_sandi_screen.dart';
import 'features/auth/views/lupa_kata_sandi_screen.dart';
import 'features/auth/views/verifikasi_otp_screen.dart';
import 'services/api_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ApiService().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GateLand App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF09095E)),
        fontFamily: GoogleFonts.inter().fontFamily,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/chatbot': (context) => const ChatbotScreen(),
        '/tagihan': (context) => const TagihanScreen(),
        '/pembayaran': (context) => const PembayaranScreen(),
        '/konfirmasi_pembayaran': (context) => const KonfirmasiPembayaranScreen(),
        '/konfirmasi-pembayaran': (context) => const KonfirmasiPembayaranScreen(),
        '/edit_profil': (context) => const EditProfilScreen(),
        '/ubah_kata_sandi': (context) => const UbahKataSandiScreen(),
        '/lupa_kata_sandi': (context) => const LupaKataSandiScreen(),
        '/kwitansi': (context) => const KwitansiScreen(),
        '/riwayat': (context) => const RiwayatScreen(),
        '/notifikasi': (context) => const NotifikasiScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/edit-profil': (context) => const EditProfilScreen(),
        '/ubah-kata-sandi': (context) => const UbahKataSandiScreen(),
        '/lupa-kata-sandi': (context) => const LupaKataSandiScreen(),
        '/verifikasi-otp': (context) => const VerifikasiOtpScreen(),
      },
    );
  }
}
