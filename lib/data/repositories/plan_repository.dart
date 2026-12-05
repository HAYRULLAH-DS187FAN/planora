import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/models/plan_models.dart';

final planRepositoryProvider =
    Provider<PlanRepository>((ref) => PlanRepository());
final plansProvider = StateNotifierProvider<PlansController, List<Program>>(
    (ref) => PlansController(ref.read(planRepositoryProvider)));

class PlanRepository {
  final _uuid = const Uuid();
  List<Program> seed() {
    final now = DateTime.now();
    return [
      Program(
          id: _uuid.v4(),
          name: 'Haftalık Operasyon',
          type: PlanType.recurring,
          description: 'Takımın haftalık odakları',
          entries: [
            PlanEntry(
                id: _uuid.v4(),
                title: 'Odak çalışma',
                start: DateTime(now.year, now.month, now.day, 9),
                end: DateTime(now.year, now.month, now.day, 10, 30),
                location: 'B Blok / 204',
                color: const Color(0xFF3E63DD)),
            PlanEntry(
                id: _uuid.v4(),
                title: 'Ekip toplantısı',
                start: DateTime(now.year, now.month, now.day, 14),
                end: DateTime(now.year, now.month, now.day, 15),
                location: 'Toplantı odası',
                color: const Color(0xFFE06B3C))
          ])
    ];
  }
}

class PlansController extends StateNotifier<List<Program>> {
  PlansController(this.repository) : super(repository.seed());
  final PlanRepository repository;
  void add(String name, PlanType type, DateTime start, DateTime end) {
    state = [
      ...state,
      Program(id: const Uuid().v4(), name: name, type: type, entries: [
        PlanEntry(id: const Uuid().v4(), title: name, start: start, end: end)
      ])
    ];
  }

  void remove(String id) => state = state.where((p) => p.id != id).toList();
  void toggleEntry(String programId, String entryId) => state = [
        for (final p in state)
          if (p.id != programId)
            p
          else
            p.copyWith(entries: [
              for (final e in p.entries)
                e.id == entryId ? e.copyWith(completed: !e.completed) : e
            ])
      ];
}
