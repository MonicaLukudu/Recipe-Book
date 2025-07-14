import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../screens/recipe_detail_screen.dart';
import '../services/recipe_service.dart';

class RecipeCard extends StatefulWidget {
  final RecipeModel recipe;
  const RecipeCard({required this.recipe, super.key});

  @override
  State<RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard> {
  late bool _isLiked;
  late int _likeCount;

  // In a real app, this would be the actual logged-in user's ID.
  // For development, we'll use a hardcoded mock user ID.
  final String _mockUserId = 'user_123';

  @override
  void initState() {
    super.initState();
    // Initialize the local state from the recipe data
    _likeCount = widget.recipe.likes;
    // Check if our mock user has already liked this recipe
    _isLiked = widget.recipe.likedBy.contains(_mockUserId);
  }

  void _toggleLike() {
    // This method now updates the local UI state instantly.
    // In a real app, this would also call the service to update the backend.
    setState(() {
      if (_isLiked) {
        _likeCount -= 1;
        _isLiked = false;
      } else {
        _likeCount += 1;
        _isLiked = true;
      }
    });

    // When you re-integrate Firebase, you'll call the service here.
    // Note: The real service call should be wrapped in a try-catch block.
    // RecipeService().likeRecipe(widget.recipe.id, _mockUserId);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isLiked ? 'Added to favorites!' : 'Removed from favorites.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RecipeDetailScreen(recipe: widget.recipe),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        clipBehavior: Clip.antiAlias, // Ensures the image respects the card's rounded corners
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.recipe.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.recipe.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "By ${widget.recipe.authorName} • ${widget.recipe.cookingTime}",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.recipe.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          color: _isLiked ? Colors.red : Colors.grey.shade600,
                        ),
                        onPressed: _toggleLike,
                      ),
                      Text('$_likeCount likes'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
