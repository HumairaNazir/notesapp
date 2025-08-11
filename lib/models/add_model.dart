import 'package:hive/hive.dart';

part 'add_model.g.dart';

@HiveType(typeId: 0)
class AddModel extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String description;

  @HiveField(2)
  final DateTime dateTime;

  @HiveField(3)
  final String category;

  AddModel({
    required this.title,
    required this.description,
    required this.dateTime,
    required this.category,
  });
}
