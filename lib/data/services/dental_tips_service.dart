import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/dental_tip.dart';

/// Service class for loading and managing dental tips data
class DentalTipsService {
  /// Load dental tips from local JSON file
  static Future<List<DentalTip>> loadDentalTips() async {
    try {
      // Load JSON file from assets
      final String response =
          await rootBundle.loadString('assets/data/dental_tips.json');
      
      // Parse JSON data
      final List<dynamic> data = json.decode(response);
      
      // Convert JSON to list of DentalTip objects
      return data.map((json) => DentalTip.fromJson(json)).toList();
    } catch (e) {
      // Handle errors and return empty list
      print('Error loading dental tips: $e');
      return [];
    }
  }

  /// Get dental tips by category
  static List<DentalTip> filterByCategory(
    List<DentalTip> tips,
    String category,
  ) {
    return tips.where((tip) => tip.category == category).toList();
  }

  /// Get all unique categories
  static List<String> getCategories(List<DentalTip> tips) {
    return tips.map((tip) => tip.category).toSet().toList();
  }
}
