import 'package:conceptnest/explanation/go_to_another.dart';
import 'package:conceptnest/services/favourites_services.dart';
import 'package:conceptnest/services/question_services.dart';
// import 'package:conceptnest/services/favorite_service.dart';
import 'package:flutter/material.dart';

class ExplanationScreen extends StatefulWidget {
  const ExplanationScreen({super.key});

  @override
  State<ExplanationScreen> createState() => _ExplanationScreenState();
}

class _ExplanationScreenState extends State<ExplanationScreen> {
  final FavoriteService _favoriteService = FavoriteService();

  Future<Map<String, List<dynamic>>> loadAllData() async {
    final recommended = await DataService.getRecommended();
    return {"recommended": recommended};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text("Explanation")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: FutureBuilder<Map<String, List<dynamic>>>(
          future: loadAllData(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final recommended = snapshot.data!["recommended"]!;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _titleRow("Recommended"),
                  _grid(recommended, context),
                  _titleRow("Subjects"),
                  _gridVertically(recommended, context),
                  _titleRow("Expalnation"),
                  _gridVertically(recommended, context),
                  _titleRow("SubTopics"),
                  _gridVertically(recommended, context),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _titleRow(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const Text("See All", style: TextStyle(color: Colors.blue)),
        ],
      ),
    );
  }

  Widget _grid(List list, BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),

      itemCount: list.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (_, index) {
        return _buildMatterCard(list[index], context);
      },
    );
  }

  Widget _gridVertically(List list, BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: GridView.builder(
        // shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (_, index) {
          return Container(
            // width: 160,
            margin: const EdgeInsets.only(right: 10),
            child: _buildMatterCard(list[index], context),
          );
        },
      ),
    );
  }

  Widget _buildMatterCard(Map item, BuildContext context) {
    final String itemId = item["id"].toString();

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => GoToAnother(data: item)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
          gradient: LinearGradient(
            colors: [Colors.blue.shade800, Colors.blue.shade800],
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                item["title"] ?? "No Title",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            // Bottom description
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["title"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      item["description"],
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),

            // ❤️ Favorite Icon
            Positioned(
              top: 6,
              right: 6,
              child: IconButton(
                onPressed: () async {
                  await _favoriteService.toggleFavorite(itemId);
                  setState(() {});
                },
                icon: FutureBuilder<bool>(
                  future: _favoriteService.isFavorite(itemId),
                  builder: (context, snapshot) {
                    final isFav = snapshot.data ?? false;
                    return Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.white,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
