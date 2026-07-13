import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/publicacion.dart';
import '../providers/publicacion_provider.dart';

class PublicacionFormScreen extends StatefulWidget {
  final Publicacion? publicacion;

  PublicacionFormScreen({this.publicacion});

  @override
  _PublicacionFormScreenState createState() => _PublicacionFormScreenState();
}

class _PublicacionFormScreenState extends State<PublicacionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _titulo;
  late String _contenido;
  late int _autorId;

  @override
  void initState() {
    super.initState();
    if (widget.publicacion != null) {
      _titulo = widget.publicacion!.titulo;
      _contenido = widget.publicacion!.contenido;
      _autorId = widget.publicacion!.autorId;
    } else {
      _titulo = '';
      _contenido = '';
      _autorId = 1; // Default author
    }
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final nuevaPublicacion = Publicacion(
        publicacionId: widget.publicacion?.publicacionId,
        titulo: _titulo,
        contenido: _contenido,
        autorId: _autorId,
      );

      final provider = context.read<PublicacionProvider>();
      bool success;

      if (widget.publicacion == null) {
        success = await provider.createPublicacion(nuevaPublicacion);
      } else {
        success = await provider.updatePublicacion(
          widget.publicacion!.publicacionId!,
          nuevaPublicacion,
        );
      }

      if (success) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Guardado exitosamente')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.publicacion != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Publicación' : 'Crear Publicación'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _titulo,
                decoration: InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un título';
                  }
                  return null;
                },
                onSaved: (value) => _titulo = value!,
              ),
              SizedBox(height: 16),
              TextFormField(
                initialValue: _contenido,
                decoration: InputDecoration(
                  labelText: 'Contenido',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa el contenido';
                  }
                  return null;
                },
                onSaved: (value) => _contenido = value!,
              ),
              SizedBox(height: 16),
              TextFormField(
                initialValue: _autorId.toString(),
                decoration: InputDecoration(
                  labelText: 'ID del Autor',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa el ID del autor';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Por favor ingresa un número válido';
                  }
                  return null;
                },
                onSaved: (value) => _autorId = int.parse(value!),
              ),
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  child: Text('Guardar', style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
