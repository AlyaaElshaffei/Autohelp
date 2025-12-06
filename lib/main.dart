import 'package:auto_help/cubit/auth_cubit.dart';
import 'package:auto_help/cubit/location/locationcubit.dart';
import 'package:auto_help/cubit/mcubit/mapcubit.dart';
import 'package:auto_help/firebase_options.dart';
import 'package:auto_help/onboarding/onboarding_view.dart';
import 'package:auto_help/providers/chahtprovider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (BuildContext context) => AuthCubit()),
        BlocProvider<MapCubit>(
          create: (BuildContext context) => MapCubit()..getCurrentLocation(),
        ),
        BlocProvider<LocationCubit>(create: (context) => LocationCubit()),
      ],
      child: ChangeNotifierProvider(
        create: (context) => ChatProvider(),
        child: MaterialApp(
          home: OnBoardingScreen(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}

// import 'package:auto_help/test/history_screen.dart';
// import 'package:auto_help/test/home_screen.dart';
// import 'package:auto_help/test/messsage_screen.dart';
// import 'package:auto_help/test/profile_screen.dart';
// import 'package:auto_help/test/rate_screen.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const AutoHelpApp());
// }

// class AutoHelpApp extends StatelessWidget {
//   const AutoHelpApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Auto Help',
//       theme: ThemeData(
//         primarySwatch: Colors.orange,
//         scaffoldBackgroundColor: Colors.white,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           foregroundColor: Colors.black,
//         ),
//       ),
//       initialRoute: '/',
//       routes: {
//         '/': (context) => const MainScreen(),
//         '/rate': (context) => const RateScreen(),
//       },
//     );
//   }
// }

// class MainScreen extends StatefulWidget {
//   const MainScreen({super.key});

//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int _currentIndex = 0;

//   final List<Widget> _screens = [
//     const HomeScreen(),
//     const HistoryScreen(),
//     const MessagesScreen(),
//     const ProfileScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         selectedItemColor: Colors.orange,
//         unselectedItemColor: Colors.grey,
//         showUnselectedLabels: true,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
//           BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Message'),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
// }
