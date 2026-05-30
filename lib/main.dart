import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

part 'screen/auth_widgets.dart';
part 'screen/cart_page.dart';
part 'screen/checkout_page.dart';
part 'screen/firestore_service.dart';
part 'screen/home_page.dart';
part 'screen/login_screen.dart';
part 'screen/main_app.dart';
part 'screen/order_page.dart';
part 'screen/product_details_page.dart';
part 'screen/profile_page.dart';
part 'screen/register_screen.dart';
part 'screen/shared_widgets.dart';
part 'screen/shop_data.dart';
part 'screen/shop_page.dart';
part 'screen/splash_screen.dart';
part 'screen/wishlist_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  unawaited(FirestoreService.seedProducts().catchError((_) {}));
  runApp(const AuraFashionApp());
}

const _ink = Color(0xFF171313);
const _cream = Color(0xFFFFF8F1);
const _linen = Color(0xFFF4E9DD);
const _sage = Color(0xFF77836F);
const _rose = Color(0xFFC96F67);
const _gold = Color(0xFFD8A84D);

Widget fashionImageFallback(
  BuildContext context,
  Object error,
  StackTrace? stackTrace,
) {
  return Container(
    color: _linen,
    alignment: Alignment.center,
    child: const Icon(Icons.image_outlined, color: _rose, size: 34),
  );
}

class AuraFashionApp extends StatelessWidget {
  const AuraFashionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aura Fashion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _rose,
          brightness: Brightness.light,
          primary: _ink,
          secondary: _sage,
          surface: Colors.white,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: _cream,
          foregroundColor: _ink,
          centerTitle: false,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: _rose, width: 1.4),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
