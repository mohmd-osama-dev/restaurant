class Category {
  final String name;
  final List<Recipe> recipes;
  Category(this.name, this.recipes);
}

class Recipe {
  final String name;
  final String image;
  final List<String> ingredients;

  Recipe(this.name, this.image, this.ingredients);
}
