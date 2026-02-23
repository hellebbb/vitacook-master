import 'package:flutter/material.dart';
import 'recipe_card.dart';

class RecipeCardExample extends StatelessWidget {
  const RecipeCardExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RecipeCard - Ejemplos de Uso'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Grid View (Móvil - 2 columnas)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 300,
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  RecipeCard(
                    titulo: 'Pasta Carbonara',
                    descripcion: 'Deliciosa pasta italiana con huevo, queso parmesano y panceta',
                    ingredientCount: 5,
                    onTap: () {},
                  ),
                  RecipeCard(
                    titulo: 'Ensalada César',
                    descripcion: 'Fresca ensalada con lechuga romana, crutones y aderezo césar',
                    ingredientCount: 7,
                    icon: Icons.eco,
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Grid View (Tablet - 3 columnas)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 280,
              child: GridView.count(
                crossAxisCount: 3,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  RecipeCard(
                    titulo: 'Tacos al Pastor',
                    descripcion: 'Tacos mexicanos con carne marinada, piña y cilantro',
                    ingredientCount: 8,
                    onTap: () {},
                  ),
                  RecipeCard(
                    titulo: 'Sushi Roll',
                    descripcion: 'Rollos de arroz con pescado fresco y vegetales',
                    ingredientCount: 6,
                    icon: Icons.set_meal,
                    onTap: () {},
                  ),
                  RecipeCard(
                    titulo: 'Pizza Margherita',
                    descripcion: 'Pizza clásica italiana con tomate, mozzarella y albahaca',
                    ingredientCount: 4,
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'List View (Vertical)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 400,
              child: ListView(
                children: [
                  SizedBox(
                    height: 180,
                    child: RecipeCard(
                      titulo: 'Paella Valenciana',
                      descripcion: 'Arroz español con mariscos, pollo y azafrán. Un plato tradicional lleno de sabor mediterráneo.',
                      ingredientCount: 12,
                      icon: Icons.soup_kitchen,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 180,
                    child: RecipeCard(
                      titulo: 'Ramen Japonés',
                      descripcion: 'Sopa de fideos con caldo rico, huevo marinado y cerdo chashu',
                      ingredientCount: 10,
                      onTap: () {},
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
