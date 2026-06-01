import 'package:flutter/material.dart';

final class DropdownProviders extends ChangeNotifier {
  //================= gender update value =================

  String? _selectResidencyProgramValue;
  String? get selectResidencyProgramValue => _selectResidencyProgramValue;
  void updateResidencyProgramValue(String? newValue) {
    _selectResidencyProgramValue = newValue;
    notifyListeners();
  }

  //================= home location dropdown ===================
  final List<String> programList = [
    'Anesthesiology',
    'Dermatology',
    'Emergency Medicine',
    'Family Medicine',
    'Internal Medicine',
    'Neurology',
    'Obstetrics and Gynecology',
    'Orthopedic Surgery',
    'Otolaryngology',
    'Pediatrics',
    'Physical Medicine and Rehabilitation',
    'Plastic Surgery',
    'Psychiatry',
    'Radiology',
    'Surgery (General)',
  ];
}
