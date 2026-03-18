import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:guideme_app/core/constants/api_endpoints.dart';
import 'package:guideme_app/core/utils/api_client.dart';
import 'package:guideme_app/data/model/user_model.dart';

enum AuthStatus { idle, loading, success, error }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.idle;
  UserModel? _user;
  String? _token;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get token => _token;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _token != null && _user != null;

  void _setState(AuthStatus status, {String? error}) {
    _status = status;
    _errorMessage = error;
    notifyListeners();
  }

  // ─── Register ─────────────────────────────────────────────────────────────
  Future<bool> register({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String phoneNumber,
    required String gender,
    required String address,
  }) async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.post(
        ApiEndpoints.register,
        body: {
          'firstName': firstName,
          'lastName': lastName,
          'username': username,
          'email': email,
          'password': password,
          'phoneNumber': phoneNumber,
          'gender': gender,
          'address': address,
        },
      );
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('REGISTER RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Register failed');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Login ────────────────────────────────────────────────────────────────
  Future<bool> login({required String email, required String password}) async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.post(ApiEndpoints.login, body: {'email': email, 'password': password});
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('LOGIN RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _token = response['token']; 
        _user = UserModel.fromJson(response['user']); 
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Login failed');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Verify Email ─────────────────────────────────────────────────────────
  Future<bool> verifyEmail(String token) async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.get('${ApiEndpoints.verifyEmail}?token=$token');
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('VERIFY EMAIL RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Verification failed');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Resend Verification Email ────────────────────────────────────────────
  Future<bool> resendVerification(String email) async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.post(ApiEndpoints.resendVerification, body: {'email': email});
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('RESEND VERIFICATION RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Failed to resend email');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Restore Session ──────────────────────────────────────────────────────
  Future<void> restoreSession() async {
    return;
  }

  // ─── Get Profile ──────────────────────────────────────────────────────────
  Future<bool> getProfile() async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.get(ApiEndpoints.userProfile, token: _token);
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('GET PROFILE RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _user = UserModel.fromJson(response['data']);
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Failed to get profile');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Update Profile ───────────────────────────────────────────────────────
  Future<bool> updateProfile({
    required String firstName,
    required String lastName,
    required String username,
    required String phoneNumber,
    required String gender,
    required String address,
  }) async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.put(
        ApiEndpoints.updateProfile,
        token: _token,
        body: {
          'firstName': firstName,
          'lastName': lastName,
          'username': username,
          'phoneNumber': phoneNumber,
          'gender': gender,
          'address': address,
        },
      );
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('UPDATE PROFILE RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _user = UserModel.fromJson(response['data']);
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Update profile failed');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Reset Password ───────────────────────────────────────────────────────
  Future<bool> resetPassword(String email) async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.post(ApiEndpoints.resetPassword, body: {'email': email});
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('RESET PASSWORD RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Reset password failed');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Change Password ──────────────────────────────────────────────────────
  Future<bool> changePassword({required String token, required String newPassword}) async {
    _setState(AuthStatus.loading);
    try {
      final res = await ApiClient.post(ApiEndpoints.changePassword, body: {'token': token, 'newPassword': newPassword});
      final response = jsonDecode(res.body) as Map<String, dynamic>;
      debugPrint('CHANGE PASSWORD RESPONSE: $response');

      if (res.statusCode == 200 || res.statusCode == 201) {
        _setState(AuthStatus.success);
        return true;
      }

      _setState(AuthStatus.error, error: response['message'] ?? 'Change password failed');
      return false;
    } catch (e) {
      _setState(AuthStatus.error, error: e.toString());
      return false;
    }
  }

  // ─── Logout ───────────────────────────────────────────────────────────────
  void logout() {
    _user = null;
    _token = null;
    _setState(AuthStatus.idle);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
