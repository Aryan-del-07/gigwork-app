import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/error/failures.dart';
import '../models/task_model.dart';

class FirestoreTaskDataSource {
  final FirebaseFirestore _firestore;

  FirestoreTaskDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _tasksRef(String userId) {
    return _firestore.collection('users').doc(userId).collection('tasks');
  }

  Future<List<TaskModel>> getTasks(String userId) async {
    try {
      final snapshot = await _tasksRef(userId).get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return TaskModel.fromJson(data);
      }).toList();
    } catch (e) {
      throw TaskFailure('Failed to load tasks: $e');
    }
  }

  Future<void> createTask(String userId, TaskModel task) async {
    try {
      await _tasksRef(userId).doc(task.id).set(task.toJson());
    } catch (e) {
      throw TaskFailure('Failed to create task: $e');
    }
  }

  Future<void> updateTask(String userId, TaskModel task) async {
    try {
      await _tasksRef(userId).doc(task.id).set(task.toJson(), SetOptions(merge: true));
    } catch (e) {
      throw TaskFailure('Failed to update task: $e');
    }
  }

  Future<void> deleteTask(String userId, String taskId) async {
    try {
      await _tasksRef(userId).doc(taskId).delete();
    } catch (e) {
      throw TaskFailure('Failed to delete task: $e');
    }
  }
}
