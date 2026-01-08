import 'dart:convert';
import 'package:conceptnest/utilies/item.dart';
import 'package:flutter/services.dart';
// import 'models.dart';

class DataService {
  static Future<List<Recommended>> loadRecommended() async {
    final dataString = await rootBundle.loadString('assets/data/file.json');
    final jsonData = json.decode(dataString);
    final List<dynamic> recommendedList = jsonData['recommended'];
    return recommendedList.map((r) => Recommended.fromJson(r)).toList();
  }
}
