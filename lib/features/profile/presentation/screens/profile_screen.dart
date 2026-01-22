import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import '../../../home/presentation/providers/home_provider.dart';
import '../../../home/presentation/widgets/pin_card.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Reusing the home provider for now to show some pins on the profile
    final homeState = ref.watch(homeNotifierProvider);

    return Scaffold(
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              expandedHeight: 40,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              actions: [
                IconButton(icon: const Icon(Icons.share), onPressed: () {}),
                IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
              ],
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                   const CircleAvatar(
                     radius: 60,
                     backgroundColor: Colors.grey,
                     child: Text('U', style: TextStyle(fontSize: 40, color: Colors.white)),
                     // In real app: backgroundImage: NetworkImage(userProfileUrl),
                   ),
                   const SizedBox(height: 16),
                   const Text(
                     'User Name',
                     style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                   ),
                   const SizedBox(height: 8),
                   const Text(
                     '@username_handle',
                     style: TextStyle(color: Colors.grey, fontSize: 14),
                   ),
                   const SizedBox(height: 16),
                   const Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text('1.2k followers', style: TextStyle(fontWeight: FontWeight.w600)),
                       SizedBox(width: 8),
                       Text('•'),
                       SizedBox(width: 8),
                       Text('245 following', style: TextStyle(fontWeight: FontWeight.w600)),
                     ],
                   ),
                   const SizedBox(height: 24),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       FilledButton.tonal(
                         onPressed: () {},
                         child: const Text('Edit Profile'),
                       ),
                       const SizedBox(width: 8),
                       FilledButton.tonal(
                         onPressed: () {},
                         child: const Text('Share'),
                       ),
                     ],
                   ),
                   const SizedBox(height: 24),
                ],
              ),
            ),
            SliverPersistentHeader(
              delegate: _SliverAppBarDelegate(
                TabBar(
                  controller: _tabController,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: Colors.black,
                  tabs: const [
                    Tab(text: 'Created'),
                    Tab(text: 'Saved'),
                  ],
                ),
              ),
              pinned: true,
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            // Created Tab
            homeState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : MasonryGridView.count(
                    padding: const EdgeInsets.all(8),
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    itemCount: homeState.photos.length,
                    itemBuilder: (context, index) {
                      final photo = homeState.photos[index];
                      return PinCard(
                        photo: photo,
                        onTap: () {
                           context.push('/pin/${photo.id}', extra: photo);
                        },
                      );
                    },
                  ),
            // Saved Tab (Mock same content for demo)
             homeState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : MasonryGridView.count(
                    padding: const EdgeInsets.all(8),
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    itemCount: homeState.photos.reversed.length, // Just reverse for variety
                    itemBuilder: (context, index) {
                      final photo = homeState.photos.reversed.toList()[index];
                      return PinCard(
                        photo: photo,
                        onTap: () {
                           context.push('/pin/${photo.id}', extra: photo);
                        },
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _SliverAppBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
