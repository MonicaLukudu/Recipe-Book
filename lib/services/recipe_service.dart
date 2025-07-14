import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recipe_model.dart';

class RecipeService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addRecipe(RecipeModel recipe) async {
    await _firestore.collection('recipes').doc(recipe.id).set(recipe.toMap());
  }

  Stream<List<RecipeModel>> getAllRecipes() {
    return _firestore
        .collection('recipes')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => RecipeModel.fromMap(doc.data()))
              .toList();
        });
  }

  Future<void> likeRecipe(String recipeId, String userId) async {
    DocumentReference ref = _firestore.collection('recipes').doc(recipeId);
    await _firestore.runTransaction((txn) async {
      DocumentSnapshot snapshot = await txn.get(ref);
      if (snapshot.exists) {
        List<String> likedBy = List<String>.from(snapshot['likedBy']);
        int likes = snapshot['likes'];

        if (likedBy.contains(userId)) {
          likedBy.remove(userId);
          likes -= 1;
        } else {
          likedBy.add(userId);
          likes += 1;
        }

        txn.update(ref, {'likedBy': likedBy, 'likes': likes});
      }
    });
  }

  Future<void> deleteRecipe(String recipeId) async {
    await _firestore.collection('recipes').doc(recipeId).delete();
  }
}
