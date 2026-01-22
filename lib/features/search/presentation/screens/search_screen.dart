import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import '../providers/search_provider.dart';
import '../../../home/presentation/widgets/pin_card.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(searchNotifierProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CupertinoSearchTextField(
                onChanged: (value) {
                  ref.read(searchNotifierProvider.notifier).onQueryChanged(value);
                },
                placeholder: 'Search for ideas',
                
              ),
            ),
            if (state.isLoading)
              const Expanded(child: Center(child: CupertinoActivityIndicator()))
            else if (state.results.isEmpty && state.query.isNotEmpty && state.errorMessage == null)
              const Expanded(child: Center(child: Text('No results found')))
            else if (state.errorMessage != null)
               Expanded(child: Center(child: Text(state.errorMessage!)))
            else if (state.results.isEmpty)
               const Expanded(child: Center(child: Text('Search for amazing photos')))
            else
              Expanded(
                child: MasonryGridView.count(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  itemCount: state.results.length,
                  itemBuilder: (context, index) {
                    final photo = state.results[index];
                    return PinCard(
                      photo: photo,
                      onTap: () {
                         context.push('/pin/${photo.id}', extra: photo);
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
