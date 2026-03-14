import 'package:flutter/material.dart';

enum ActivityCategory { focus, study, gym, reading, diy, meditate, plan }

extension ActivityCategoryX on ActivityCategory {
  String get label {
    switch (this) {
      case ActivityCategory.focus:
        return 'Focus';
      case ActivityCategory.study:
        return 'Study';
      case ActivityCategory.gym:
        return 'Gym';
      case ActivityCategory.reading:
        return 'Reading';
      case ActivityCategory.diy:
        return 'DIY';
      case ActivityCategory.meditate:
        return 'Meditate';
      case ActivityCategory.plan:
        return 'Plan';
    }
  }

  String get value => name; // for DB

  Color get color {
    switch (this) {
      case ActivityCategory.focus:
        return const Color(0xFFE8A55B); // Amber

      case ActivityCategory.study:
        return const Color(0xFF8BE05D); // Green

      case ActivityCategory.gym:
        return const Color(0xFF67D6E8); // Aqua

      case ActivityCategory.reading:
        return const Color(0xFFE95C86); // Rose

      case ActivityCategory.diy:
        return const Color(0xFFB15CE8); // Purple

      case ActivityCategory.meditate:
        return const Color(0xFF5C6BC0); // Indigo calm

      case ActivityCategory.plan:
        return const Color(0xFF607D8B); // Structured slate
    }
  }
}
