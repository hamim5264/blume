import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRepository {
  final _client = Supabase.instance.client;

  Future<Map<String, dynamic>?> fetchTodayData() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final today = DateTime.now().toIso8601String().substring(0, 10);

    final reflection = await _client
        .from('reflections')
        .select('content, created_at')
        .eq('user_id', user.id)
        .eq('date', today)
        .order('created_at', ascending: false)
        .limit(1);

    final focus = await _client
        .from('daily_focus')
        .select('focus_text, completed, created_at')
        .eq('user_id', user.id)
        .eq('date', today)
        .order('created_at', ascending: false)
        .limit(1);

    final mood = await _client
        .from('moods')
        .select('mood, created_at')
        .eq('user_id', user.id)
        .eq('date', today)
        .order('created_at', ascending: false)
        .limit(1);

    return {
      'reflection': reflection.isNotEmpty ? reflection.first['content'] : null,
      'focus': focus.isNotEmpty ? focus.first['focus_text'] : null,
      'completed': focus.isNotEmpty ? focus.first['completed'] : false,
      'mood': mood.isNotEmpty ? mood.first['mood'] : null,
    };
  }
}
