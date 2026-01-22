import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/data/models/photo_model.dart';
import '../../features/pin_detail/presentation/screens/pin_detail_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/create/presentation/screens/create_screen.dart';
import '../../features/messages/presentation/screens/messages_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../shared/widgets/main_wrapper.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorHome = GlobalKey<NavigatorState>(debugLabel: 'home');
final GlobalKey<NavigatorState> _shellNavigatorSearch = GlobalKey<NavigatorState>(debugLabel: 'search');
final GlobalKey<NavigatorState> _shellNavigatorCreate = GlobalKey<NavigatorState>(debugLabel: 'create');
final GlobalKey<NavigatorState> _shellNavigatorMessages = GlobalKey<NavigatorState>(debugLabel: 'messages');
final GlobalKey<NavigatorState> _shellNavigatorProfile = GlobalKey<NavigatorState>(debugLabel: 'profile');

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainWrapper(navigationShell: navigationShell);
      },
      branches: [
        // Home Branch
        StatefulShellBranch(
          navigatorKey: _shellNavigatorHome,
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const HomeScreen(),
              routes: [
                 // Detail route will go here
              ],
            ),
          ],
        ),
        // Search Branch
        StatefulShellBranch(
          navigatorKey: _shellNavigatorSearch,
          routes: [
            GoRoute(
              path: '/search',
              name: 'search',
              builder: (context, state) => const SearchScreen(),
            ),
          ],
        ),
        // Create Branch
        StatefulShellBranch(
          navigatorKey: _shellNavigatorCreate,
          routes: [
            GoRoute(
              path: '/create',
              name: 'create',
              builder: (context, state) => const CreateScreen(),
            ),
          ],
        ),
        // Messages Branch
        StatefulShellBranch(
          navigatorKey: _shellNavigatorMessages,
          routes: [
            GoRoute(
              path: '/messages',
              name: 'messages',
              builder: (context, state) => const MessagesScreen(),
            ),
          ],
        ),
        // Profile Branch
        StatefulShellBranch(
          navigatorKey: _shellNavigatorProfile,
          routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/pin/:pinId',
      builder: (context, state) {
        final pinId = state.pathParameters['pinId']!;
        final photo = state.extra as Photo?;
        return PinDetailScreen(pinId: pinId, photo: photo);
      },
    ),
  ],
);
