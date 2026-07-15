import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/ludo_state.dart';
import 'screens/splash_page.dart';
import 'screens/home_page.dart';
import 'screens/player_setup_page.dart';
import 'screens/game_board_page.dart';
import 'screens/how_to_play_page.dart';
import 'screens/settings_page.dart';
import 'screens/winner_announcement_page.dart';
import 'theme/design_system.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => LudoGameState(),
      child: const KawaiiClashLudoApp(),
    ),
  );
}

class KawaiiClashLudoApp extends StatelessWidget {
  const KawaiiClashLudoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kawaii Clash Ludo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: ShonenColors.background,
        primaryColor: ShonenColors.primary,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/home': (context) => const HomePage(),
        '/setup': (context) => const PlayerSetupPage(),
        '/game': (context) => const GameBoardPage(),
        '/how-to-play': (context) => const HowToPlayPage(),
        '/settings': (context) => const SettingsPage(),
        '/winner': (context) => const WinnerAnnouncementPage(),
      },
    );
  }
}
