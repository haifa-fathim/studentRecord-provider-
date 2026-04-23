import 'package:hive/hive.dart';

part 'student_model.g.dart';

@HiveType(typeId: 0)
class StudentModel extends HiveObject {
  @HiveField(0)
  int? id;

  @HiveField(1)
  String imagePath;

  @HiveField(2)
  String name;

  @HiveField(3)
  String age;

  @HiveField(4)
  String studentClass;

  @HiveField(5)
  String address;

  StudentModel({
    this.id,
    required this.imagePath,
    required this.name,
    required this.age,
    required this.studentClass,
    required this.address,
  });
}
