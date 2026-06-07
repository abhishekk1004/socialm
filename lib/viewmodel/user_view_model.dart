import "package:flutter/material.dart";
import '../model/user_model.dart';
import '../repo/user_repo.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({
    required UserRepo userRepo,
  }) : _userRepo = userRepo;

  String? _error = "";
  String? get error => _error;

  bool _loading = false;
  bool get loading => _loading;

  UserModel? _user;
  UserModel? get user => _user;

  List<UserModel>? _allUsers;
  List<UserModel>? get allUsers => _allUsers;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<String> login(String email, String password) async {
    setLoading(true);
    try {
      final result = await _userRepo.login(email, password);
      _error = "";
      return result;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<String> register(String email, String password) async {
    setLoading(true);
    try {
      final result = await _userRepo.register(email, password);
      _error = "";
      return result;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> logout() async {
    setLoading(true);
    try {
      await _userRepo.logout();
      _user = null;
      _error = "";
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> forgetPassword(String email) async {
    setLoading(true);
    try {
      await _userRepo.forgetPassword(email);
      _error = "";
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> addUser(UserModel userModel) async {
    setLoading(true);
    try {
      await _userRepo.addUser(userModel);
      _error = "";
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> deleteUser(String id) async {
    setLoading(true);
    try {
      await _userRepo.deleteUser(id);
      _error = "";
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<List<UserModel>> getAllUser() async {
    setLoading(true);
    try {
      _allUsers = await _userRepo.getAllUser();
      _error = "";
      return _allUsers!;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<UserModel> getUserByID(String id) async {
    setLoading(true);
    try {
      _user = await _userRepo.getUserByID(id);
      _error = "";
      return _user!;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> editProfile(UserModel userModel) async {
    setLoading(true);
    try {
      await _userRepo.editProfile(userModel);
      _user = userModel;
      _error = "";
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      setLoading(false);
    }
  }
}
