import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/plan_repository.dart';

class CalendarPage extends ConsumerStatefulWidget {
  const CalendarPage({super.key});
  @override
  ConsumerState<CalendarPage> createState() => _CalendarState();
}

class _CalendarState extends ConsumerState<CalendarPage> {
  int mode = 1;
  @override
  Widget build(BuildContext context) {
    final plans = ref.watch(plansProvider);
    final entries = plans.expand((plan) => plan.entries).toList();
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Takvim', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
              onPressed: () => setState(() => mode = (mode + 1) % 3),
              icon: const Icon(Icons.view_agenda_outlined))
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Gün')),
                ButtonSegment(value: 1, label: Text('Hafta')),
                ButtonSegment(value: 2, label: Text('Ay')),
              ],
              selected: {mode},
              onSelectionChanged: (selection) =>
                  setState(() => mode = selection.first),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                Text('5 Aralık 2026',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 18),
                for (final entry in entries)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: Text(
                          '${entry.start.hour.toString().padLeft(2, '0')}:${entry.start.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      title: Text(entry.title,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(entry.location ?? 'Konum eklenmedi'),
                      trailing: const Icon(Icons.more_horiz),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
