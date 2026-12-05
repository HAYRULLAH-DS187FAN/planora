import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsState();
}

class _SettingsState extends State<SettingsPage> {
  bool notifications = true;
  bool dark = false;
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
          title: const Text('Ayarlar',
              style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Görünüm', style: TextStyle(fontWeight: FontWeight.w800)),
        SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Koyu tema'),
            subtitle: const Text('Göz yormayan koyu arayüz'),
            value: dark,
            onChanged: (value) => setState(() => dark = value)),
        const Divider(height: 32),
        const Text('Bildirimler',
            style: TextStyle(fontWeight: FontWeight.w800)),
        SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Sıradaki program bildirimi'),
            subtitle: const Text('Android panelinde canlı geri sayım'),
            value: notifications,
            onChanged: (value) => setState(() => notifications = value)),
        ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.notifications_none),
            title: const Text('Bildirimleri yönet'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showDialog(
                context: context,
                builder: (_) => const AlertDialog(
                    title: Text('Bildirim izinleri'),
                    content: Text(
                        'Android 13 ve üzeri için bildirim iznini sistem ayarlarından etkinleştirebilirsiniz.'),
                    actions: [CloseButton()]))),
        const Divider(height: 32),
        const Text('Veri', style: TextStyle(fontWeight: FontWeight.w800)),
        const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.backup_outlined),
            title: Text('Yedekle ve geri yükle'),
            subtitle: Text('Programlarını yerel dosyaya aktar'),
            trailing: Icon(Icons.chevron_right)),
        const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.lock_outline),
            title: Text('Uygulama kilidi'),
            subtitle: Text('Verilerini korumak için PIN kullan'),
            trailing: Icon(Icons.chevron_right))
      ]));
}
