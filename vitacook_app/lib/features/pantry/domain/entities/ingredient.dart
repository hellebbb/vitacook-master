import 'package:equatable/equatable.dart';

class Ingredient extends Equatable {
  final int id;
  final String nombre;
  final double cantidad;

  const Ingredient({
    required this.id,
    required this.nombre,
    required this.cantidad,
  });

  @override
  List<Object?> get props => [id, nombre, cantidad];
}
