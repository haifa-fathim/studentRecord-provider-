import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/student_model.dart';
import '../services/student_service.dart';

class AddEditViewModel extends ChangeNotifier {
  final StudentService _studentService = StudentService();
  final ImagePicker _picker = ImagePicker();
  String _imagePath = '';
  String get imagePath => _imagePath;
  void setImagePath(String path) {
    _imagePath = path;
    notifyListeners();
  }
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _imagePath = image.path;
      notifyListeners();
    }
  }

  bool saveStudent({
    required bool isEditing,
    dynamic studentKey,
    StudentModel? existingStudent,
    required String name,
    required String age,
    required String studentClass,
    required String address,
  }) {
    if (name.isEmpty || age.isEmpty || studentClass.isEmpty || address.isEmpty) {
      return false;
    }
    final student = StudentModel(
      id: isEditing ? existingStudent!.id : DateTime.now().millisecondsSinceEpoch,
      imagePath: _imagePath,
      name: name,
      age: age,
      studentClass: studentClass,
      address: address,
    );
    if (isEditing) {
      _studentService.updateStudent(studentKey, student);
    } else {
      _studentService.addStudent(student);
    }
    return true;
  }
}