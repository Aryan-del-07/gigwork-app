import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/firestore_task_datasource.dart';
import '../models/task_model.dart';

class FirestoreTaskRepositoryImpl implements TaskRepository {
  final FirestoreTaskDataSource _dataSource;

  FirestoreTaskRepositoryImpl(this._dataSource);

  @override
  Future<List<TaskEntity>> getTasks(String userId) {
    return _dataSource.getTasks(userId);
  }

  @override
  Future<void> createTask(String userId, TaskEntity task) {
    return _dataSource.createTask(userId, TaskModel.fromEntity(task));
  }

  @override
  Future<void> updateTask(String userId, TaskEntity task) {
    return _dataSource.updateTask(userId, TaskModel.fromEntity(task));
  }

  @override
  Future<void> deleteTask(String userId, String taskId) {
    return _dataSource.deleteTask(userId, taskId);
  }
}
