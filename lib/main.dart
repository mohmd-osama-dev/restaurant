import 'package:flutter/material.dart';
import 'categoryGrid.dart';
import 'models.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

final List<Category> categories = [
  Category('Breakfast', [
    Recipe('pancake', 'images/Pancakes.jpg', ['ay 7gaa', 'ay 7gaa', 'ay 7gaa']),
    Recipe('omlete', 'images/omlete.jpg', ['ay 7gaa', 'ay 7gaa', 'ay 7gaa']),
  ]),
  Category('lunch', [
    Recipe('chicken', 'images/chicken.jpg', ['ay 7gaa', 'ay 7gaa', 'ay 7gaa']),
    Recipe('pasta', 'images/pasta.jpg', ['ay 7gaa', 'ay 7gaa', 'ay 7gaa']),
  ]),
  Category('Dinner', [
    Recipe('steak', 'images/steak.jpg', ['ay 7gaa', 'ay 7gaa', 'ay 7gaa']),
    Recipe('salad', 'images/salad.jpg', ['ay 7gaa', 'ay 7gaa', 'ay 7gaa']),
  ]),
];

// ignore: must_be_immutable
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const FavoriteList(),
          ));
        },
        child: const Icon(
          Icons.favorite,
          size: 45,
        ),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: Container(
          margin: const EdgeInsets.only(left: 40),
          width: 300,
          height: 55,
          child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                "images/t3allaa.jpg",
                fit: BoxFit.fill,
              )),
        ),
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 20),
        child: ListView.builder(
          itemCount: categories.length,
          itemBuilder: (context, i) {
            return Card(
              color: const Color.fromARGB(255, 111, 178, 121),
              child: ListTile(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) =>
                        BfScreen(categories[i].name, categories[i].recipes),
                  ));
                },
                title: Text("${i + 1}: ${categories[i].name}"),
                trailing: const Icon(Icons.arrow_forward_ios_sharp),
              ),
            );
          },
        ),
      ),
    );
  }
}

class FavoriteList extends StatefulWidget {
  const FavoriteList({super.key});

  @override
  State<FavoriteList> createState() => _FavoriteListState();
}

List<Recipe> favoriteRecipeList = [];

class _FavoriteListState extends State<FavoriteList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          'favorite List',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
        ),
        actions: const [
          Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
          SizedBox(
            width: 15,
          )
        ],
      ),
      body: ListView.builder(
        itemCount: favoriteRecipeList.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.greenAccent,
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(favoriteRecipeList[index].image),
              ),
              title: Text(
                favoriteRecipeList[index].name,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          );
        },
      ),
    );
  }
}
