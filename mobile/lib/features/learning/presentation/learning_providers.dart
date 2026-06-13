import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/network/api_client.dart';

class CategorySummary {
  final String category;
  final int totalLessons;
  final int completedLessons;
  final double progressPercentage;
  CategorySummary({
    required this.category,
    required this.totalLessons,
    required this.completedLessons,
    required this.progressPercentage,
  });
  factory CategorySummary.fromJson(Map<String, dynamic> j) => CategorySummary(
        category: j['category'] as String,
        totalLessons: (j['totalLessons'] as num).toInt(),
        completedLessons: (j['completedLessons'] as num).toInt(),
        progressPercentage: (j['progressPercentage'] as num).toDouble(),
      );
}

final categoriesProvider = FutureProvider<List<CategorySummary>>((ref) async {
  final api = sl<ApiClient>();
  final res = await api.dio.get('/learning/categories');
  final list = res.data['data'] as List<dynamic>;
  return list.map((j) => CategorySummary.fromJson(j as Map<String, dynamic>)).toList();
});

class Lesson {
  final String id;
  final String title;
  final String description;
  final int difficulty;
  final int durationMinutes;
  final String status;
  final int score;
  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.durationMinutes,
    required this.status,
    required this.score,
  });
  factory Lesson.fromJson(Map<String, dynamic> j) => Lesson(
        id: j['id'] as String,
        title: j['title'] as String,
        description: j['description'] as String,
        difficulty: (j['difficulty'] as num).toInt(),
        durationMinutes: (j['durationMinutes'] as num).toInt(),
        status: j['status'] as String,
        score: (j['score'] as num?)?.toInt() ?? 0,
      );
}

final lessonsByCategoryProvider =
    FutureProvider.family<List<Lesson>, String>((ref, category) async {
  final api = sl<ApiClient>();
  final res = await api.dio.get('/learning/categories/$category/lessons');
  final list = res.data['data'] as List<dynamic>;
  return list.map((j) => Lesson.fromJson(j as Map<String, dynamic>)).toList();
});
