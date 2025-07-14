class RecipeModel {
  final String id;
  final String title;
  final String description;
  final String cookingTime;
  final List<String> ingredients;
  final String imageUrl;
  final String authorId;
  final String authorName;
  final int likes;
  final List<String> likedBy;

  RecipeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.cookingTime,
    required this.ingredients,
    required this.imageUrl,
    required this.authorId,
    required this.authorName,
    required this.likes,
    required this.likedBy,
  });

  factory RecipeModel.fromMap(Map<String, dynamic> map) {
    return RecipeModel(
      id: map['id'] ?? '', // You can override this with doc.id from Firestore
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      cookingTime: map['cookingTime'] ?? '',
      ingredients: List<String>.from(map['ingredients'] ?? []),
      imageUrl: map['imageUrl'] ?? '',
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? '',
      likes: map['likes'] ?? 0,
      likedBy: List<String>.from(map['likedBy'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'cookingTime': cookingTime,
      'ingredients': ingredients,
      'imageUrl': imageUrl,
      'authorId': authorId,
      'authorName': authorName,
      'likes': likes,
      'likedBy': likedBy,
    };
  }

  /// Enables updating individual fields in a clean and safe way
  RecipeModel copyWith({
    String? id,
    String? title,
    String? description,
    String? cookingTime,
    List<String>? ingredients,
    String? imageUrl,
    String? authorId,
    String? authorName,
    int? likes,
    List<String>? likedBy,
  }) {
    return RecipeModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      cookingTime: cookingTime ?? this.cookingTime,
      ingredients: ingredients ?? this.ingredients,
      imageUrl: imageUrl ?? this.imageUrl,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      likes: likes ?? this.likes,
      likedBy: likedBy ?? this.likedBy,
    );
  }
}
