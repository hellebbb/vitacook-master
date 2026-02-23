import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/responsive_builder_widget.dart';
import '../controllers/pantry_controller.dart';
import '../widgets/ingredient_card.dart';
import '../widgets/ingredient_grid.dart';

class PantryPage extends StatefulWidget {
  const PantryPage({super.key});

  @override
  State<PantryPage> createState() => _PantryPageState();
}

class _PantryPageState extends State<PantryPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = context.read<PantryController>();
      controller.addListener(_onControllerUpdate);
      controller.loadPantryIngredients();
    });
  }

  @override
  void dispose() {
    context.read<PantryController>().removeListener(_onControllerUpdate);
    super.dispose();
  }

  void _onControllerUpdate() {
    final controller = context.read<PantryController>();
    if (controller.status == PantryStatus.error && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(controller.errorMessage),
          backgroundColor: Theme.of(context).colorScheme.error,
          action: SnackBarAction(
            label: 'Reintentar',
            textColor: Colors.white,
            onPressed: () => controller.retry(),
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
              return const LoadingWidget();

            case PantryStatus.error:
              return ErrorDisplayWidget(
                message: controller.errorMessage,
                onRetry: controller.retry,
              );

            case PantryStatus.success:
              if (controller.ingredients.isEmpty) {
                return _buildEmptyState(context);
              }
              return _buildIngredientsList(controller);

            case PantryStatus.initial:
              return const LoadingWidget();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.kitchen_outlined,
              size: 80.sp,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            ),
            SizedBox(height: 24.h),
            Text(
              'Despensa vacía',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 12.h),
            Text(
              'Agrega ingredientes para comenzar a gestionar tu inventario',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIngredientsList(PantryController controller) {
    return ResponsiveBuilderWidget(
      mobile: _buildMobileLayout(controller),
      tablet: _buildTabletLayout(controller),
    );
  }

  Widget _buildMobileLayout(PantryController controller) {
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

  Widget _buildTabletLayout(PantryController controller) {
    return RefreshIndicator(
      onRefresh: () => controller.loadPantryIngredients(),
      child: IngredientGrid(ingredients: controller.ingredients),
    );
  }
}
