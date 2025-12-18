import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseReflectionService {
  final _client = Supabase.instance.client;

  Future<void> saveReflection(String text) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }

    final today = DateTime.now().toIso8601String().substring(0, 10);

    final existing = await _client
        .from('reflections')
        .select('id')
        .eq('user_id', user.id)
        .eq('date', today)
        .maybeSingle();

    if (existing == null) {
      await _client.from('reflections').insert({
        'user_id': user.id,
        'date': today,
        'content': text,
      });
    } else {
      await _client.from('reflections').update({
        'content': text,
      }).eq('id', existing['id']);
    }
  }
}
