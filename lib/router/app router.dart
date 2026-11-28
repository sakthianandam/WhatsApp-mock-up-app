import 'package:whats_app/chats.dart';
import 'package:whats_app/Updates.dart';
import 'package:whats_app/Communities.dart';
import 'package:whats_app/Calls.dart';
import 'package:whats_app/Select Contact.dart';
import 'package:whats_app/editProfile.dart';
import 'package:whats_app/main.dart';
import 'package:whats_app/router/route%20name,path.dart';
import 'package:whats_app/settings.dart';
import 'package:whats_app/Payments.dart';

import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RoutePaths.homepage,

  routes: [
    GoRoute(
      path: RoutePaths.homepage,
      name: RouteNames.homepage,
      builder: (context, state) => const MyHomePage(),
    ),

    GoRoute(
      path: RoutePaths.chat,
      name: RouteNames.chat,
      builder: (context, state) => const Chats(),
    ),

    GoRoute(
      path: RoutePaths.updates,
      name: RouteNames.updates,
      builder: (context, state) => const Updates(),
    ),

    GoRoute(
      path: RoutePaths.communities,
      name: RouteNames.communities,
      builder: (context, state) => const Communities(),
    ),

    GoRoute(
      path: RoutePaths.calls,
      name: RouteNames.calls,
      builder: (context, state) => const Calls(),
    ),

    GoRoute(
      path: RoutePaths.selectContact,
      name: RouteNames.selectContact,
      builder: (context, state) => const selectContact(),
    ),

    GoRoute(
      path: RoutePaths.payments,
      name: RouteNames.payments,
      builder: (context, state) => const Payments(),
    ),

    GoRoute(
      path: RoutePaths.settings,
      name: RouteNames.settings,
      builder: (context, state) => const Settings(),
    ),
    GoRoute(
      path: RoutePaths.editProfile,
      name: RouteNames.editProfile,
      builder: (context, state) => const editProfile(),
    )
  ],
);