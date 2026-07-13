import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/publicacion.dart';
import '../providers/publicacion_provider.dart';
import 'publicacion_form_screen.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Publicacion? _result;
  bool _hasSearched = false;

  void _search() async {
    final text = _searchController.text;
    if (text.isEmpty) return;

    final id = int.tryParse(text);
    if (id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Por favor ingresa un ID válido (número)')),
      );
      return;
    }

    final provider = context.read<PublicacionProvider>();
    final result = await provider.getPublicacionById(id);
    
    setState(() {
      _result = result;
      _hasSearched = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buscar Publicación'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      labelText: 'ID de la Publicación',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _search,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Icon(Icons.search),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            if (_hasSearched) ...[
              if (_result != null)
                Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text(
                      _result!.titulo,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4),
                        Text(
                          'Autor: ${context.read<PublicacionProvider>().getAutorNombre(_result!.autorId)}',
                          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey[700]),
                        ),
                        SizedBox(height: 4),
                        Text(_result!.contenido),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.edit, color: Colors.blue),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PublicacionFormScreen(publicacion: _result),
                          ),
                        );
                      },
                    ),
                  ),
                )
              else
                Center(child: Text('No se encontró ninguna publicación con ese ID.')),
            ]
          ],
        ),
      ),
    );
  }
}
