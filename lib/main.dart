import 'package:doctorhub_app/core/config/supabase_config.dart';
import 'package:doctorhub_app/core/di/injection_container.dart';
import 'package:doctorhub_app/core/routes/app_routers.dart';
import 'package:doctorhub_app/doc_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase only once, before runApp()
  await SupabaseConfig.initialize();

  // Initialize Dependency Injection
  await setupDependencyInjection();

  // Lock orientation to portrait for a consistent auth/onboarding experience.
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(DocApp(appRouters: AppRouters()));
}
