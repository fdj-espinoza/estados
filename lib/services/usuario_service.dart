import 'package:estados/models/usuario.dart';
import 'package:flutter/material.dart';

class UsuarioService with ChangeNotifier {
  Usuario? _usuario;

  Usuario? get usuario => _usuario;
  bool get existeUsuario => _usuario != null;

  set usuario(Usuario user) {
    _usuario = user;
    notifyListeners();
  }

  void cambiarEdad(int edad) {
    if (!existeUsuario) return;
    _usuario!.edad = edad;
    notifyListeners();
  }

  void removerUsuario() {
    if (!existeUsuario) return;
    _usuario = null;
    notifyListeners();
  }

  void agregarProfesion() {
    if (!existeUsuario) return;
    _usuario!.profesiones.add('Profesion ${_usuario!.profesiones.length + 1}');
    notifyListeners();
  }
}
