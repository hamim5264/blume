import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseDailyFocusService {
  final _client = Supabase.instance.client;

  Future<void> saveFocus(String text) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }

    final today = DateTime.now().toIso8601String().substring(0, 10);

    final existing = await _client
        .from('daily_focus')
        .select('id')
        .eq('user_id', user.id)
        .eq('date', today)
        .maybeSingle();

    if (existing == null) {
      await _client.from('daily_focus').insert({
        'user_id': user.id,
        'date': today,
        'focus_text': text,
        'completed': false,
      });
    } else {
      await _client.from('daily_focus').update({
        'focus_text': text,
      }).eq('id', existing['id']);
    }
  }
}
