import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart' as task_entity;
import '../repositories/task_repository.dart';

class CreateTask implements UseCase<task_entity.Task, CreateTaskParams> {
  final TaskRepository repository;

  CreateTask(this.repository);

  @override
  Future<Either<Failure, task_entity.Task>> call(CreateTaskParams params) async {
    final task = task_entity.Task(
      title: params.title,
      description: params.description,
      createdAt: DateTime.now(),
    );
    return await repository.createTask(task);
  }
}

class CreateTaskParams extends Equatable {
  final String title;
  final String description;

  const CreateTaskParams({
    required this.title,
    required this.description,
  });

  @override
  List<Object> get props => [title, description];
}