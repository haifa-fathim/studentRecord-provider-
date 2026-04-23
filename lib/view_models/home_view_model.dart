import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/student_service.dart';
import '../services/auth_service.dart';

class HomeViewModel extends ChangeNotifier {
  final StudentService _studentService = StudentService();
  final AuthService _authService = AuthService();

  List<MapEntry<dynamic, StudentModel>> _allStudents = [];
  List<MapEntry<dynamic, StudentModel>> _filteredStudents = [];
  String _searchQuery = '';

  List<MapEntry<dynamic, StudentModel>> get filteredStudents => _filteredStudents;
  int get totalStudents => _allStudents.length;
  String get searchQuery => _searchQuery;

  HomeViewModel() {
    _loadStudents();
    _studentService.listenable().addListener(_loadStudents);
  }

  void _loadStudents() {
    _allStudents = _studentService.getAllStudents();
    _applyFilter();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    _applyFilter();
  }
  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      _filteredStudents = List.from(_allStudents);
    } else {
      _filteredStudents = _allStudents.where((entry) {
        final student = entry.value;
        return student.name.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.logout();
  }

  void deleteStudent(dynamic key) {
    _studentService.deleteStudent(key);
    // StudentService's listenable will trigger _loadStudents
  }

  StudentModel? getStudentByKey(dynamic key) {
    try {
      return _allStudents.firstWhere((entry) => entry.key == key).value;
    } catch (e) {
      return null;
    }
  }

  @override
  void dispose() {
    _studentService.listenable().removeListener(_loadStudents);
    super.dispose();
  }
}
