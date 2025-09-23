part of 'usuario_cubit.dart';

@immutable
abstract class UsuarioState {}

class UsuarioInitial extends UsuarioState {
  final existeUsuario = false;

  /*@override
  String toString() => 'UsuarioInitial: existeUsuario: $existeUsuario';*/
}

class UsuarioActivo extends UsuarioState {
  final Usuario usuario;
  final existeUsuario = true;

  UsuarioActivo({required this.usuario});
}
