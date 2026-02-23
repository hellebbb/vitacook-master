import 'package:go_router/go_router.dart';
import '../../features/recipes/presentation/pages/recipes_page.dart';
import '../../features/pantry/presentation/pages/pantry_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/recipes',
    routes: [
      GoRoute(
        path: '/recipes',
        name: 'recipes',
        builder: (context, state) => const RecipesPage(),
      ),
      GoRoute(
        path: '/pantry',
        name: 'pantry',
        builder: (context, state) => const PantryPage(),
      ),
    ],
  );
}
