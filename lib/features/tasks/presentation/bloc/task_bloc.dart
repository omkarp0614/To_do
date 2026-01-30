import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/task.dart' as task_entity;
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_all_tasks.dart';
import '../../domain/usecases/update_task.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetAllTasks getAllTasks;
  final CreateTask createTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;

  TaskBloc({
    required this.getAllTasks,
    required this.createTask,
    required this.updateTask,
    required this.deleteTask,
  }) : super(TaskInitial()) {
    on<LoadTasksEvent>(_onLoadTasks);
    on<CreateTaskEvent>(_onCreateTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<DeleteTaskEvent>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(LoadTasksEvent event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    final result = await getAllTasks(NoParams());
    result.fold(
      (failure) => emit(TaskError(failure.toString())),
      (tasks) => emit(TaskLoaded(tasks)),
    );
  }

  Future<void> _onCreateTask(CreateTaskEvent event, Emitter<TaskState> emit) async {
    // Get current tasks or empty list if not loaded yet
    final currentTasks = state is TaskLoaded ? (state as TaskLoaded).tasks : <task_entity.Task>[];
    
    emit(TaskLoading());
    
    final result = await createTask(CreateTaskParams(
      title: event.title,
      description: event.description,
    ));
    
    result.fold(
      (failure) => emit(TaskError(failure.toString())),
      (task) {
        final updatedTasks = [task, ...currentTasks];
        emit(TaskLoaded(updatedTasks));
      },
    );
  }

  Future<void> _onUpdateTask(UpdateTaskEvent event, Emitter<TaskState> emit) async {
    if (state is! TaskLoaded) return;
    
    final currentState = state as TaskLoaded;
    emit(TaskLoading());
    
    final result = await updateTask(UpdateTaskParams(task: event.task));
    
    result.fold(
      (failure) => emit(TaskError(failure.toString())),
      (updatedTask) {
        final updatedTasks = currentState.tasks
            .map((task) => task.id == updatedTask.id ? updatedTask : task)
            .toList();
        emit(TaskLoaded(updatedTasks));
      },
    );
  }

  Future<void> _onDeleteTask(DeleteTaskEvent event, Emitter<TaskState> emit) async {
    if (state is! TaskLoaded) return;
    
    final currentState = state as TaskLoaded;
    emit(TaskLoading());
    
    final result = await deleteTask(DeleteTaskParams(id: event.id));
    
    result.fold(
      (failure) => emit(TaskError(failure.toString())),
      (_) {
        final updatedTasks = currentState.tasks
            .where((task) => task.id != event.id)
            .toList();
        emit(TaskLoaded(updatedTasks));
      },
    );
  }
}