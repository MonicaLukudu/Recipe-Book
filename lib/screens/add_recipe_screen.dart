import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../services/recipe_service.dart';
import '../services/storage_service.dart';
import '../services/auth_service.dart';
import '../models/recipe_model.dart';
import '../utils/constants.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _timeController = TextEditingController();
  final _ingredientsController = TextEditingController();
  File? _imageFile;

  final _recipeService = RecipeService();
  final _storageService = StorageService();
  final _authService = AuthService();

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _imageFile = File(picked.path));
  }

  Future<void> _submitRecipe() async {
    if (_imageFile == null || _titleController.text.isEmpty) return;

    final id = const Uuid().v4();
    final imageUrl = await _storageService.uploadImage(
      _imageFile!,
      'recipes/$id.jpg',
    );
    final user = _authService.currentUser;

    final recipe = RecipeModel(
      id: id,
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      cookingTime: _timeController.text.trim(),
      ingredients: _ingredientsController.text
          .split(',')
          .map((e) => e.trim())
          .toList(),
      imageUrl: imageUrl,
      authorId: user!.uid,
      authorName: user.displayName ?? 'Anonymous',
      likes: 0,
      likedBy: [],
    );

    await _recipeService.addRecipe(recipe);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Add Recipe')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Recipe Title'),
            ),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Instructions'),
            ),
            TextField(
              controller: _timeController,
              decoration: const InputDecoration(labelText: 'Cooking Time'),
            ),
            TextField(
              controller: _ingredientsController,
              decoration: const InputDecoration(
                labelText: 'Ingredients (comma-separated)',
              ),
            ),
            const SizedBox(height: 10),
            _imageFile == null
                ? TextButton(
                    onPressed: _pickImage,
                    child: const Text('Upload Image'),
                  )
                : Image.file(_imageFile!, height: 100),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              onPressed: _submitRecipe,
              child: const Text('Share Recipe'),
            ),
          ],
        ),
      ),
    );
  }
}
