import 'package:flutter/material.dart';

enum TaskPriority {
  normal,
  urgent,
  important,
}

class TaskModel {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final TaskPriority priority;
  final bool isCompleted;
  final IconData icon;

  TaskModel({
    required this.id,
    required this.title,
    this.description = '',
    required this.date,
    required this.priority,
    this.isCompleted = false,
    required this.icon,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    TaskPriority? priority,
    bool? isCompleted,
    IconData? icon,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      icon: icon ?? this.icon,
    );
  }
}

// Dummy Data
List<TaskModel> getDummyTasks() {
  final now = DateTime.now();
  return [
    TaskModel(
      id: '1',
      title: 'UI UX Designer',
      description: 'Design the main dashboard for the new project.',
      date: DateTime(now.year, now.month, 10),
      priority: TaskPriority.normal,
      icon: Icons.palette_outlined,
    ),
    TaskModel(
      id: '2',
      title: 'Mobile App Designer',
      description: 'Create mobile app wireframes.',
      date: DateTime(now.year, now.month, 18),
      priority: TaskPriority.urgent,
      icon: Icons.phone_iphone,
    ),
    TaskModel(
      id: '3',
      title: 'Web Designer',
      description: 'Prepare landing page assets.',
      date: DateTime(now.year, now.month, 22),
      priority: TaskPriority.important,
      icon: Icons.web,
    ),
    TaskModel(
      id: '4',
      title: 'Landing Page Designer',
      description: 'Design the marketing landing page.',
      date: DateTime(now.year, now.month, 17),
      priority: TaskPriority.urgent,
      icon: Icons.dashboard_customize_outlined,
    ),
    TaskModel(
      id: '5',
      title: 'Meeting with Client',
      description: 'Discuss requirements for phase 2.',
      date: DateTime(now.year, now.month, 25),
      priority: TaskPriority.normal,
      icon: Icons.people_outline,
    ),
  ];
}
