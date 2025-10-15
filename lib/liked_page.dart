import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'like_manager.dart';

class LikedPage extends StatefulWidget {
  const LikedPage({super.key});

  @override
  State<LikedPage> createState() => _LikedPageState();
}

class _LikedPageState extends State<LikedPage> {
  @override
  Widget build(BuildContext context) {
    final likeManager = context.watch<LikeManager>();
    final likedCourts = likeManager.likedCourts;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Liked Courts"),
        centerTitle: true,
        actions: [
          if (likedCourts.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever),
              onPressed: () {
                setState(() {
                  likeManager.clearAllLikes(); // ✅ jika kamu tambahkan fungsi ini di LikeManager
                });
              },
            ),
        ],
      ),
      body: likedCourts.isEmpty
          ? const Center(
              child: Text(
                "Belum ada yang disukai",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: likedCourts.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.favorite, color: Colors.red),
                title: Text(
                  likedCourts[index],
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      likeManager.toggleLike(likedCourts[index]);
                    });
                  },
                ),
              ),
            ),
    );
  }
}
