import 'package:estados/controllers/usuario_controller.dart';
import 'package:estados/models/usuario.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Pagina1Page extends StatelessWidget {
  const Pagina1Page({super.key});

  @override
  Widget build(BuildContext context) {
    final usuarioCtrl = Get.put(UsuarioController());

    return Scaffold(
      appBar: AppBar(title: const Text('Pagina 1')),
      body: Obx(
        () => usuarioCtrl.existeUsuario.value
            ? InformacionUsuario(usuario: usuarioCtrl.usuario.value!)
            : NoInfoUsuario(),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.accessibility_new),
        //onPressed: () => Navigator.pushNamed(context, 'pagina2'),
        //onPressed: () => Get.to(Pagina2Page()),
        onPressed: () => Get.toNamed(
          'pagina2',
          arguments: {'nombre': 'Fernando', 'edad': 35},
        ),
      ),
    );
  }
}

class NoInfoUsuario extends StatelessWidget {
  const NoInfoUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('No hay usuario seleccionado'));
  }
}

class InformacionUsuario extends StatelessWidget {
  const InformacionUsuario({required this.usuario, super.key});
  final Usuario usuario;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        children: [
          Text(
            'General',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),

          ListTile(title: Text('Nombre ${usuario.nombre}')),
          ListTile(title: Text('Edad ${usuario.edad}')),
          Text(
            'Profesiones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),

          ...usuario.profesiones.map((e) => ListTile(title: Text(e))),
        ],
      ),
    );
  }
}
