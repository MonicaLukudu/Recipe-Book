import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../utils/constants.dart';
import '../services/recipe_service.dart';

class RecipeDetailScreen extends StatefulWidget {
  final RecipeModel recipe;
  const RecipeDetailScreen({required this.recipe, super.key});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  late bool _isLiked;
  late int _likeCount;
  final String _mockUserId = 'user_123'; // Mock user ID for development

  @override
  void initState() {
    super.initState();
    _likeCount = widget.recipe.likes;
    _isLiked = widget.recipe.likedBy.contains(_mockUserId);
  }

  void _toggleLike() {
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
    // RecipeService().likeRecipe(widget.recipe.id, _mockUserId);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isLiked ? 'Added to favorites!' : 'Removed from favorites.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(widget.recipe.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.recipe.imageUrl,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            Text("By ${widget.recipe.authorName}", style: TextStyles.body),
            const SizedBox(height: 10),
            Text("Cooking Time: ${widget.recipe.cookingTime}", style: TextStyles.body),
            const SizedBox(height: 20),
            Text("Ingredients", style: TextStyles.header),
            const SizedBox(height: 8),
            ...widget.recipe.ingredients
                .map((item) => Text("• $item", style: TextStyles.body))
                .toList(),
            const SizedBox(height: 20),
            Text("Instructions", style: TextStyles.header),
            const SizedBox(height: 8),
            Text(widget.recipe.description, style: TextStyles.body),
            const SizedBox(height: 30),
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked ? Colors.red : Colors.grey,
                    size: 30,
                  ),
                  onPressed: _toggleLike,
                ),
                Text('$_likeCount likes', style: TextStyles.body),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
