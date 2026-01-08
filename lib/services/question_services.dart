import 'dart:convert';
import 'package:flutter/services.dart';

class DataService {
  /// Load the entire JSON file as a Map
  static Future<Map<String, dynamic>> loadJson() async {
    try {
      final String response = await rootBundle.loadString('assets/data/file.json');
      final data = jsonDecode(response);
      return Map<String, dynamic>.from(data);
    } catch (e) {
      // Return empty map on error
      print("Error loading JSON: $e");
      return {};
    }
  }

  /// Get Recommended items
  static Future<List<Map<String, dynamic>>> getRecommended() async {
    final data = await loadJson();
    final List rawList = data["recommended"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }

  /// Get Subjects
  static Future<List<Map<String, dynamic>>> getSubjects() async {
    final data = await loadJson();
    final List rawList = data["subjects"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }

  /// Get Explanations
  static Future<List<Map<String, dynamic>>> getExplanations() async {
    final data = await loadJson();
    final List rawList = data["explanations"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }

  /// Get Subtopics
  static Future<List<Map<String, dynamic>>> getSubTopics() async {
    final data = await loadJson();
    final List rawList = data["subtopics"] ?? [];
    return rawList.map<Map<String, dynamic>>((e) {
      return e is Map ? Map<String, dynamic>.from(e) : {};
    }).toList();
  }

  static Future<List<Map<String, dynamic>>> searchAll(String query) async {
    if (query.isEmpty) return [];

    final data = await loadJson();
    List<Map<String, dynamic>> results = [];

    void searchList(List list, String source) {
      for (var item in list) {
        if (item is Map) {
          final title = item['title']?.toString().toLowerCase() ?? '';
          if (title.contains(query.toLowerCase())) {
            results.add({
              ...Map<String, dynamic>.from(item),
              "source": source, // identify where it came from
            });
          }
        }
      }
    }

    searchList(data["recommended"] ?? [], "Recommended");
    searchList(data["subjects"] ?? [], "Subjects");
    searchList(data["explanations"] ?? [], "Explanations");
    searchList(data["subtopics"] ?? [], "Subtopics");

    return results;
  }
}
