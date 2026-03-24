import 'package:isar/isar.dart';

part 'user.g.dart';

@collection
class User {
  int id = 0;

  @Index(unique: true)
  late String email;

  late String username;

  late String passwordHash; // In real app, hash it. We'll simulate here.

  String? avatarPath;
}
