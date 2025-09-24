import 'package:estados/models/usuario.dart';
import 'package:get/get.dart';

class UsuarioController extends GetxController {
  var existeUsuario = false.obs;
  var usuario = (null as Usuario?).obs;

  get profesionesCount => usuario.value?.profesiones.length ?? 0;

  void cargarUsuario(Usuario user) {
    existeUsuario.value = true;
    usuario.value = user;
  }

  void cambiarEdad(int edad) {
    usuario.update((val) {
      val?.edad = edad;
    });
  }

  void agregarProfesion(String profesion) {
    usuario.update((val) {
      val?.profesiones = [...val.profesiones, profesion];
    });
  }
}
