import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
part 'app_database.g.dart';

class Programs extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
}

class PlanEntries extends Table {
  TextColumn get id => text()();
  TextColumn get programId => text()();
  TextColumn get title => text()();
  DateTimeColumn get startsAt => dateTime()();
  DateTimeColumn get endsAt => dateTime()();
  TextColumn get location => text().nullable()();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Programs, PlanEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);
  @override
  int get schemaVersion => 1;
  Future<List<Program>> watchPrograms() => select(programs).get();
  Future<int> saveProgram(ProgramsCompanion row) =>
      into(programs).insertOnConflictUpdate(row);
}

Future<AppDatabase> openDatabase() async {
  final dir = await getApplicationDocumentsDirectory();
  return AppDatabase(NativeDatabase(File(p.join(dir.path, 'planora.sqlite'))));
}
