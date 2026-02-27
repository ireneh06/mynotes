import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:flutter/cupertino.dart';

@immutable //this class & subclasses internals are nerver gonna be changed except initialization, variables need to be final
class AuthUser {
  final bool isEmailVerified;

  const AuthUser({required this.isEmailVerified});

  //factory initializer,
  factory AuthUser.fromFirebase(User user) => AuthUser(
    isEmailVerified: user.emailVerified,
  ); //requ: needs isEmailVF: variable
}
