import 'package:go_router/go_router.dart';
import '../../shared/widgets/main_navigation_scaffold.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) =>
            const MainNavigationScaffold(initialIndex: 0),
      ),
    ],
  );
}
