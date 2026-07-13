class Publicacion {
  final int? publicacionId;
  final String titulo;
  final String contenido;
  final int autorId;
  final String? fechaCreacion;

  Publicacion({
    this.publicacionId,
    required this.titulo,
    required this.contenido,
    required this.autorId,
    this.fechaCreacion,
  });

  factory Publicacion.fromJson(Map<String, dynamic> json) {
    int? parseToInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is String) return int.tryParse(value);
      return null;
    }

    return Publicacion(
      publicacionId: parseToInt(json['publicacion_id']),
      titulo: json['titulo']?.toString() ?? '',
      contenido: json['contenido']?.toString() ?? '',
      autorId: parseToInt(json['autor_id']) ?? 1,
      fechaCreacion: json['fecha_creacion']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (publicacionId != null) 'publicacion_id': publicacionId,
      'titulo': titulo,
      'contenido': contenido,
      'autor_id': autorId,
      if (fechaCreacion != null) 'fecha_creacion': fechaCreacion,
    };
  }
}
