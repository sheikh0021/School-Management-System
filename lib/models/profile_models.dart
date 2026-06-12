import 'package:flutter/material.dart';

class ProfileInfo {
  final String name;
  final String className;
  final String section;
  final String rollNumber;
  final String admissionNumber;
  final String email;
  final String phone;
  final String guardianName;
  final String guardianPhone;
  final String address;

  const ProfileInfo({
    required this.name,
    required this.className,
    required this.section,
    required this.rollNumber,
    required this.admissionNumber,
    required this.email,
    required this.phone,
    required this.guardianName,
    required this.guardianPhone,
    required this.address,
  });
}

class ProfileStat {
  final String title;
  final String value;
  final String footer;
  final IconData icon;
  final Color color;

  const ProfileStat({
    required this.title,
    required this.value,
    required this.footer,
    required this.icon,
    required this.color,
  });
}

class ProfileDetail {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const ProfileDetail({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class ProfileAction {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const ProfileAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}
