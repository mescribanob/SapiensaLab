import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection_container.dart';
import '../../core/network/api_client.dart';

class InsightItem {
  final String category;
  final int averageScore;
  final int attempts;
  InsightItem({required this.category, required this.averageScore, required this.attempts});
  factory InsightItem.fromJson(Map<String, dynamic> j) => InsightItem(
        category: j['category'] as String,
        averageScore: (j['averageScore'] as num).toInt(),
        attempts: (j['attempts'] as num).toInt(),
      );
}

class Insights {
  final List<InsightItem> strengths;
  final List<InsightItem> weaknesses;
  Insights({required this.strengths, required this.weaknesses});
}

final insightsProvider = FutureProvider<Insights>((ref) async {
  final api = sl<ApiClient>();
  final res = await api.dio.get('/users/me/insights');
  final data = res.data['data'] as Map<String, dynamic>;
  return Insights(
    strengths: (data['strengths'] as List<dynamic>)
        .map((j) => InsightItem.fromJson(j as Map<String, dynamic>))
        .toList(),
    weaknesses: (data['weaknesses'] as List<dynamic>)
        .map((j) => InsightItem.fromJson(j as Map<String, dynamic>))
        .toList(),
  );
});
