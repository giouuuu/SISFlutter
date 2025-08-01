import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SidebarItemModel {
  final String title;
  final String key;
  final IconData icon;

  SidebarItemModel({
    required this.key,
    required this.icon,
    required this.title,
  });
}

List<SidebarItemModel> sidebarItems = [
  SidebarItemModel(key: 'home', icon: LucideIcons.house, title: 'Home'),
  SidebarItemModel(
    key: 'accounts',
    icon: LucideIcons.usersRound,
    title: 'Accounts',
  ),
  SidebarItemModel(
    key: 'inventory',
    icon: LucideIcons.layers,
    title: 'Inventory',
  ),
  SidebarItemModel(
    key: 'finance',
    icon: LucideIcons.philippinePeso,
    title: 'Finance',
  ),
  SidebarItemModel(
    key: 'employees',
    icon: LucideIcons.idCard,
    title: 'Employees',
  ),
  SidebarItemModel(
    key: 'reports',
    icon: LucideIcons.fileText,
    title: 'Reports',
  ),
  SidebarItemModel(
    key: 'profile',
    icon: LucideIcons.userRound,
    title: 'Profile',
  ),
];
