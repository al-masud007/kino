import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TrendingBanner extends StatelessWidget {
  const TrendingBanner({
    super.key,
    required this.bannerImages,
    required this.trendingMovieTitle,
    required this.trendingName,
    required this.rating,
    required this.releaseYear,
    required this.category,
    required this.movieDuration,
  });

  final List<String> bannerImages;
  final String trendingMovieTitle;
  final String trendingName;
  final String rating;
  final String releaseYear;
  final String category;
  final String movieDuration;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 460,
      width: double.infinity,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: bannerImages.length,
            itemBuilder: (context, index) {
              return Container(
                height: 460,
                width: double.infinity,
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xFF1A1B20),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  // 'lib/assets/images/image.jpg',
                  bannerImages[index],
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
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Row(
              children: [
                SvgPicture.asset(
                  'lib/assets/images/Vector.svg',
                  height: 24,
                  width: 24,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 8),
                const Text(
                  'KINO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  trendingName,
                  style: TextStyle(
                    color: Color(0xFFFFC107),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  trendingMovieTitle,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star, color: Color(0xFFFFC107), size: 20),
                    SizedBox(width: 4),
                    Text(
                      rating,
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    SizedBox(width: 8),
                    Text(
                      '$releaseYear • $category • $movieDuration',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      height: 4,
                      width: 24,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const CircleAvatar(
                      radius: 2.5,
                      backgroundColor: Colors.white54,
                    ),
                    const SizedBox(width: 6),
                    const CircleAvatar(
                      radius: 2.5,
                      backgroundColor: Colors.white54,
                    ),
                    const SizedBox(width: 6),
                    const CircleAvatar(
                      radius: 2.5,
                      backgroundColor: Colors.white54,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
