import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:gig_work/features/tasks/domain/entities/task_entity.dart';
import 'package:gig_work/features/tasks/presentation/providers/task_filter_provider.dart';
import 'package:gig_work/features/tasks/presentation/providers/task_list_provider.dart';
import 'package:gig_work/main.dart';

class _FakeTaskListNotifier extends TaskListNotifier {
  final List<TaskEntity> initialTasks;
  _FakeTaskListNotifier(this.initialTasks);

  @override
  Future<List<TaskEntity>> build() async => initialTasks;
}

void main() {
  testWidgets('App starts on OnboardingScreen, navigates to Login, and logs in',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: GigWorkApp()));
    await tester.pumpAndSettle();

    expect(find.text('Get things done.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_forward_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back!'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'worker@gig.com',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      '123456',
    );
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('My tasks'), findsOneWidget);
  });

  test('filteredSortedTasksProvider sorts earliest-to-latest and filters',
      () async {
    final now = DateTime(2026, 12, 13);
    final tasks = [
      TaskEntity(
        id: '1',
        title: 'Later high task',
        description: '',
        dueDate: now.add(const Duration(days: 3)),
        priority: TaskPriority.high,
      ),
      TaskEntity(
        id: '2',
        title: 'Earlier high completed',
        description: '',
        dueDate: now.add(const Duration(days: 1)),
        priority: TaskPriority.high,
        isCompleted: true,
      ),
      TaskEntity(
        id: '3',
        title: 'Earliest low task',
        description: '',
        dueDate: now,
        priority: TaskPriority.low,
      ),
    ];

    final container = ProviderContainer(
      overrides: [
        taskListProvider.overrideWith(() => _FakeTaskListNotifier(tasks)),
      ],
    );
    addTearDown(container.dispose);

    await container.read(taskListProvider.future);

    // Default: all tasks, sorted earliest to latest
    final allSorted = container.read(filteredSortedTasksProvider).value!;
    expect(allSorted.map((t) => t.id).toList(), ['3', '2', '1']);

    // Filter by high priority + incomplete
    container
        .read(taskFilterProvider.notifier)
        .setPriority(TaskPriority.high);
    container
        .read(taskFilterProvider.notifier)
        .setStatus(TaskStatusFilter.incomplete);

    final filtered = container.read(filteredSortedTasksProvider).value!;
    expect(filtered.map((t) => t.id).toList(), ['1']);
  });
}
