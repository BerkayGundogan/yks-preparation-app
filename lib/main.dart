import 'package:flutter/material.dart';
import 'package:flutter_application_2/ai.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_page.dart';
import 'settings_page.dart';
import 'empty_page.dart';
import 'theme.dart';
import 'auth/repository/auth_repository.dart';
import 'auth/bloc/auth_bloc.dart';
import 'auth/bloc/auth_event.dart';
import 'auth/bloc/auth_state.dart';
import 'auth/screens/auth_page.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'settings_page.dart' as settings;
import 'home_page.dart' as home;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;
  bool notificationsEnabled = true;
  String languageCode = 'tr';

  final AuthRepository _authRepository = AuthRepository();

  void toggleNotifications(bool value) {
    setState(() {
      notificationsEnabled = value;
    });
  }

  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  void changeLanguage(String? value) {
    if (value != null) {
      setState(() {
        languageCode = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthBloc(authRepository: _authRepository)..add(AuthCheckRequested()),
      child: MaterialApp(
        title: 'YKS Destek Uygulaması',
        darkTheme: darkTheme,
        theme: isDarkMode ? darkTheme : lightTheme,
        home: BlocListener<AuthBloc, AuthenticationState>(
          listener: (context, state) {
            if (state.status == AuthStatus.unauthenticated) {
              // silmeyin!
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/auth', (route) => false);
            }
          },
          child: BlocBuilder<AuthBloc, AuthenticationState>(
            builder: (context, state) {
              if (state.status == AuthStatus.authenticated) {
                return BottomNavScreen(
                  toggleTheme: toggleTheme,
                  isDarkMode: isDarkMode,
                  changeLanguage: changeLanguage,
                  languageCode: languageCode,
                  notificationsEnabled: notificationsEnabled,
                  toggleNotifications: toggleNotifications,
                );
              }
              return AuthPage();
            },
          ),
        ),
        routes: {
          '/home': (context) => BottomNavScreen(
                toggleTheme: toggleTheme,
                isDarkMode: isDarkMode,
                changeLanguage: changeLanguage,
                languageCode: languageCode,
                notificationsEnabled: notificationsEnabled,
                toggleNotifications: toggleNotifications,
              ),
          '/auth': (context) => AuthPage(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class BottomNavScreen extends StatefulWidget {
  final Function(bool) toggleTheme;
  final bool isDarkMode;
  final Function(String?) changeLanguage;
  final String languageCode;
  final bool notificationsEnabled;
  final Function(bool) toggleNotifications;

  BottomNavScreen({
    required this.toggleTheme,
    required this.isDarkMode,
    required this.changeLanguage,
    required this.languageCode,
    required this.notificationsEnabled,
    required this.toggleNotifications,
  });

  @override
  _BottomNavScreenState createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _currentIndex = 1;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  String _getLabel(int index) {
    final labelsTr = ['Ayarlar', 'Anasayfa', 'Yapay Zeka'];
    final labelsEn = ['Settings', 'Home', 'AI'];
    return widget.languageCode == 'tr' ? labelsTr[index] : labelsEn[index];
  }
  @override
  Widget build(BuildContext context) {
    final mainColor = Theme.of(context).colorScheme.primary;
    final unselectedColor = Theme.of(context).iconTheme.color?.withOpacity(0.6);

    final pages = [
      settings.SettingsPage(
        isDarkMode: widget.isDarkMode,
        toggleTheme: widget.toggleTheme,
        changeLanguage: widget.changeLanguage,
        languageCode: widget.languageCode,
        notificationsEnabled: widget.notificationsEnabled,
        toggleNotifications: widget.toggleNotifications,
      ),
      home.HomePage(languageCode: widget.languageCode),
      ChatPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        centerTitle: false,
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage('assets/logo.png'),
              radius: 18,
              backgroundColor: Colors.transparent,
            ),
            SizedBox(width: 12),
            Text(
              widget.languageCode == 'tr' ? 'YKS Destek Uygulaması' : 'YKS Support App',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Theme.of(context).appBarTheme.foregroundColor,
              ),
            ),
          ],
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() => _currentIndex = index),
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: mainColor,
        unselectedItemColor: unselectedColor,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
        onTap: (index) {
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        items: List.generate(3, (index) {
          IconData icon;
          IconData activeIcon;

          switch (index) {
            case 0:
              icon = Icons.settings_outlined;
              activeIcon = Icons.settings;
              break;
            case 1:
              icon = Icons.home_outlined;
              activeIcon = Icons.home;
              break;
            case 2:
            default:
              icon = Icons.memory_outlined;
              activeIcon = Icons.memory;
          }

          return BottomNavigationBarItem(
            icon: Icon(icon),
            activeIcon: Icon(activeIcon),
            label: _getLabel(index),
          );
        }),
      ),
    );
  }
}
