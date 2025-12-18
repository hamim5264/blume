import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseSessionService {
  Future<bool> hasActiveSession() async {
    final session = Supabase.instance.client.auth.currentSession;
    return session != null;
  }
}
