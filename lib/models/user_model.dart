import 'package:loop/models/stamp_model.dart';

class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String email;
  final String gender;
  final String profileImageUrl;
  final List<StampModel> stamps;
  final double points;
  final double evaluatedValue;
  final int minRedemptionThreshold;

  UserModel({
    required this.email,
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.gender,
    this.profileImageUrl = '',
    this.stamps = const [],
    this.points = 0,
    this.evaluatedValue = 0,
    this.minRedemptionThreshold = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      phoneNumber: json['phone'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      profileImageUrl: json['profileImageUrl'] as String? ?? '',
    );
  }

  UserModel copyWith({
    String? email,
    String? id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? gender,
    String? profileImageUrl,
    List<StampModel>? stamps,
    double? points,
    double? evaluatedValue,
    int? minRedemptionThreshold,
  }) {
    return UserModel(
      email: email ?? this.email,
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      stamps: stamps ?? this.stamps,
      points: points ?? this.points,
      evaluatedValue: evaluatedValue ?? this.evaluatedValue,
      minRedemptionThreshold:
          minRedemptionThreshold ?? this.minRedemptionThreshold,
    );
  }
}
