import 'package:flutter/material.dart';

class StampModel {
  final String id;
  final String storeId;
  final String itemName;
  final String description;
  final int totalSlots;
  final int completedSlots;
  final IconData icon;
  final bool isCompleted;

  const StampModel({
    required this.id,
    required this.storeId,
    required this.itemName,
    required this.description,
    required this.totalSlots,
    required this.completedSlots,
    required this.icon,
    required this.isCompleted,
  });
}

List<StampModel> stamps = [
  StampModel(
    id: "1",
    storeId: "1",
    itemName: "itemName1",
    description: "description1",
    totalSlots: 14,
    completedSlots: 6,
    icon: Icons.circle,
    isCompleted: false,
  ),
  StampModel(
    id: "2",
    storeId: "1",
    itemName: "itemName2",
    description: "description2",
    totalSlots: 8,
    completedSlots: 8,
    icon: Icons.circle,
    isCompleted: true,
  ),
  StampModel(
    id: "3",
    storeId: "2",
    itemName: "itemName3",
    description: "description3",
    totalSlots: 3,
    completedSlots: 2,
    icon: Icons.circle,
    isCompleted: false,
  ),
];
