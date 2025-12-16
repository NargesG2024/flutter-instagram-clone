// possible operations

import 'package:flutter_instagram_clone/features/auth/domain/entities/app_user.dart';

abstract class AuthRepo {
  Future<AppUser?> loginWhithEmailPassword(String email, String password);
  Future<AppUser?> registerWhithEmailPassword(
    String name,
    String email,
    String password,
  );
  Future<void> logout();
  Future<AppUser?> getCurrentUser();
}
