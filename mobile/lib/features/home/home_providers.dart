import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection_container.dart';
import '../../core/network/api_client.dart';
import '../auth/presentation/auth_controller.dart';

class HomeStats {
  final int currentStreak;
  final int bestStreak;
  final int totalPoints;
  HomeStats({required this.currentStreak, required this.bestStreak, required this.totalPoints});
}

final homeStatsProvider = FutureProvider<HomeStats>((ref) async {
  final auth = ref.watch(authControllerProvider);
  final user = auth.user;
  if (user == null) {
    return HomeStats(currentStreak: 0, bestStreak: 0, totalPoints: 0);
  }
  return HomeStats(
    currentStreak: user.currentStreak,
    bestStreak: user.bestStreak,
    totalPoints: user.totalPoints,
  );
});

final dailyMotivationProvider = FutureProvider<String>((ref) async {
  final api = sl<ApiClient>();
  try {
    final res = await api.dio.get('/wellness/daily-message');
    final data = res.data['data'] as Map<String, dynamic>;
    return data['message'] as String;
  } catch (e) {
    return 'Hoy es un gran día para aprender algo nuevo. Empieza pequeño, pero empieza. 🌱';
  }
});
