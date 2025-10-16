import 'package:go_router/go_router.dart';

import '../presentation/login/screen/front_screen.dart';
import '../presentation/screen/main_screen.dart';

class NavScreen {

  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const FrontScreen(),
      ),
      GoRoute(
        path: '/main',
        builder: (context, state) => const MainScreen(),
      ),
    ]
  );
}