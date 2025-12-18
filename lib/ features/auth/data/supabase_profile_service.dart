import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseProfileService {
  final _client = Supabase.instance.client;

  Future<void> ensureProfile() async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    final res = await _client
        .from('profiles')
        .select('id')
        .eq('id', user.id)
        .maybeSingle();

    if (res == null) {
      await _client.from('profiles').insert({
        'id': user.id,
        'email': user.email,
        'name': user.userMetadata?['name'],
        'avatar_url': user.userMetadata?['avatar_url'],
        'onboarded': false,
      });
    }
  }

  Future<bool> isOnboarded() async {
    final user = _client.auth.currentUser;
    if (user == null) return false;

    final res = await _client
        .from('profiles')
        .select('onboarded')
        .eq('id', user.id)
        .maybeSingle();

    return res?['onboarded'] == true;
  }

  Future<void> markOnboarded() async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client
        .from('profiles')
        .update({'onboarded': true}).eq('id', user.id);
  }
}
