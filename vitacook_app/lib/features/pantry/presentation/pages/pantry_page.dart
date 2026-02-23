import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../controllers/pantry_controller.dart';
import '../widgets/ingredient_card.dart';

class PantryPage extends StatefulWidget {
  const PantryPage({super.key});

  @override
  State<PantryPage> createState() => _PantryPageState();
}

class _PantryPageState extends State<PantryPage> {
  late final PantryController _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller = context.read<PantryController>();
      _controller.addListener(_onControllerUpdate);
      _controller.loadPantryIngredients();
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    super.dispose();
  }

  void _onControllerUpdate() {
    if (_controller.status == PantryStatus.error && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_controller.errorMessage),
          backgroundColor: Theme.of(context).colorScheme.error,
          action: SnackBarAction(
            label: 'Reintentar',
            textColor: Colors.white,
            onPressed: () => _controller.retry(),
          ),
          duration: const Duration(seconds: 5),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Despensa'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<PantryController>().loadPantryIngredients();
            },
          ),
        ],
      ),
      body: Consumer<PantryController>(
        builder: (context, controller, child) {
          switch (controller.status) {
            case PantryStatus.loading:
            case PantryStatus.initial:
              return _buildLoadingIndicator();

            case PantryStatus.error:
              return ErrorDisplayWidget(
                message: controller.errorMessage,
                onRetry: controller.retry,
              );

            case PantryStatus.success:
              if (controller.ingredients.isEmpty) {
                return _buildEmptyState(context);
              }
              return _buildResponsiveLayout(controller);
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.kitchen_outlined,
                size: 80.sp,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              '¡Tu despensa está vacía!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              'Comienza agregando ingredientes para gestionar tu inventario y descubrir recetas deliciosas',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Agregar Ingrediente'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveLayout(PantryController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isPhone = constraints.maxWidth < 600;

        if (isPhone) {
          return _buildListView(controller);
        } else {
          return _buildGridView(controller, constraints.maxWidth);
        }
      },
    );
  }

  Widget _buildListView(PantryController controller) {
    return RefreshIndicator(
      onRefresh: () => controller.loadPantryIngredients(),
      child: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: controller.ingredients.length,
        itemBuilder: (context, index) {
          final ingredient = controller.ingredients[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: IngredientCard(ingredient: ingredient),
          );
        },
      ),
    );
  }

  Widget _buildGridView(PantryController controller, double width) {
    int crossAxisCount = 2;
    if (width >= 900) {
      crossAxisCount = 4;
    } else if (width >= 700) {
      crossAxisCount = 3;
    }

    return RefreshIndicator(
      onRefresh: () => controller.loadPantryIngredients(),
      child: GridView.builder(
        padding: EdgeInsets.all(16.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.85,
        ),
        itemCount: controller.ingredients.length,
        itemBuilder: (context, index) {
          final ingredient = controller.ingredients[index];
          return IngredientCard(ingredient: ingredient);
        },
      ),
    );
  }
}
