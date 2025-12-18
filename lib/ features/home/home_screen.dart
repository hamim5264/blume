import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../shared/widgets/animation_helper.dart';
import '../auth/logout/logout_confirm_sheet.dart';
import '../reflection/daily_reflection_screen.dart';
import '../mood/setup/mood_setup_screen.dart';
import 'data/home_repository.dart';
import 'widgets/empty_state.dart';
import 'widgets/today_card.dart';
import 'widgets/quick_actions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _repo = HomeRepository();
  Map<String, dynamic>? _today;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _repo.fetchTodayData();
    if (!mounted) return;
    setState(() {
      _today = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final name = user?.userMetadata?['full_name'] ?? 'Friend';
    final avatar = user?.userMetadata?['avatar_url'];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),
                    FadeSlide(
                      delay: 0,
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundImage:
                                avatar != null ? NetworkImage(avatar) : null,
                            backgroundColor: AppColors.card,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _greeting(),
                                  style: AppTextStyles.subtitle
                                      .copyWith(fontSize: 13),
                                ),
                                Text(
                                  name,
                                  style: AppTextStyles.title
                                      .copyWith(fontSize: 20),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.logout_rounded),
                            color: AppColors.textSecondary,
                            onPressed: () => showLogoutConfirm(context),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),
                    FadeSlide(
                      delay: 120,
                      child: _today == null
                          ? EmptyTodayCard(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const DailyReflectionScreen(),
                                  ),
                                );
                              },
                            )
                          : TodaySummaryCard(data: _today!),
                    ),
                    const SizedBox(height: 28),
                    FadeSlide(
                      delay: 240,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Gentle actions',
                            style:
                                AppTextStyles.subtitle.copyWith(fontSize: 14),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              HomeActionChip(
                                label: 'Update mood',
                                icon: Icons.self_improvement_rounded,
                                glowColor: Colors.greenAccent,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const MoodSetupScreen(),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 12),
                              HomeActionChip(
                                label: 'Reflect again',
                                icon: Icons.edit_note_rounded,
                                glowColor: Colors.purpleAccent,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          const DailyReflectionScreen(),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    FadeSlide(
                      delay: 360,
                      child: Center(
                        child: Text(
                          'You showed up today 🌿',
                          style: AppTextStyles.subtitle.copyWith(fontSize: 13),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
        ),
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}
