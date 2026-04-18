import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/course.dart';

final courseProvider =
    StateNotifierProvider<CourseNotifier, List<Course>>((ref) {
  return CourseNotifier();
});

class CourseNotifier extends StateNotifier<List<Course>> {
  CourseNotifier() : super([]) {
    loadCourses();
  }

  void loadCourses() {
    state = [
      Course(
        id: 1,
        title: 'Flutter Básico',
        description: 'Curso introductorio',
        status: 'En progreso',
        progress: 0.7,
      ),
      Course(
        id: 2,
        title: 'Firebase',
        description: 'Curso para aprender Firebase',
        status: 'Pendiente',
        progress: 0.3,
      ),
    ];
  }

  void updateCourseProgress(int id) {
    state = state.map((course) {
      if (course.id == id) {
        return Course(
          id: course.id,
          title: course.title,
          description: course.description,
          status: course.status,
          progress: (course.progress + 0.1).clamp(0.0, 1.0).toDouble(),
        );
      }
      return course;
    }).toList();
  }
}