import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../domain/models/plan_models.dart';

Future<void> exportProgramPdf(Program program) async {
  final doc = pw.Document();
  doc.addPage(
    pw.MultiPage(
      build: (_) => [
        pw.Header(level: 0, text: program.name),
        pw.Text(program.description),
        pw.SizedBox(height: 12),
        pw.Table.fromTextArray(
          headers: const ['Saat', 'Etkinlik', 'Konum'],
          data: [
            for (final e in program.entries)
              [
                '${e.start.hour.toString().padLeft(2, '0')}:${e.start.minute.toString().padLeft(2, '0')}',
                e.title,
                e.location ?? '—',
              ],
          ],
        ),
      ],
    ),
  );
  await Printing.layoutPdf(onLayout: (_) async => doc.save());
}
