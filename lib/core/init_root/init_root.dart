import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> setupInit() async {
  // Load .env
  await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: dotenv.env['supabaseURL'].toString(),
    anonKey: dotenv.env['SupabaseKey'].toString(),
  );

  
}
