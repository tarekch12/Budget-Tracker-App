import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ProviderApp extends ChangeNotifier {
  final box = Hive.box('myappbox');
  List<dynamic> get transaction => box.values.toList();
  void saveTransaction(String title, String amount, bool isIncome) {
    box.add({'title': title, 'amount': amount, 'isIncome': isIncome});
    notifyListeners();
  }
}
