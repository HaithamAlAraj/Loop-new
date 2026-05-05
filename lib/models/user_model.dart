import 'package:loop/models/stamp_model.dart';

class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String email;
  final String passwordHash;
  final String gender;
  final String profileImageUrl;
  final String tierId;
  final DateTime createdAt;
  final List<StampModel> stamps;
  final double points;

  UserModel({
    required this.email,
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.passwordHash,
    required this.gender,
    required this.profileImageUrl,
    required this.tierId,
    required this.createdAt,
    required this.stamps,
    required this.points,
  });

  UserModel copyWith({
    String? email,
    String? id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? passwordHash,
    String? gender,
    String? profileImageUrl,
    String? tierId,
    DateTime? createdAt,
    List<StampModel>? stamps,
    double? points,
  }) {
    return UserModel(
      email: email ?? this.email,
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      passwordHash: passwordHash ?? this.passwordHash,
      gender: gender ?? this.gender,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      tierId: tierId ?? this.tierId,
      createdAt: createdAt ?? this.createdAt,
      stamps: stamps ?? this.stamps,
      points: points ?? this.points,
    );
  }
}
