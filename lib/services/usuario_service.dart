import 'dart:async';

import 'package:estados/models/usuario.dart';

class _UsuarioService {
  Usuario? _usuario;

  //Por default el stream solo puede ser escuchado una vez
  //StreamController.broadcast() permite que el stream pueda ser escuchado por varios widgets
  final StreamController<Usuario?> _usuarioStreamController =
      StreamController<Usuario?>.broadcast();

  Usuario? get usuario => _usuario;

  bool get existeUsuario => _usuario != null;

  Stream<Usuario?> get usuarioStream => _usuarioStreamController.stream;

  void cargarUsuario(Usuario user) {
    _usuario = user;
    _usuarioStreamController.add(_usuario);
  }

  void cambiarEdad(int edad) {
    _usuario?.edad = edad;
    _usuarioStreamController.add(_usuario);
  }

  void dispose() {
    _usuarioStreamController.close();
  }
}

final usuarioService = _UsuarioService();
