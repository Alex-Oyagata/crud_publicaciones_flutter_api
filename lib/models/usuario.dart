class Usuario {
  final int usuarioId;
  final String nombreUsuario;
  final String email;

  Usuario({
    required this.usuarioId,
    required this.nombreUsuario,
    required this.email,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    int? parseToInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is String) return int.tryParse(value);
      return null;
    }

    return Usuario(
      usuarioId: parseToInt(json['usuario_id']) ?? 0,
      nombreUsuario: json['nombre_usuario']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
    );
  }
}
