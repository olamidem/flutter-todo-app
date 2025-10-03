import 'package:flutter/material.dart';
import 'package:todo_app/features/authentication/repository/authentication_repository.dart';

class AuthenticationController {
  const AuthenticationController(this.repository);

  final AuthenticationRepository repository;

  Future<void> sendOTp({
    required String phoneNumber,
    required BuildContext context,
  }) async {
    return repository.sendOTp(phoneNumber: phoneNumber, context: context);
  }
}
