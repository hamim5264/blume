import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DioClient {
  static Dio create() {
    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      throw Exception('No active session found');
    }

    return Dio(
      BaseOptions(
        baseUrl: '${dotenv.env['SUPABASE_URL']}/rest/v1',
        headers: {
          'apikey': dotenv.env['SUPABASE_ANON_KEY']!,
          'Authorization': 'Bearer ${session.accessToken}',
          'Content-Type': 'application/json',
        },
      ),
    );
  }
}
