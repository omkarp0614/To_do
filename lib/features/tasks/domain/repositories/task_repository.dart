import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/task.dart' as task_entity;

abstract class TaskRepository {
  Future<Either<Failure, List<task_entity.Task>>> getAllTasks();
  Future<Either<Failure, task_entity.Task>> getTaskById(int id);
  Future<Either<Failure, task_entity.Task>> createTask(task_entity.Task task);
  Future<Either<Failure, task_entity.Task>> updateTask(task_entity.Task task);
  Future<Either<Failure, void>> deleteTask(int id);
}