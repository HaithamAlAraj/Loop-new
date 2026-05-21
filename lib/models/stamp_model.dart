import 'package:flutter/material.dart';
import 'package:loop/core/utils/icons/app_icons.dart';

class StampModel {
  final String id;
  final String? storeId;
  final String itemName;
  final String? description;
  final int totalSlots;
  final int completedSlots;
  final IconData icon;
  final bool isCompleted;
  final String? shopName;

  const StampModel({
    required this.id,
    this.storeId,
    required this.itemName,
    this.description,
    required this.totalSlots,
    required this.completedSlots,
    required this.icon,
    required this.isCompleted,
    this.shopName,
  });

  factory StampModel.fromJson(Map<String, dynamic> json) {
    final completed = json['stampsCounter'] as int? ?? 0;
    final required = json['stampsRequired'] as int? ?? 0;
    return StampModel(
      id: json['stampId'] as String? ?? '',
      itemName: json['stampName'] as String? ?? '',
      description: json['stampDescription'] as String?,
      totalSlots: required,
      completedSlots: completed,
      icon: iconFromString(json['iconUrl'] as String?),
      isCompleted: completed >= required && required > 0,
      shopName: json['shopName'] as String?,
    );
  }

  static IconData iconFromString(String? name) {
    if (name == null || name.isEmpty) return Icons.circle;
    return AppIcons.icons[name.toLowerCase()] ?? Icons.circle;
  }
}
