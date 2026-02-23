import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../controllers/recipes_controller.dart';
import '../widgets/recipe_card.dart';

class RecipesPage extends StatefulWidget {
  const RecipesPage({super.key});

  @override
  State<RecipesPage> createState() => _RecipesPageState();
}

class _RecipesPageState extends State<RecipesPage> {
  late final RecipesController _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller = context.read<RecipesController>();
      _controller.addListener(_onControllerUpdate);
      _controller.loadRecipes();
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    super.dispose();
  }

  void _onControllerUpdate() {
    if (_controller.status == RecipesStatus.error && mounted) {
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
        title: const Text('Recetas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<RecipesController>().loadRecipes();
            },
          ),
        ],
      ),
      body: Consumer<RecipesController>(
        builder: (context, controller, child) {
          switch (controller.status) {
            case RecipesStatus.loading:
            case RecipesStatus.initial:
              return _buildLoadingIndicator();

            case RecipesStatus.error:
              return ErrorDisplayWidget(
                message: controller.errorMessage,
                onRetry: controller.retry,
              );

            case RecipesStatus.success:
              if (controller.recipes.isEmpty) {
                return _buildEmptyState(context);
              }
              return _buildResponsiveLayout(controller);
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateRecipeDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Nueva Receta'),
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
                color: Theme.of(context).colorScheme.secondaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.restaurant_menu,
                size: 80.sp,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              '¡No hay recetas aún!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              'Crea tu primera receta y comienza a cocinar platillos deliciosos con los ingredientes de tu despensa',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            FilledButton.icon(
              onPressed: () => _showCreateRecipeDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('Crear Receta'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveLayout(RecipesController controller) {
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

  Widget _buildListView(RecipesController controller) {
    return RefreshIndicator(
      onRefresh: () => controller.loadRecipes(),
      child: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: controller.recipes.length,
        itemBuilder: (context, index) {
          final recipe = controller.recipes[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: RecipeCard(recipe: recipe),
          );
        },
      ),
    );
  }

  Widget _buildGridView(RecipesController controller, double width) {
    int crossAxisCount = 2;
    if (width >= 900) {
      crossAxisCount = 4;
    } else if (width >= 700) {
      crossAxisCount = 3;
    }

    return RefreshIndicator(
      onRefresh: () => controller.loadRecipes(),
      child: GridView.builder(
        padding: EdgeInsets.all(16.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.75,
        ),
        itemCount: controller.recipes.length,
        itemBuilder: (context, index) {
          final recipe = controller.recipes[index];
          return RecipeCard(recipe: recipe);
        },
      ),
    );
  }

  void _showCreateRecipeDialog(BuildContext context) {
    final tituloController = TextEditingController();
    final instruccionesController = TextEditingController();
    final ingredientIdsController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Nueva Receta'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16.h),
              TextField(
                controller: instruccionesController,
                decoration: const InputDecoration(
                  labelText: 'Instrucciones',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
              ),
              SizedBox(height: 16.h),
              TextField(
                controller: ingredientIdsController,
                decoration: const InputDecoration(
                  labelText: 'IDs de Ingredientes (separados por comas)',
                  hintText: 'Ej: 1,2,3',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          Consumer<RecipesController>(
            builder: (context, controller, child) {
              return FilledButton(
                onPressed: controller.isCreating
                    ? null
                    : () async {
                        final titulo = tituloController.text.trim();
                        final instrucciones =
                            instruccionesController.text.trim();
                        final ingredientIdsText =
                            ingredientIdsController.text.trim();

                        if (titulo.isEmpty || instrucciones.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Por favor completa todos los campos obligatorios'),
                            ),
                          );
                          return;
                        }

                        List<int> ingredientIds = [];
                        if (ingredientIdsText.isNotEmpty) {
                          try {
                            ingredientIds = ingredientIdsText
                                .split(',')
                                .map((e) => int.parse(e.trim()))
                                .toList();
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'IDs de ingredientes inválidos. Usa números separados por comas.'),
                              ),
                            );
                            return;
                          }
                        }

                        final success = await controller.addRecipe(
                          titulo: titulo,
                          instrucciones: instrucciones,
                          ingredientIds: ingredientIds,
                        );

                        if (success && dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Receta creada exitosamente'),
                              ),
                            );
                          }
                        } else if (!success && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text('Error: ${controller.errorMessage}'),
                            ),
                          );
                        }
                      },
                child: controller.isCreating
                    ? SizedBox(
                        width: 16.w,
                        height: 16.h,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Text('Crear'),
              );
            },
          ),
        ],
      ),
    );
  }
}
