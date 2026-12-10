import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/router/route%20name,path.dart';

import '../Calls.dart';
import '../Communities.dart';
import '../Events.dart';
import '../Payments.dart';
import '../Privacy.dart';
import '../Select Contact.dart';
import '../Updates.dart';
import '../callUi.dart';
import '../chats.dart';
import '../constants/data.dart';
import '../editProfile.dart';
import '../groupCreation.dart';
import '../homepage.dart';
import '../individual_chat.dart';
import '../introductionPage.dart';
import '../login.dart';
import '../newcommunity.dart';
import '../select call.dart';
import '../settings.dart';
import '../subPages.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RoutePaths.WelcomeScreen,

  refreshListenable: user,

  redirect: (context, state) {
    final isLoggedIn =
        user.value['number'] != null &&
        user.value['number'].toString().isNotEmpty;

    final isIntroPage = state.matchedLocation == RoutePaths.WelcomeScreen;

    final isLoginPage = state.matchedLocation == RoutePaths.Login;

    if (!isLoggedIn && !isIntroPage && !isLoginPage) {
      return RoutePaths.WelcomeScreen;
    }

    if (isLoggedIn && (isIntroPage || isLoginPage)) {
      return RoutePaths.homepage;
    }

    return null;
  },
  routes: [
    GoRoute(
      path: RoutePaths.WelcomeScreen,
      name: RouteNames.WelcomeScreen,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: RoutePaths.Login,
      name: RouteNames.Login,
      builder: (context, state) => const Login(),
    ),
    GoRoute(
      path: RoutePaths.homepage,
      name: RouteNames.homepage,
      builder: (context, state) {
        final extra = state.extra;

        final int initialIndex = extra is int ? extra : 0;

        return MyHomePage(initialIndex: initialIndex);
      },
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
    ),
    GoRoute(
      path: RoutePaths.groupCreation,
      name: RouteNames.groupCreation,
      builder: (context, state) => const groupCreation(),
    ),
    GoRoute(
      path: RoutePaths.SelectCall,
      name: RouteNames.SelectCall,
      builder: (context, state) => const SelectCall(),
    ),
    GoRoute(
      path: RoutePaths.Callui,
      name: RouteNames.Callui,
      builder: (context, state) {
        final me = CallPerson.fromCurrentUser(user.value);
        final extra = state.extra;

        if (extra is CallArgs && extra.participants.isNotEmpty) {
          return Callui(
            participants: extra.participants,
            caller: extra.caller,
            initialVideo: extra.isVideo,
          );
        }

        return Callui(participants: [me], caller: me);
      },
    ),
    GoRoute(
      path: RoutePaths.newCommunity,
      name: RouteNames.newCommunity,
      builder: (context, state) => const newCommunity(),
    ),
    GoRoute(
      path: RoutePaths.IndividualChat,
      name: RouteNames.IndividualChat,
      builder: (context, state) {
        final extra = state.extra;

        if (extra is! Map<String, dynamic>) {
          return const Scaffold(
            body: Center(child: Text('Invalid contact information')),
          );
        }

        return IndividualChat(contact: extra);
      },
    ),
    GoRoute(
      path: RoutePaths.LinkedDevicesPage,
      name: RouteNames.LinkedDevicesPage,
      builder: (context, state) => const LinkedDevicesPage(),
    ),
    GoRoute(
      path: RoutePaths.StatusPrivacyPage,
      name: RouteNames.StatusPrivacyPage,
      builder: (context, state) => const StatusPrivacyPage(),
    ),
    GoRoute(
      path: RoutePaths.Events,
      name: RouteNames.Events,
      builder: (context, state) => const Events(),
    ),
    GoRoute(
      path: RoutePaths.Broadcasts,
      name: RouteNames.Broadcasts,
      builder: (context, state) => const Broadcasts(),
    ),
    GoRoute(
      path: RoutePaths.Privacy,
      name: RouteNames.Privacy,
      builder: (context, state) => const Privacy(),
    ),
  ],
  errorBuilder: (context, state) {
    return Scaffold(body: Center(child: Text('Page not found: ${state.uri}')));
  },
);
