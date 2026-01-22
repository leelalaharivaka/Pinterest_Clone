import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../home/data/models/photo_model.dart';

class PinDetailScreen extends StatelessWidget {
  final String pinId;
  final Photo? photo;

  const PinDetailScreen({
    super.key,
    required this.pinId,
    this.photo,
  });

  @override
  Widget build(BuildContext context) {
    if (photo == null) {
      // In a real app, fetch by ID if photo is null (deep link case)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final p = photo!;

    return Scaffold(
      backgroundColor: Colors.black, // Immersive background
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.transparent,
            leading:  IconButton(
              icon:  Container(
                 padding: EdgeInsets.all(8),
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   color: Colors.black45,
                 ),
                 child: Icon(Icons.chevron_left, color: Colors.white)
              ),
              onPressed: () => context.pop(),
            ),
            expandedHeight: MediaQuery.of(context).size.height * 0.7, // Take up most of screen
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'photo_${p.id}',
                child: CachedNetworkImage(
                  imageUrl: p.src.large2x,
                  fit: BoxFit.contain, // Show full image
                  placeholder: (context, url) => Container(color: Colors.grey[900]),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                          Row(
                            children: [
                              const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.photographer,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  const Text(
                                    '12.4k followers',
                                    style: TextStyle(color: Colors.grey, fontSize: 14),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[200],
                              foregroundColor: Colors.black,
                              elevation: 0,
                              shape: const StadiumBorder(),
                            ),
                            child: const Text('Follow'),
                          ),
                       ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      p.description.isNotEmpty ? p.description : 'No description available.',
                      style: const TextStyle(fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    // Action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                         _ActionButton(icon: Icons.chat_bubble_outline, label: 'Comment'),
                         _ActionButton(icon: Icons.share, label: 'Share'),
                         _ActionButton(icon: Icons.bookmark_border, label: 'Save'),
                      ],
                    ),
                     const SizedBox(height: 800), // Dummy content to scroll
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 32),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
