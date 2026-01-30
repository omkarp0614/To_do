import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart' as task_entity;
import '../repositories/task_repository.dart';

class UpdateTask implements UseCase<task_entity.Task, UpdateTaskParams> {
  final TaskRepository repository;

  UpdateTask(this.repository);

  @override
  Future<Either<Failure, task_entity.Task>> call(UpdateTaskParams params) async {
    final updatedTask = params.task.copyWith(
      updatedAt: DateTime.now(),
    );
    return await repository.updateTask(updatedTask);
  }
}

class UpdateTaskParams extends Equatable {
  final task_entity.Task task;

  const UpdateTaskParams({required this.task});

  @override
  List<Object> get props => [task];
}