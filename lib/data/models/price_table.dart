import 'package:drift/drift.dart';

class Prices extends Table {
  TextColumn get id => text()();
  TextColumn get productId => text()();
  TextColumn get storeName => text()();
  IntColumn get price => integer()();
  TextColumn get url => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
