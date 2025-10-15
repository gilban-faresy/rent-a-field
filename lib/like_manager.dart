import 'package:flutter/material.dart';

class LikeManager extends ChangeNotifier {
  final List<String> _likedCourts = [];

  List<String> get likedCourts => List.unmodifiable(_likedCourts);

  bool isLiked(String courtName) {
    return _likedCourts.contains(courtName);
  }

  void toggleLike(String courtName) {
    if (_likedCourts.contains(courtName)) {
      _likedCourts.remove(courtName);
    } else {
      _likedCourts.add(courtName);
    }
    notifyListeners();
  }

  void clearLikes() {
    _likedCourts.clear();
    notifyListeners();
  }
  void clearAllLikes() {
  _likedCourts.clear();
  notifyListeners();
}

}

