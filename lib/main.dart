import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:ypgurukul/firebase_options.dart' as fb;
import 'package:ypgurukul/services/auth_service.dart';
import 'package:ypgurukul/services/firestore_service.dart';
import 'package:ypgurukul/utils/app_state.dart';
import 'package:ypgurukul/pages/auth/login_page.dart';
import 'package:ypgurukul/pages/home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    //options: fb.DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        Provider<AuthService>(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => FirestoreService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'YPGurukul',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,

        ),

        home: AuthGate(),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);

    return StreamBuilder(
      stream: auth.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          debugPrint(' Auth Error: ${snapshot.error}');
          return const Scaffold(
            body: Center(child: Text('Something went wrong in Auth')),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          debugPrint(' User Logged In');
          return HomePage();
        }
        debugPrint(' No User Logged In');
        return LoginPage();
      },
    );
  }
}

