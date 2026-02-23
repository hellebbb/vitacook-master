import 'package:flutter/material.dart';

class RecipeCard extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final int? ingredientCount;
  final VoidCallback? onTap;
  final IconData? icon;

  const RecipeCard({
    super.key,
    required this.titulo,
    required this.descripcion,
    this.ingredientCount,
    this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 200;
        final isMedium =
            constraints.maxWidth >= 200 && constraints.maxWidth < 300;

        final headerHeight = isCompact ? 100.0 : (isMedium ? 120.0 : 140.0);
        final iconSize = isCompact ? 40.0 : (isMedium ? 48.0 : 56.0);
        final borderRadius = isCompact ? 12.0 : 16.0;
        final contentPadding = isCompact ? 8.0 : 12.0;
        final titleMaxLines = isCompact ? 1 : 2;
        final descriptionMaxLines = isCompact ? 2 : 3;

        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(borderRadius),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: headerHeight,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primaryContainer,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(borderRadius),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      icon ?? Icons.restaurant_menu,
                      size: iconSize,
                      color: Colors.white,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(contentPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          titulo,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: isCompact ? 14.0 : null,
                                  ),
                          maxLines: titleMaxLines,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: isCompact ? 4.0 : 8.0),
                        Expanded(
                          child: Text(
                            descripcion,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withOpacity(0.6),
                                      fontSize: isCompact ? 11.0 : null,
                                    ),
                            maxLines: descriptionMaxLines,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (ingredientCount != null) ...[
                          SizedBox(height: isCompact ? 4.0 : 8.0),
                          Row(
                            children: [
                              Icon(
                                Icons.shopping_basket_outlined,
                                size: isCompact ? 14.0 : 16.0,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              SizedBox(width: 4.0),
                              Flexible(
                                child: Text(
                                  '$ingredientCount ingrediente${ingredientCount != 1 ? 's' : ''}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        fontWeight: FontWeight.w600,
                                        fontSize: isCompact ? 10.0 : null,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
