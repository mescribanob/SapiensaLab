import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection_container.dart';
import '../../core/network/api_client.dart';

class StudyTechnique {
  final String id;
  final String title;
  final String shortSummary;
  final String description;
  final List<String> steps;
  final String? reference;
  StudyTechnique({
    required this.id,
    required this.title,
    required this.shortSummary,
    required this.description,
    required this.steps,
    this.reference,
  });
  factory StudyTechnique.fromJson(Map<String, dynamic> j) => StudyTechnique(
        id: j['id'] as String,
        title: j['title'] as String,
        shortSummary: j['shortSummary'] as String,
        description: j['description'] as String,
        steps: (j['steps'] as List<dynamic>).map((e) => e as String).toList(),
        reference: j['reference'] as String?,
      );
}

final techniquesProvider = FutureProvider<List<StudyTechnique>>((ref) async {
  final api = sl<ApiClient>();
  final res = await api.dio.get('/innovation/techniques');
  final list = res.data['data'] as List<dynamic>;
  return list.map((j) => StudyTechnique.fromJson(j as Map<String, dynamic>)).toList();
});
