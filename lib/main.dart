// =======================================================
// main.dart
// FULL FIXED VERSION
// =======================================================

import 'package:flutter/material.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';

import 'core/configs/supabase_config.dart';

Future<void> main() async {

  WidgetsFlutterBinding
      .ensureInitialized();

  // =====================================================
  // SUPABASE INIT
  // =====================================================

  await Supabase.initialize(

    url:
    SupabaseConfig.supabaseUrl,

    anonKey:
    SupabaseConfig.supabaseAnonKey,
  );

  runApp(

    const EventraAdminApp(),
  );
}