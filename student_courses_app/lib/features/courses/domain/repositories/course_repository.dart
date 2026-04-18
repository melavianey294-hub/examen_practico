import '../entities/course.dart';

abstract class CourseRepository {
  Future<List<Course>> getCourses();
  Future<Course> getCourseById(int id);
  Future<void> updateProgress(int id, double progress);
}