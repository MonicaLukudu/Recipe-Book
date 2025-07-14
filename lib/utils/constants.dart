import 'package:flutter/material.dart';

/// App-wide theme colors
class AppColors {
  static const primary = Colors.deepOrange;
  static const accent = Colors.orangeAccent;
  static const background = Colors.white;
  static const text = Colors.black87;
}

/// Firebase collection names
class FirebaseCollections {
  static const users = 'users';
  static const recipes = 'recipes';
}

/// Navigation route names (optional for named routes)
class RouteNames {
  static const login = '/login';
  static const signup = '/signup';
  static const profileSetup = '/profileSetup';
  static const home = '/home';
  static const addRecipe = '/addRecipe';
  static const profile = '/profile';
}

/// Common text styles
class TextStyles {
  static const header = TextStyle(fontSize: 24, fontWeight: FontWeight.bold);
  static const body = TextStyle(fontSize: 16, color: AppColors.text);
}
