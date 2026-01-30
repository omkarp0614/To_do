import 'package:sqflite/sqflite.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getAllTasks();
  Future<TaskModel> getTaskById(int id);
  Future<TaskModel> createTask(TaskModel task);
  Future<TaskModel> updateTask(TaskModel task);
  Future<void> deleteTask(int id);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final Database database;

  TaskLocalDataSourceImpl({required this.database});

  @override
  Future<List<TaskModel>> getAllTasks() async {
    final maps = await database.query('tasks', orderBy: 'createdAt DESC');
    return List.generate(maps.length, (i) => TaskModel.fromJson(maps[i]));
  }

  @override
  Future<TaskModel> getTaskById(int id) async {
    final maps = await database.query(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isNotEmpty) {
      return TaskModel.fromJson(maps.first);
    } else {
      throw Exception('Task not found');
    }
  }

  @override
  Future<TaskModel> createTask(TaskModel task) async {
    final id = await database.insert('tasks', task.toJson());
    return task.copyWith(id: id);
  }

  @override
  Future<TaskModel> updateTask(TaskModel task) async {
    await database.update(
      'tasks',
      task.toJson(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
    return task;
  }

  @override
  Future<void> deleteTask(int id) async {
    await database.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}