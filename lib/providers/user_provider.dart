import 'package:flutter/foundation.dart';
import 'package:flutter_practical_task/models/usermodel.dart';
import 'package:flutter_practical_task/services/api_services.dart';


enum UserListStatus { idle, loading, loaded, error }

class UserProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  UserListStatus _status = UserListStatus.idle;
  List<UserModel> _users = [];
  List<UserModel> _filteredUsers = [];
  String? _errorMessage;
  String _searchQuery = '';

  UserListStatus get status => _status;
  List<UserModel> get users => _filteredUsers;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get isLoading => _status == UserListStatus.loading;

  Future<void> fetchUsers() async {
    _status = UserListStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await _apiService.fetchUsers();
      _applySearch();
      _status = UserListStatus.loaded;
    } catch (e) {
      _status = UserListStatus.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }

    notifyListeners();
  }

  void searchUsers(String query) {
    _searchQuery = query;
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (_searchQuery.isEmpty) {
      _filteredUsers = List.from(_users);
    } else {
      final q = _searchQuery.toLowerCase();
      _filteredUsers = _users.where((u) {
        return u.name.toLowerCase().contains(q) ||
            u.email.toLowerCase().contains(q) ||
            u.phone.toLowerCase().contains(q);
      }).toList();
    }
  }

  void reset() {
    _status = UserListStatus.idle;
    _users = [];
    _filteredUsers = [];
    _errorMessage = null;
    _searchQuery = '';
    notifyListeners();
  }
}
