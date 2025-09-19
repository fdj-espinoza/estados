import 'package:estados/models/usuario.dart';
import 'package:estados/services/usuario_service.dart';
import 'package:flutter/material.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StreamBuilder(
          stream: usuarioService.usuarioStream,
          builder: (BuildContext context, AsyncSnapshot<Usuario?> snapshot) {
            return snapshot.hasData && usuarioService.existeUsuario
                ? Text('Nombre: ${usuarioService.usuario?.nombre}')
                : const Text('Pagina 2');
          },
        ),
      ),
      body: Center(
        child: Column(
          children: [
            MaterialButton(
              onPressed: () {
                final user = Usuario(
                  nombre: 'Fernando',
                  edad: 35,
                  profesiones: ['FullStack Developer', 'DevOps', 'Profesor'],
                );
                usuarioService.cargarUsuario(user);
              },
              color: Colors.blue,
              child: const Text(
                'Establecer Usuario',
                style: TextStyle(color: Colors.white),
              ),
            ),
            MaterialButton(
              onPressed: () {
                usuarioService.cambiarEdad(30);
              },
              color: Colors.blue,
              child: const Text(
                'Cambiar Edad',
                style: TextStyle(color: Colors.white),
              ),
            ),
            MaterialButton(
              onPressed: () {},
              color: Colors.blue,
              child: const Text(
                'Añadir Profesion',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
