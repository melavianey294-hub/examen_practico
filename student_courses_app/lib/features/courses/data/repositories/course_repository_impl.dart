import '../../domain/entities/course.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/local_course_data_source.dart';
import '../models/course_model.dart';

class CourseRepositoryImpl implements CourseRepository {
  final LocalCourseDataSource localDataSource;

  CourseRepositoryImpl(this.localDataSource);

  @override
  Future<List<Course>> getCourses() async {
    final result = await localDataSource.getCourses();
    return result.map((e) => CourseModel.fromMap(e)).toList();
  }

  @override
  Future<Course> getCourseById(int id) async {
    final courses = await getCourses();
    return courses.firstWhere((course) => course.id == id);
  }

  @override
  Future<void> updateProgress(int id, double progress) async {
    // Simulación de actualización
  }
}