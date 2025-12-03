class Estudiante {
  String? id; 
  String nombre;
  String apellido;
  String carrera;
  int semestre;

  Estudiante({
    this.id,
    required this.nombre,
    required this.apellido,
    required this.carrera,
    required this.semestre,
  });

 
  factory Estudiante.fromJson(Map<String, dynamic> json) {
    return Estudiante(
      id: json['_id'], 
      nombre: json['nombre'],
      apellido: json['apellido'],
      carrera: json['carrera'],
      semestre: json['semestre'],
    );
  }

 
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'apellido': apellido,
      'carrera': carrera,
      'semestre': semestre,
    };
  }
}