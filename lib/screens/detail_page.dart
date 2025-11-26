import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/models.dart';

class DetailPage extends StatefulWidget {
  final int articleId;
  final String endpoint;

  const DetailPage({super.key, required this.articleId, required this.endpoint});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Article? article;
  bool isLoading = true;
  bool isFavorite = false;
  String username = "";
  final Box favoritesBox = Hive.box('favorites');

  @override
  void initState() {
    super.initState();
    initData();
  }

  void initData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    username = prefs.getString('username') ?? "";
    fetchDetail();
  }

  String get favoriteKey => "${username}_${widget.articleId}";

  void checkFavorite() {
    setState(() {
      isFavorite = favoritesBox.containsKey(favoriteKey);
    });
  }

  Future<void> fetchDetail() async {
    final response = await http.get(
      Uri.parse('https://api.spaceflightnewsapi.net/v4/${widget.endpoint}/${widget.articleId}/'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        article = Article.fromJson(data);
        isLoading = false;
        checkFavorite();
      });
    }
  }

  void _toggleFavorite() {
    if (isFavorite) {
      favoritesBox.delete(favoriteKey);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Dihapus dari favorit"), backgroundColor: Colors.red),
      );
    } else {
      favoritesBox.put(favoriteKey, article!.toJson());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ditambahkan ke favorit"), backgroundColor: Colors.green),
      );
    }
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  Future<void> _launchUrl() async {
    if (article != null) {
      final Uri url = Uri.parse(article!.url);
      if (!await launchUrl(url)) {
        throw Exception('Could not launch $url');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail"),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
          )
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    article!.imageurl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (c, o, s) => const Icon(Icons.broken_image, size: 100),
                  ),
                  const SizedBox(height: 16),
                  Text(article!.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Published: ${article!.publishedAt} | Site: ${article!.newsSite}", style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 16),
                  Text(article!.summary, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _launchUrl,
        child: const Icon(Icons.launch),
      ),
    );
  }
}