import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/responsive_builder_widget.dart';
import '../controllers/recipes_controller.dart';
import '../widgets/recipe_grid.dart';
import '../widgets/recipe_list.dart';

class RecipesPage extends StatefulWidget {
  const RecipesPage({super.key});

  @override
  State<RecipesPage> createState() => _RecipesPageState();
}

class _RecipesPageState extends State<RecipesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = context.read<RecipesController>();
      controller.addListener(_onControllerUpdate);
      controller.loadRecipes();
    });
  }

  @override
  void dispose() {
    context.read<RecipesController>().removeListener(_onControllerUpdate);
    super.dispose();
  }

  void _onControllerUpdate() {
    final controller = context.read<RecipesController>();
    if (controller.status == RecipesStatus.error && mounted) {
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
          if (controller.status == RecipesStatus.loading) {
            return const LoadingWidget();
          }

          if (controller.status == RecipesStatus.error) {
            return ErrorDisplayWidget(
              message: controller.errorMessage,
              onRetry: controller.retry,
            );
          }

          return ResponsiveBuilderWidget(
            mobile: RecipeList(recipes: controller.recipes),
            tablet: RecipeGrid(
              recipes: controller.recipes,
              crossAxisCount: 3,
            ),
            desktop: RecipeGrid(
              recipes: controller.recipes,
              crossAxisCount: 4,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateRecipeDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Nueva Receta'),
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
