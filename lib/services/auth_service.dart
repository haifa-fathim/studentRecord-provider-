import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';
import '../models/student_model.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  static const String _usersBoxName = 'usersBox';
  static const String _sessionBoxName = 'sessionBox';

  Box<UserModel>? _usersBox;
  Box? _sessionBox;
  
  String? currentUser;

  Future<void> init() async {
    Hive.registerAdapter(UserModelAdapter());
    _usersBox = await Hive.openBox<UserModel>(_usersBoxName);
    _sessionBox = await Hive.openBox(_sessionBoxName);
    currentUser = _sessionBox?.get('currentUser');
  }

  bool get isLoggedIn => currentUser != null;

  String get currentUserBox => 'studentsBox_$currentUser';

  bool _isUsersEmpty() {
    return _usersBox?.isEmpty ?? true;
  }

  bool get needsAdminRegistration => _isUsersEmpty();
  
  Map<String, dynamic> getUsersDebug() {
    if (_usersBox == null) return {};
    return {
      for (var k in _usersBox!.keys)
        k.toString(): _usersBox!.get(k)?.password,
    };
  }

  Future<String?> login(String username, String password) async {
    final user = _usersBox?.get(username);
    if (user == null) {
      return 'User not found';
    }
    if (user.password != password) {
      return 'Invalid password';
    }
    
    await _sessionBox?.put('currentUser', username);
    currentUser = username;
    await Hive.openBox<StudentModel>(currentUserBox);
    return null; // Success
  }

  Future<String?> register(String username, String password) async {
    if (_usersBox?.containsKey(username) ?? false) {
      return 'Username already exists';
    }
    
    final newUser = UserModel(username: username, password: password);
    await _usersBox?.put(username, newUser);
    
    await _sessionBox?.put('currentUser', username);
    currentUser = username;
    await Hive.openBox<StudentModel>(currentUserBox);
    return null; // Success
  }

  Future<void> logout() async {
    await _sessionBox?.delete('currentUser');
    currentUser = null;
  }
}
