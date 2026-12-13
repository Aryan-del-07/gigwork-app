import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/datasources/firestore_task_datasource.dart';
import '../../data/repositories/firestore_task_repository_impl.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';

final firestoreTaskDataSourceProvider = Provider<FirestoreTaskDataSource>((ref) {
  return FirestoreTaskDataSource();
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return FirestoreTaskRepositoryImpl(ref.watch(firestoreTaskDataSourceProvider));
});

class TaskListNotifier extends AsyncNotifier<List<TaskEntity>> {
  static const _uuid = Uuid();

  @override
  Future<List<TaskEntity>> build() async {
    final user = ref.watch(authStateProvider).valueOrNull;
    if (user == null) return [];
    return ref.read(taskRepositoryProvider).getTasks(user.uid);
  }

  String get _userId {
    final user = ref.read(authStateProvider).valueOrNull;
    if (user == null) {
      throw StateError('No authenticated user');
    }
    return user.uid;
  }

  Future<void> addTask({
    required String title,
    required String description,
    required DateTime dueDate,
    required TaskPriority priority,
  }) async {
    final newTask = TaskEntity(
      id: _uuid.v4(),
      title: title.trim(),
      description: description.trim(),
      dueDate: dueDate,
      priority: priority,
    );
    await ref.read(taskRepositoryProvider).createTask(_userId, newTask);
    final current = state.valueOrNull ?? [];
    state = AsyncData([...current, newTask]);
  }

  Future<void> updateTask(TaskEntity updated) async {
    await ref.read(taskRepositoryProvider).updateTask(_userId, updated);
    final current = state.valueOrNull ?? [];
    state = AsyncData([
      for (final task in current)
        if (task.id == updated.id) updated else task,
    ]);
  }

  Future<void> toggleComplete(TaskEntity task) async {
    await updateTask(task.copyWith(isCompleted: !task.isCompleted));
  }

  Future<void> deleteTask(String taskId) async {
    await ref.read(taskRepositoryProvider).deleteTask(_userId, taskId);
    final current = state.valueOrNull ?? [];
    state = AsyncData(current.where((t) => t.id != taskId).toList());
  }
}

final taskListProvider =
    AsyncNotifierProvider<TaskListNotifier, List<TaskEntity>>(
  TaskListNotifier.new,
);
