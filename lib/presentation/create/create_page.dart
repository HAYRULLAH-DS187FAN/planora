import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/plan_repository.dart';
import '../../domain/models/plan_models.dart';

class CreatePage extends ConsumerStatefulWidget {
  const CreatePage({super.key});
  @override
  ConsumerState<CreatePage> createState() => _CreateState();
}

class _CreateState extends ConsumerState<CreatePage> {
  final name = TextEditingController();
  PlanType type = PlanType.recurring;
  DateTime date = DateTime.now();
  @override
  Widget build(BuildContext context) {
    final choices = [
      (
        PlanType.recurring,
        'Tekrarlanan',
        'Günlük, haftalık veya seçili günler'
      ),
      (PlanType.oneTime, 'Tek seferlik', 'Toplantı, ziyaret veya etkinlik'),
      (
        PlanType.freeform,
        'Serbest çizelge',
        'Kendi satır ve sütunlarını tasarla'
      ),
    ];
    return Scaffold(
      appBar: AppBar(
          title: const Text('Yeni program',
              style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Nasıl bir plan?',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          for (final choice in choices)
            RadioListTile<PlanType>(
                value: choice.$1,
                groupValue: type,
                onChanged: (value) => setState(() => type = value!),
                title: Text(choice.$2,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(choice.$3),
                contentPadding: EdgeInsets.zero),
          const SizedBox(height: 20),
          TextField(
              controller: name,
              decoration: const InputDecoration(
                  labelText: 'Program adı',
                  hintText: 'Örn. Haftalık ekip planı',
                  border: OutlineInputBorder())),
          const SizedBox(height: 16),
          ListTile(
              tileColor: Theme.of(context).colorScheme.surface,
              title: const Text('Başlangıç tarihi'),
              subtitle: Text('${date.day}.${date.month}.${date.year}'),
              trailing: const Icon(Icons.calendar_today_outlined),
              onTap: () async {
                final selected = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2024),
                    lastDate: DateTime(2035),
                    initialDate: date);
                if (selected != null) setState(() => date = selected);
              }),
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: () {
              if (name.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Program adı girin.')));
                return;
              }
              ref.read(plansProvider.notifier).add(
                  name.text.trim(),
                  type,
                  DateTime(date.year, date.month, date.day, 9),
                  DateTime(date.year, date.month, date.day, 10));
              name.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Program kaydedildi.')));
            },
            icon: const Icon(Icons.check),
            label: const Text('Programı kaydet'),
            style: FilledButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        ],
      ),
    );
  }
}
