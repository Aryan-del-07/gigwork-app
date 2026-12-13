import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/task_entity.dart';
import 'task_list_provider.dart';

enum TaskStatusFilter {
  all,
  incomplete,
  completed;

  String get label => switch (this) {
        TaskStatusFilter.all => 'All',
        TaskStatusFilter.incomplete => 'Incomplete',
        TaskStatusFilter.completed => 'Completed',
      };
}

class TaskFilterState {
  final TaskPriority? priority;
  final TaskStatusFilter status;
  final String searchQuery;

  const TaskFilterState({
    this.priority,
    this.status = TaskStatusFilter.all,
    this.searchQuery = '',
  });

  TaskFilterState copyWith({
    TaskPriority? Function()? priority,
    TaskStatusFilter? status,
    String? searchQuery,
  }) {
    return TaskFilterState(
      priority: priority != null ? priority() : this.priority,
      status: status ?? this.status,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class TaskFilterNotifier extends Notifier<TaskFilterState> {
  @override
  TaskFilterState build() => const TaskFilterState();

  void setPriority(TaskPriority? priority) {
    state = state.copyWith(priority: () => priority);
  }

  void setStatus(TaskStatusFilter status) {
    state = state.copyWith(status: status);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void clearFilters() {
    state = const TaskFilterState();
  }
}

final taskFilterProvider =
    NotifierProvider<TaskFilterNotifier, TaskFilterState>(
  TaskFilterNotifier.new,
);

final filteredSortedTasksProvider = Provider<AsyncValue<List<TaskEntity>>>((ref) {
  final tasksAsync = ref.watch(taskListProvider);
  final filter = ref.watch(taskFilterProvider);

  return tasksAsync.whenData((tasks) {
    final query = filter.searchQuery.trim().toLowerCase();

    final filtered = tasks.where((task) {
      if (filter.priority != null && task.priority != filter.priority) {
        return false;
      }
      if (filter.status == TaskStatusFilter.incomplete && task.isCompleted) {
        return false;
      }
      if (filter.status == TaskStatusFilter.completed && !task.isCompleted) {
        return false;
      }
      if (query.isNotEmpty &&
          !task.title.toLowerCase().contains(query) &&
          !task.description.toLowerCase().contains(query)) {
        return false;
      }
      return true;
    }).toList();

    // Sort earliest to latest due date
    filtered.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return filtered;
  });
});
