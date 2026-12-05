import 'package:flutter/material.dart';
import '../../domain/models/plan_models.dart';

class TemplatesPage extends StatelessWidget {
  const TemplatesPage({super.key});
  static const items = [
    TemplateModel(
        id: '1',
        name: 'Haftalık ders programı',
        category: 'Eğitim',
        subtitle: 'Ders, mola ve çalışma blokları',
        color: Color(0xFF3E63DD),
        icon: Icons.school_outlined),
    TemplateModel(
        id: '2',
        name: 'Yönetici ajandası',
        category: 'İş',
        subtitle: 'Toplantı ve karar odaklı akış',
        color: Color(0xFFE06B3C),
        icon: Icons.business_center_outlined),
    TemplateModel(
        id: '3',
        name: 'Vardiya çizelgesi',
        category: 'Operasyon',
        subtitle: 'Ekip ve görev dağılımı',
        color: Color(0xFF00897B),
        icon: Icons.groups_outlined),
    TemplateModel(
        id: '4',
        name: 'Kişisel rutin',
        category: 'Kişisel',
        subtitle: 'Güne iyi başlamak için',
        color: Color(0xFF8E5BD9),
        icon: Icons.self_improvement_outlined),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Şablonlar',
              style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search))
          ]),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: .9),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return InkWell(
            onTap: () => showModalBottomSheet(
              context: context,
              builder: (_) => Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      Text(item.subtitle),
                      const SizedBox(height: 20),
                      FilledButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Bu şablonu kullan')),
                    ]),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: item.color.withOpacity(.1),
                  borderRadius: BorderRadius.circular(18)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(item.icon, color: item.color, size: 32),
                    const Spacer(),
                    Text(item.category.toUpperCase(),
                        style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(item.name,
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 5),
                    Text(item.subtitle, style: const TextStyle(fontSize: 12)),
                  ]),
            ),
          );
        },
      ),
    );
  }
}
