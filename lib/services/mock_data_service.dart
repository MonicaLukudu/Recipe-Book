import '../models/recipe_model.dart';

/// A service that provides mock data for UI development.
/// This allows you to build and test screens without a live Firebase connection.
class MockData {
  static final List<RecipeModel> _recipes = [
    RecipeModel(
      id: 'mock_1',
      title: 'Classic Spaghetti Carbonara',
      description:
          'A classic Italian pasta dish made with eggs, hard cheese, cured pork, and black pepper. The dish was created in the middle of the 20th century, in Rome.',
      cookingTime: '25 mins',
      ingredients: [
        '200g spaghetti',
        '100g pancetta or guanciale',
        '2 large free-range eggs',
        '50g Pecorino Romano cheese, grated',
        'Freshly ground black pepper',
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1622197993228-28c3ab452df0?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=1200',
      authorId: 'user_123',
      authorName: 'Chef Isabella',
      likes: 142,
      likedBy: [],
    ),
    RecipeModel(
      id: 'mock_2',
      title: 'Avocado Toast with Egg',
      description:
          'A simple and nutritious breakfast. Toasted bread topped with mashed avocado, a sprinkle of salt, pepper, and a perfectly fried egg.',
      cookingTime: '10 mins',
      ingredients: [
        '2 slices of whole-grain bread',
        '1 ripe avocado',
        '2 eggs',
        '1 tsp lemon juice',
        'Red pepper flakes',
        'Salt and pepper to taste',
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1525351484163-7529414344d8?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=1200',
      authorId: 'user_456',
      authorName: 'Healthy Eats',
      likes: 256,
      likedBy: [],
    ),
    RecipeModel(
      id: 'mock_3',
      title: 'Homemade Margherita Pizza',
      description:
          'The quintessential Neapolitan pizza. Made with San Marzano tomatoes, fresh mozzarella, fresh basil, salt, and extra-virgin olive oil.',
      cookingTime: '1 hour 30 mins',
      ingredients: [
        '1 ball of pizza dough',
        '1/2 cup pizza sauce',
        '150g fresh mozzarella, sliced',
        'Handful of fresh basil leaves',
        '2 tbsp olive oil',
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1598021680133-eb3a1619a2a3?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=1200',
      authorId: 'user_123',
      authorName: 'Chef Isabella',
      likes: 489,
      likedBy: [],
    ),
  ];

  /// Returns all mock recipes for the home screen.
  static List<RecipeModel> getRecipes() {
    return _recipes;
  }

  /// Returns recipes for a specific user, for the profile screen.
  static List<RecipeModel> getUserRecipes(String authorId) {
    return _recipes.where((recipe) => recipe.authorId == authorId).toList();
  }

  /// Mock user profile data
  static final Map<String, dynamic> _mockUser = {
    'uid': 'user_123',
    'name': 'Chef Isabella',
    'email': 'isabella@recipe.com',
    'profileImageUrl':
        'https://images.unsplash.com/photo-1580489944761-15a19d654956?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=600',
  };

  /// Returns a mock user profile.
  static Map<String, dynamic> getMockUser() {
    return _mockUser;
  }
}