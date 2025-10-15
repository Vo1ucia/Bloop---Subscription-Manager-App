import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static Future<void> init() async {
    await Supabase.initialize(
      url: 'https://wklmdluhinbjwebmahdz.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndrbG1kbHVoaW5iandlYm1haGR6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA0MzYyMDMsImV4cCI6MjA3NjAxMjIwM30.6y1AfJn3AwlBkr7YG79PvVa_rlp0y6P-zTu2G-CRNlU',
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
