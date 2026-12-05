import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/repositories/plan_repository.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plans = ref.watch(plansProvider);
    final entries = plans.expand((plan) => plan.entries).toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: Colors.transparent,
          floating: true,
          title: const Text('Planora',
              style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -1)),
          actions: [
            IconButton(
                onPressed: () {}, icon: const Icon(Icons.notifications_none))
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Text('Günaydın, Hayrullah',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text('Bugün neyi ilerletmek istersin?',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 20),
              _NextCard(entry: entries.isEmpty ? null : entries.first),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Bugünün akışı',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800)),
                TextButton(
                    onPressed: () => context.go('/calendar'),
                    child: const Text('Tümünü gör')),
              ]),
              if (entries.isEmpty)
                const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('Henüz program eklenmedi.'))),
              for (final entry in entries)
                _EntryTile(
                    entry: entry,
                    onTap: () => ref
                        .read(plansProvider.notifier)
                        .toggleEntry(plans.first.id, entry.id)),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                  onPressed: () => context.go('/create'),
                  icon: const Icon(Icons.add),
                  label: const Text('Yeni program oluştur'),
                  style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.all(16))),
            ]),
          ),
        ),
      ],
    );
  }
}

class _NextCard extends StatelessWidget {
  const _NextCard({this.entry});
  final dynamic entry;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: const Color(0xFF182230),
            borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.12),
                  borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.bolt, color: Colors.white)),
          const SizedBox(width: 14),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                const Text('SIRADAKİ PROGRAM',
                    style: TextStyle(
                        color: Color(0xFF9EABC1),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1)),
                const SizedBox(height: 5),
                Text(entry == null ? 'Serbest zaman' : entry.title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 5),
                Text(
                    entry == null
                        ? 'Yeni program ekleyin'
                        : '${entry.start.hour.toString().padLeft(2, '0')}:${entry.start.minute.toString().padLeft(2, '0')} · ${entry.location ?? 'Konum yok'}',
                    style: const TextStyle(color: Color(0xFFB7C3D8))),
              ])),
          const Icon(Icons.chevron_right, color: Colors.white54),
        ]),
      );
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry, required this.onTap});
  final dynamic entry;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 3),
        leading: Container(
            width: 4,
            height: 44,
            decoration: BoxDecoration(
                color: entry.color, borderRadius: BorderRadius.circular(4))),
        title: Text(entry.title,
            style: TextStyle(
                fontWeight: FontWeight.w700,
                decoration:
                    entry.completed ? TextDecoration.lineThrough : null)),
        subtitle: Text(
            '${entry.start.hour.toString().padLeft(2, '0')}:${entry.start.minute.toString().padLeft(2, '0')} — ${entry.end.hour.toString().padLeft(2, '0')}:${entry.end.minute.toString().padLeft(2, '0')}'),
        trailing: IconButton(
            onPressed: onTap,
            icon: Icon(
                entry.completed
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: entry.completed ? Colors.green : Colors.black26)),
      );
}
