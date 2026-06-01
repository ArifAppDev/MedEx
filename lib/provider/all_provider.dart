import 'package:flutter/material.dart';

final class AllProviders extends ChangeNotifier {
  bool _isActive = true;
  bool get isActive => _isActive;

  void toggleNotification() {
    _isActive = !isActive;
    notifyListeners();
  }

  bool _isSelect = false;
  bool get isSelect => _isSelect;

  void toogleSelect() {
    _isSelect = !_isSelect;
    notifyListeners();
  }

  int _selectedIndexis = 0;
  int get selectedIndexis => _selectedIndexis;

  void selctionNumber(int index) {
    _selectedIndexis = index;
    notifyListeners();
  }
  //=========== check box signup =========

  bool _isChecked = false;
  bool get isChecked => _isChecked;

  void toggleCheckbox() {
    _isChecked = !_isChecked;
    notifyListeners();
  }

  //=========== check box informed =========

  bool _isCheckedinformed = false;
  bool get isCheckedinformed => _isCheckedinformed;

  void toggleCheckboxinformed() {
    _isCheckedinformed = !_isCheckedinformed;
    notifyListeners();
  }

  //=========== check box login =========

  bool _isCheckedrememberpassword = false;
  bool get isCheckedrememberpassword => _isCheckedrememberpassword;

  void toggleCheckboxrememberPass() {
    _isCheckedrememberpassword = !_isCheckedrememberpassword;
    notifyListeners();
  }

  // List<int> selectedIndexes;

  // List<bool> multiSelected;

  // int currentPage = 0;

  // PageController pageController = PageController();

  // double doublepercent = 0.0;

  // AllProviders()
  //   : selectedIndexes = List.filled(4, -1),
  //     multiSelected = List.filled(6, false);

  // void resetSurvey() {
  //   selectedIndexes = List.filled(questionandlist.length, -1);
  //   multiSelected = List.filled(
  //     questionandlist[2].keys.where((k) => k.startsWith('ans')).length,
  //     false,
  //   );
  //   currentPage = 0;
  //   doublepercent = 0.0;
  //   pageController.jumpToPage(0);
  //   notifyListeners();
  // }

  // void select(int pageIndex, int answerIndex) {
  //   selectedIndexes[pageIndex] = answerIndex;
  //   _updateProgress();
  //   notifyListeners();
  // }

  // void selectMulti(int answerIndex) {
  //   multiSelected[answerIndex] = !multiSelected[answerIndex];
  //   _updateProgress();
  //   notifyListeners();
  // }

  // void onPageChanged(int page) {
  //   currentPage = page;
  //   _updateProgress();
  //   notifyListeners();
  // }

  // void nextPage() {
  //   if (currentPage < questionandlist.length - 1) {
  //     pageController.nextPage(
  //       duration: const Duration(milliseconds: 300),
  //       curve: Curves.easeInOut,
  //     );
  //   }
  // }

  // void _updateProgress() {
  //   int answered = 0;

  //   for (int i = 0; i < questionandlist.length; i++) {
  //     if (i == 2) {
  //       if (multiSelected.any((e) => e)) answered++;
  //     } else if (selectedIndexes[i] != -1) {
  //       answered++;
  //     }
  //   }

  //   doublepercent = answered / questionandlist.length;
  // }

  int _selectedIndex = -1;
  int get selectedIndex => _selectedIndex;

  void selection(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
