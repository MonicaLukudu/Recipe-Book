import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/mock_data_service.dart';
import '../models/recipe_model.dart';
import '../widgets/recipe_card.dart';
import '../utils/constants.dart';
import 'auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // In a real app, this would sign the user out and navigate to the login screen.
  // For now, it's a placeholder.
  void _signOut(BuildContext context) {
    // When you re-integrate Firebase, you'll use this:
    // await AuthService().signOut();
    // Navigator.of(context).pushAndRemoveUntil(
    //   MaterialPageRoute(builder: (context) => const LoginScreen()),
    //   (route) => false,
    // );

    // For now, just show a message.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sign Out functionality is disabled in mock mode.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // In mock mode, we check for a real user but fall back to mock data.
    final user = AuthService().currentUser;

    // If no real user is logged in, use mock data for development.
    if (user == null) {
      return _buildMockProfile(context);
    }

    // This part will be used when you have real user authentication.
    // For now, it's unreachable because we start on MainScreen.
    return const Center(child: Text("Real user profile will be here."));
  }

  /// Builds the profile screen using mock data.
  Widget _buildMockProfile(BuildContext context) {
    final mockUser = MockData.getMockUser();
    final userRecipes = MockData.getUserRecipes(mockUser['uid']);

    return Scaffold(
      // We add an AppBar here for the sign-out button
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _signOut(context),
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info Header
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(mockUser['profileImageUrl']),
                  radius: 40,
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(mockUser['name'], style: TextStyles.header),
                    Text(mockUser['email'], style: TextStyles.body),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),
            const Text('Your Recipes', style: TextStyles.header),
            const SizedBox(height: 10),
            // User's Recipes List
            userRecipes.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text("You haven't posted any recipes yet."),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true, // Important for nested lists
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: userRecipes.length,
                    itemBuilder: (context, index) {
                      final RecipeModel recipe = userRecipes[index];
                      // Reuse the RecipeCard for a consistent look
                      return RecipeCard(recipe: recipe);
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
