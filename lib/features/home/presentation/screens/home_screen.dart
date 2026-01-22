import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import '../providers/home_provider.dart';
import '../widgets/pin_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      ref.read(homeNotifierProvider.notifier).loadPhotos();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeNotifierProvider);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(homeNotifierProvider.notifier).refresh(),
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              const SliverAppBar(
                floating: true,
                snap: true,
                title: Text('Browse'), // Simplified header
                // In a real app, this would be a custom TabBar
              ),
              if (state.errorMessage != null && state.photos.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(state.errorMessage!),
                        ElevatedButton(
                          onPressed: () => ref.read(homeNotifierProvider.notifier).refresh(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  sliver: SliverMasonryGrid.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childCount: state.photos.length + (state.isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                         if (index < state.photos.length) {
                           final photo = state.photos[index];
                            return PinCard(
                              photo: photo,
                              onTap: () {
                                context.push('/pin/${photo.id}', extra: photo);
                              },
                            );
                         } else {
                           return const Padding(
                             padding: EdgeInsets.all(16.0),
                             child: Center(child:  CupertinoActivityIndicator()),
                           );
                         }
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
