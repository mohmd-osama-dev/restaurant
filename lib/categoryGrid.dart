import 'package:flutter/material.dart';
import 'main.dart';
import 'models.dart';
import 'recipeDetails.dart';

class BfScreen extends StatelessWidget {
  final String nameCategory;
  final List<Recipe> recipesg;

  const BfScreen(this.nameCategory, this.recipesg, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(nameCategory),
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.keyboard_backspace_rounded)),
      ),
      body: GridView.builder(
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: categories[0].recipes.length,
        itemBuilder: (context, index) {
          return MaterialButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => RecipeDetails(recipesg[index]),
              ));
            },
            child: Card(
              color: Colors.grey[50],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(recipesg[index].image),
                  Text(recipesg[index].name)
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
