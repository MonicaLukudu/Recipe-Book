import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../widgets/recipe_card.dart';
import '../utils/constants.dart';
import '../services/mock_data_service.dart'; // Import the mock data

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the list of mock recipes
    final List<RecipeModel> recipes = MockData.getRecipes();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Recipe Feed'),
      ),
      body: recipes.isEmpty
          ? Center(
              child: Text('No recipes yet 🍳', style: TextStyles.header),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                final recipe = recipes[index];
                return RecipeCard(recipe: recipe);
              },
            ),
    );
  }
}
