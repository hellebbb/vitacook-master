import 'package:equatable/equatable.dart';

class Recipe extends Equatable {
  final int id;
  final String titulo;
  final String instrucciones;
  final List<int> ingredientIds;

  const Recipe({
    required this.id,
    required this.titulo,
    required this.instrucciones,
    required this.ingredientIds,
  });

  @override
  List<Object?> get props => [id, titulo, instrucciones, ingredientIds];
}
