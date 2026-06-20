import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/article_model.dart';
import '../services/firestore_service.dart';

class DetailScreen extends StatefulWidget {
  final ArticleModel article;

  const DetailScreen({super.key, required this.article});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final FirestoreService _firestore = FirestoreService();
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('favorites')
        .doc(user.uid)
        .collection('items')
        .where('id', isEqualTo: widget.article.id)
        .get();

    setState(() {
      isFav = snapshot.docs.isNotEmpty;
    });
  }

  Future<void> toggleFavorite() async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      await _firestore.addFavorite(user.uid, {
        'id': widget.article.id,
        'title': widget.article.title,
        'image': widget.article.imageUrl,
        'summary': widget.article.summary,
        'newsSite': widget.article.newsSite,
      });

      setState(() {
        isFav = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Added to favorites"),
        ),
      );
    } catch (e) {
      print("ERROR FAVORITE = $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail News"),
        actions: [
          IconButton(
            onPressed: toggleFavorite,
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              article.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Source: ${article.newsSite}",
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(article.summary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
