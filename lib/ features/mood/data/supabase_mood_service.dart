import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseMoodService {
  final _client = Supabase.instance.client;

  Future<void> saveMood(String mood) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }

    final today = DateTime.now().toIso8601String().substring(0, 10);

    final existing = await _client
        .from('moods')
        .select('id')
        .eq('user_id', user.id)
        .eq('date', today)
        .maybeSingle();

    if (existing == null) {
      await _client.from('moods').insert({
        'user_id': user.id,
        'date': today,
        'mood': mood,
      });
    } else {
      await _client.from('moods').update({
        'mood': mood,
      }).eq('id', existing['id']);
    }
  }

  Future<bool> hasTodayMood() async {
    final user = _client.auth.currentUser;
    if (user == null) return false;

    final today = DateTime.now().toIso8601String().substring(0, 10);

    final res = await _client
        .from('moods')
        .select('id')
        .eq('user_id', user.id)
        .eq('date', today)
        .limit(1);

    return res.isNotEmpty;
  }
}
