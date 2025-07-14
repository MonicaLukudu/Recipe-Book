import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recipe_model.dart';
import '../utils/constants.dart';

class DatabaseService {
  final _firestore = FirebaseFirestore.instance;

  CollectionReference get recipesRef =>
      _firestore.collection(FirebaseCollections.recipes);

  CollectionReference get usersRef =>
      _firestore.collection(FirebaseCollections.users);

  /// Fetch all recipes as a stream
  Stream<List<RecipeModel>> getAllRecipes() {
    return recipesRef.orderBy('createdAt', descending: true).snapshots().map((
      snapshot,
    ) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final recipe = RecipeModel.fromMap(data);
        return recipe.copyWith(id: doc.id); // Optional override
      }).toList();
    });
  }

  /// Get a user's profile by ID
  Future<Map<String, dynamic>?> getUserById(String userId) async {
    final doc = await usersRef.doc(userId).get();
    return doc.exists ? doc.data() as Map<String, dynamic> : null;
  }

  /// Add or update a recipe
  Future<void> upsertRecipe(RecipeModel recipe) async {
    await recipesRef.doc(recipe.id).set(recipe.toMap());
  }

  /// Delete a recipe
  Future<void> deleteRecipe(String recipeId) async {
    await recipesRef.doc(recipeId).delete();
  }

  /// Like/Unlike recipe transactionally
  Future<void> toggleLike(String recipeId, String userId) async {
    final ref = recipesRef.doc(recipeId);

    await _firestore.runTransaction((txn) async {
      final doc = await txn.get(ref);
      if (!doc.exists) return;

      final data = doc.data() as Map<String, dynamic>;
      final likedBy = List<String>.from(data['likedBy']);
      int likes = data['likes'] ?? 0;

      if (likedBy.contains(userId)) {
        likedBy.remove(userId);
        likes -= 1;
      } else {
        likedBy.add(userId);
        likes += 1;
      }

      txn.update(ref, {'likedBy': likedBy, 'likes': likes});
    });
  }
}
