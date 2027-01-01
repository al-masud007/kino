import 'package:flutter/material.dart';

class TrendingList extends StatelessWidget {
  const TrendingList({super.key, required this.trendingMovieImages});

  final List<String> trendingMovieImages;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: trendingMovieImages.length,
        itemBuilder: (context, index) {
          return Container(
            width: 140,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFF1A1B20),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              trendingMovieImages[index],
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: Colors.white54,
                    size: 48,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
