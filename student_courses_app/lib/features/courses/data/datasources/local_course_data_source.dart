class LocalCourseDataSource {
  Future<List<Map<String, dynamic>>> getCourses() async {
    return [
      {
        'id': 1,
        'title': 'Flutter Básico',
        'description': 'Curso introductorio de Flutter',
        'status': 'En progreso',
        'progress': 0.6,
      },
      {
        'id': 2,
        'title': 'Firebase',
        'description': 'Integración con Firebase',
        'status': 'Pendiente',
        'progress': 0.2,
      },
    ];
  }
}