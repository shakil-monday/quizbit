import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // Get a reference your Supabase client
  final SupabaseClient _client = Supabase.instance.client;

  SupabaseClient get client => _client;
}
