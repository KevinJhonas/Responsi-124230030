import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
//import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import 'detail_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final Box favoritesBox = Hive.box('favorites');
  String username = "";

  @override
  void initState() {
    super.initState();
    getUserName();
  }

  void getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('username') ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites")),
      body: username.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ValueListenableBuilder(
              valueListenable: favoritesBox.listenable(),
              builder: (context, Box box, widget) {
                final myKeys = box.keys
                    .where((key) => key.toString().startsWith("${username}_"))
                    .toList();

                if (myKeys.isEmpty) {
                  return const Center(child: Text("Belum ada favorit"));
                }

                return ListView.builder(
                  itemCount: myKeys.length,
                  itemBuilder: (context, index) {
                    final key = myKeys[index];
                    final item = box.get(key);
                    final article = Article.fromJson(
                      Map<String, dynamic>.from(item),
                    );

                    return ListTile(
                      // return Dismissible(
                      leading: Image.network(
                        article.imageurl,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (c, o, s) => const Icon(Icons.image),
                      ),
                      title: Text(
                        article.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(article.newsSite),
                      // direction: DismissDirection.horizontal,
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          box.delete(key);
                          //onDismissed: (direction) {
                          //delete(key);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Dihapus dari favorit"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        },
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPage(
                              articleId: article.id,
                              endpoint: 'articles',
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
    );
  }
}
