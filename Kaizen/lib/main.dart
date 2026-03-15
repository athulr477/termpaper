import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'core/services/notification_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialise push notifications (FCM + local) asynchronously to prevent UI blocking
  NotificationService.initialise().catchError((e) {
    debugPrint('Failed to initialise notifications: $e');
  });

  // Enable Firestore offline persistence with a 50 MB cache cap
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: 52428800, // 50 MB cap
  );

  // Pre-cache Google Fonts asynchronously to prevent first-frame hanging on slow networks
  GoogleFonts.pendingFonts([
    GoogleFonts.quicksand(),
  ]).catchError((e) {
    debugPrint('Failed to load Google Fonts: $e');
  });

  runApp(
    const ProviderScope(
      child: KaizenApp(),
    ),
  );
}

/// Root widget for the Kaizen application
class KaizenApp extends ConsumerWidget {
  const KaizenApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'Kaizen',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
