import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/student_model.dart';
import 'auth_service.dart';

class StudentService {
  static final StudentService _instance = StudentService._internal();
  factory StudentService() => _instance;
  StudentService._internal();

  Box<StudentModel> get _box => Hive.box<StudentModel>(AuthService().currentUserBox);

  ValueListenable<Box<StudentModel>> listenable() {
    return _box.listenable();
  }

  void addStudent(StudentModel student) {
    _box.add(student);
  }

  void updateStudent(dynamic key, StudentModel student) {
    _box.put(key, student);
  }

  void deleteStudent(dynamic key) {
    _box.delete(key);
  }

  StudentModel? getStudent(dynamic key) {
    return _box.get(key);
  }

  List<MapEntry<dynamic, StudentModel>> getAllStudents() {
    return _box.toMap().entries.toList();
  }
}
