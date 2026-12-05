import 'package:flutter/material.dart';

enum PlanType { recurring, oneTime, freeform }

enum RepeatFrequency { daily, weekly, selectedDays }

class PlanEntry {
  const PlanEntry(
      {required this.id,
      required this.title,
      required this.start,
      required this.end,
      this.location,
      this.notes,
      this.completed = false,
      this.color = const Color(0xFF3E63DD)});
  final String id;
  final String title;
  final DateTime start;
  final DateTime end;
  final String? location;
  final String? notes;
  final bool completed;
  final Color color;
  Duration get duration => end.difference(start);
  PlanEntry copyWith(
          {String? title, DateTime? start, DateTime? end, bool? completed}) =>
      PlanEntry(
          id: id,
          title: title ?? this.title,
          start: start ?? this.start,
          end: end ?? this.end,
          location: location,
          notes: notes,
          completed: completed ?? this.completed,
          color: color);
}

class Program {
  const Program(
      {required this.id,
      required this.name,
      required this.type,
      required this.entries,
      this.description = '',
      this.active = true,
      this.color = const Color(0xFF3E63DD)});
  final String id;
  final String name;
  final PlanType type;
  final List<PlanEntry> entries;
  final String description;
  final bool active;
  final Color color;
  Program copyWith({String? name, List<PlanEntry>? entries, bool? active}) =>
      Program(
          id: id,
          name: name ?? this.name,
          type: type,
          entries: entries ?? this.entries,
          description: description,
          active: active ?? this.active,
          color: color);
}

class TemplateModel {
  const TemplateModel(
      {required this.id,
      required this.name,
      required this.category,
      required this.subtitle,
      required this.color,
      required this.icon});
  final String id;
  final String name;
  final String category;
  final String subtitle;
  final Color color;
  final IconData icon;
}
