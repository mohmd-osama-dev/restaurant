import 'package:flutter/material.dart';
import 'package:restaurant/main.dart';
import 'models.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetails(this.recipe, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
      ),
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                recipe.image,
                width: 300,
                height: 300,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Ingredients:',
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),

                  // ...recipe.ingredients.map((ingredient) => Text(
                  //     '- $ingredient',
                  //     style: const TextStyle(
                  //         fontSize: 18, fontWeight: FontWeight.w400))),

                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: recipe.ingredients.length,
                    itemBuilder: (context, i) {
                      return Text('- ${recipe.ingredients[i]}');
                    },
                  )
                ],
              ),
            ),
            FavoriteButton(recipe)
          ],
        ),
      ),
    );
  }
}

class FavoriteButton extends StatefulWidget {
  final Recipe recipe;
  const FavoriteButton(this.recipe, {super.key});
  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: IconButton(
          onPressed: () {
            setState(() {
              isFavorite = !isFavorite;
              if (isFavorite) {
                favoriteRecipeList.add(widget.recipe);
              } else {
                favoriteRecipeList.remove(widget.recipe);
              }
            });
          },
          icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border_rounded)),
      title: Text(
        isFavorite ? 'Added to Favorites List' : 'Add to Favorite list',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }
}
