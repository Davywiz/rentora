import 'dart:async';

import 'package:uuid/uuid.dart';

import '../models/app_user.dart';

class MockAuthService {
  MockAuthService() : _uuid = const Uuid();

  final Uuid _uuid;

  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (password.length < 6) {
      throw const AuthException('Use at least 6 characters for your password.');
    }

    final name = email.split('@').first.replaceAll('.', ' ');
    final titleName = name
        .split(' ')
        .map(
          (part) => part.isEmpty
              ? part
              : '${part[0].toUpperCase()}${part.substring(1)}',
        )
        .join(' ');

    return AppUser(
      id: _uuid.v4(),
      fullName: titleName.isEmpty ? 'Rentora Guest' : titleName,
      email: email.trim(),
    );
  }

  Future<AppUser> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1100));

    if (fullName.trim().split(' ').length < 2) {
      throw const AuthException('Enter your full name to continue.');
    }

    if (password.length < 6) {
      throw const AuthException('Use at least 6 characters for your password.');
    }

    return AppUser(
      id: _uuid.v4(),
      fullName: fullName.trim(),
      email: email.trim(),
    );
  }

  Future<void> sendPasswordReset(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!email.contains('@')) {
      throw const AuthException('Enter a valid email address.');
    }
  }
}

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;
}
