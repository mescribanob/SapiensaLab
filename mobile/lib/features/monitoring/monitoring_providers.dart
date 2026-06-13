import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection_container.dart';
import '../../core/network/api_client.dart';

class HeatmapDay {
  final DateTime date;
  final int count;
  final int intensity;
  HeatmapDay({required this.date, required this.count, required this.intensity});
  factory HeatmapDay.fromJson(Map<String, dynamic> j) => HeatmapDay(
        date: DateTime.parse(j['date'] as String),
        count: (j['count'] as num).toInt(),
        intensity: (j['intensity'] as num).toInt(),
      );
}

final heatmapProvider = FutureProvider<List<HeatmapDay>>((ref) async {
  final api = sl<ApiClient>();
  final res = await api.dio.get('/monitoring/heatmap?days=90');
  final list = res.data['data'] as List<dynamic>;
  return list.map((j) => HeatmapDay.fromJson(j as Map<String, dynamic>)).toList();
});

class MonitoringStats {
  final int totalSecondsToday;
  final int totalSecondsWeek;
  final int totalSecondsMonth;
  final int totalExercisesCompleted;
  MonitoringStats({
    required this.totalSecondsToday,
    required this.totalSecondsWeek,
    required this.totalSecondsMonth,
    required this.totalExercisesCompleted,
  });
  factory MonitoringStats.fromJson(Map<String, dynamic> j) => MonitoringStats(
        totalSecondsToday: (j['totalSecondsToday'] as num).toInt(),
        totalSecondsWeek: (j['totalSecondsWeek'] as num).toInt(),
        totalSecondsMonth: (j['totalSecondsMonth'] as num).toInt(),
        totalExercisesCompleted: (j['totalExercisesCompleted'] as num).toInt(),
      );
}

final statsProvider = FutureProvider<MonitoringStats>((ref) async {
  final api = sl<ApiClient>();
  final res = await api.dio.get('/monitoring/stats');
  return MonitoringStats.fromJson(res.data['data'] as Map<String, dynamic>);
});
