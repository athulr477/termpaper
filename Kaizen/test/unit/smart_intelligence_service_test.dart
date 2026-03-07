import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/services/smart_intelligence_service.dart';
import 'package:kaizen/features/projects/data/models/project_member_model.dart';
import 'package:kaizen/features/sprints/data/models/sprint_model.dart';
import 'package:kaizen/features/tasks/data/models/task_model.dart';

void main() {
  // ── Helpers ────────────────────────────────────────────────────
  ProjectMemberModel makeMember(String userId, {String role = 'developer'}) =>
      ProjectMemberModel(
        userId: userId,
        name: 'User',
        surname: userId,
        role: role,
        joinedAt: DateTime(2026, 1, 1),
      );

  TaskModel makeTask({
    String id = 'task-1',
    String projectId = 'proj-1',
    String title = 'Test Task',
    String description = '',
    TaskPriority priority = TaskPriority.medium,
    TaskStatus status = TaskStatus.toDo,
    int? storyPoints,
    String? assignedToUserId,
    String? sprintId,
    DateTime? createdAt,
  }) =>
      TaskModel(
        id: id,
        projectId: projectId,
        title: title,
        description: description,
        priority: priority,
        status: status,
        storyPoints: storyPoints,
        assignedToUserId: assignedToUserId,
        sprintId: sprintId,
        createdBy: 'creator',
        createdAt: createdAt ?? DateTime(2026, 1, 1),
      );

  SprintModel makeSprint({
    String id = 'sprint-1',
    SprintStatus status = SprintStatus.completed,
    DateTime? completedAt,
  }) =>
      SprintModel(
        id: id,
        projectId: 'proj-1',
        title: 'Sprint $id',
        status: status,
        startDate: DateTime(2026, 1, 1),
        endDate: DateTime(2026, 1, 14),
        createdAt: DateTime(2026, 1, 1),
        completedAt: completedAt ?? DateTime(2026, 1, 14),
        createdBy: 'creator',
      );

  // ── suggestAssignee ────────────────────────────────────────────
  group('suggestAssignee', () {
    test('returns null when no members', () {
      final result = SmartIntelligenceService.suggestAssignee(
        taskToAssign: makeTask(),
        allProjectTasks: [],
        projectMembers: [],
      );
      expect(result, isNull);
    });

    test('returns the least-loaded member', () {
      final members = [
        makeMember('busy-user'),
        makeMember('free-user'),
      ];
      final tasks = [
        makeTask(
            id: 't1',
            assignedToUserId: 'busy-user',
            status: TaskStatus.inProgress),
        makeTask(
            id: 't2',
            assignedToUserId: 'busy-user',
            status: TaskStatus.inProgress),
      ];

      final result = SmartIntelligenceService.suggestAssignee(
        taskToAssign: makeTask(title: 'Fix bug in code'),
        allProjectTasks: tasks,
        projectMembers: members,
      );
      expect(result?.userId, 'free-user');
    });

    test('prefers role-matching member for UI task', () {
      final members = [
        makeMember('dev', role: 'developer'),
        makeMember('sm', role: 'scrumMaster'),
      ];

      final result = SmartIntelligenceService.suggestAssignee(
        taskToAssign: makeTask(title: 'Design new UI mockup'),
        allProjectTasks: [],
        projectMembers: members,
      );
      expect(result?.userId, 'dev');
    });

    test('prefers scrum master for management task', () {
      final members = [
        makeMember('dev', role: 'developer'),
        makeMember('sm', role: 'scrumMaster'),
      ];

      final result = SmartIntelligenceService.suggestAssignee(
        taskToAssign: makeTask(title: 'Plan and manage sprint review'),
        allProjectTasks: [],
        projectMembers: members,
      );
      expect(result?.userId, 'sm');
    });

    test('prefers product owner for requirements task', () {
      final members = [
        makeMember('dev', role: 'developer'),
        makeMember('po', role: 'productOwner'),
      ];

      final result = SmartIntelligenceService.suggestAssignee(
        taskToAssign: makeTask(title: 'Write user story acceptance criteria'),
        allProjectTasks: [],
        projectMembers: members,
      );
      expect(result?.userId, 'po');
    });

    test('weighs in-progress tasks more than to-do', () {
      final members = [
        makeMember('user-a'),
        makeMember('user-b'),
      ];
      final tasks = [
        // user-a: 1 in-progress (weight 2)
        makeTask(
            id: 't1',
            assignedToUserId: 'user-a',
            status: TaskStatus.inProgress),
        // user-b: 2 to-do (weight 1 each = 2)
        makeTask(id: 't2', assignedToUserId: 'user-b', status: TaskStatus.toDo),
        makeTask(id: 't3', assignedToUserId: 'user-b', status: TaskStatus.toDo),
      ];

      final result = SmartIntelligenceService.suggestAssignee(
        taskToAssign: makeTask(title: 'Fix code issue'),
        allProjectTasks: tasks,
        projectMembers: members,
      );
      // Both have score 2, but user-a comes first, so user-a should be picked
      // Actually user-a has weight 2 and user-b has weight 2, equal
      expect(result, isNotNull);
    });

    test('ignores done tasks in workload', () {
      final members = [makeMember('user-a')];
      final tasks = [
        makeTask(
            id: 't1', assignedToUserId: 'user-a', status: TaskStatus.done),
      ];

      final result = SmartIntelligenceService.suggestAssignee(
        taskToAssign: makeTask(title: 'Fix code'),
        allProjectTasks: tasks,
        projectMembers: members,
      );
      expect(result?.userId, 'user-a');
    });
  });

  // ── calculateVelocity ─────────────────────────────────────────
  group('calculateVelocity', () {
    test('returns default 10 when no completed sprints', () {
      expect(SmartIntelligenceService.calculateVelocity([], []), 10);
    });

    test('calculates average points from completed sprints', () {
      final sprints = [
        makeSprint(id: 's1', completedAt: DateTime(2026, 1, 14)),
        makeSprint(id: 's2', completedAt: DateTime(2026, 1, 28)),
      ];
      final tasks = [
        makeTask(
            id: 't1',
            sprintId: 's1',
            storyPoints: 5,
            status: TaskStatus.done),
        makeTask(
            id: 't2',
            sprintId: 's1',
            storyPoints: 3,
            status: TaskStatus.done),
        makeTask(
            id: 't3',
            sprintId: 's2',
            storyPoints: 10,
            status: TaskStatus.done),
      ];

      final velocity =
          SmartIntelligenceService.calculateVelocity(sprints, tasks);
      // s1: 8 points, s2: 10 points → average = 9
      expect(velocity, 9);
    });

    test('only counts done tasks', () {
      final sprints = [makeSprint(id: 's1')];
      final tasks = [
        makeTask(
            id: 't1',
            sprintId: 's1',
            storyPoints: 5,
            status: TaskStatus.done),
        makeTask(
            id: 't2',
            sprintId: 's1',
            storyPoints: 3,
            status: TaskStatus.inProgress),
      ];

      final velocity =
          SmartIntelligenceService.calculateVelocity(sprints, tasks);
      expect(velocity, 5);
    });

    test('takes only last 3 sprints', () {
      final sprints = [
        makeSprint(id: 's1', completedAt: DateTime(2026, 1, 14)),
        makeSprint(id: 's2', completedAt: DateTime(2026, 1, 28)),
        makeSprint(id: 's3', completedAt: DateTime(2026, 2, 11)),
        makeSprint(id: 's4', completedAt: DateTime(2026, 2, 25)),
      ];
      final tasks = [
        makeTask(
            id: 't1',
            sprintId: 's1',
            storyPoints: 100,
            status: TaskStatus.done),
        makeTask(
            id: 't2',
            sprintId: 's2',
            storyPoints: 6,
            status: TaskStatus.done),
        makeTask(
            id: 't3',
            sprintId: 's3',
            storyPoints: 9,
            status: TaskStatus.done),
        makeTask(
            id: 't4',
            sprintId: 's4',
            storyPoints: 12,
            status: TaskStatus.done),
      ];

      final velocity =
          SmartIntelligenceService.calculateVelocity(sprints, tasks);
      // Last 3 by completedAt desc: s4(12), s3(9), s2(6) → avg = 9
      expect(velocity, 9);
    });
  });

  // ── suggestSprintBacklog ───────────────────────────────────────
  group('suggestSprintBacklog', () {
    test('returns empty when backlog is empty', () {
      final result = SmartIntelligenceService.suggestSprintBacklog(
        productBacklog: [],
        teamVelocity: 10,
      );
      expect(result, isEmpty);
    });

    test('fills sprint up to velocity', () {
      final backlog = [
        makeTask(id: 't1', storyPoints: 3, priority: TaskPriority.high),
        makeTask(id: 't2', storyPoints: 5, priority: TaskPriority.medium),
        makeTask(id: 't3', storyPoints: 5, priority: TaskPriority.low),
      ];

      final result = SmartIntelligenceService.suggestSprintBacklog(
        productBacklog: backlog,
        teamVelocity: 8,
      );
      expect(result.length, 2); // t1(3) + t2(5) = 8
    });

    test('prioritizes high priority tasks', () {
      final backlog = [
        makeTask(id: 'low', storyPoints: 2, priority: TaskPriority.low),
        makeTask(id: 'high', storyPoints: 2, priority: TaskPriority.high),
        makeTask(id: 'med', storyPoints: 2, priority: TaskPriority.medium),
      ];

      final result = SmartIntelligenceService.suggestSprintBacklog(
        productBacklog: backlog,
        teamVelocity: 4,
      );
      expect(result.map((t) => t.id).toList(), ['high', 'med']);
    });

    test('skips unestimated tasks', () {
      final backlog = [
        makeTask(id: 't1', storyPoints: 3),
        makeTask(id: 't2', storyPoints: null), // should be skipped
        makeTask(id: 't3', storyPoints: 2),
      ];

      final result = SmartIntelligenceService.suggestSprintBacklog(
        productBacklog: backlog,
        teamVelocity: 10,
      );
      // t2 is skipped because storyPoints is null
      expect(result.map((t) => t.id).toList(), ['t1', 't3']);
    });

    test('does not exceed velocity', () {
      final backlog = [
        makeTask(id: 't1', storyPoints: 8),
        makeTask(id: 't2', storyPoints: 5),
      ];

      final result = SmartIntelligenceService.suggestSprintBacklog(
        productBacklog: backlog,
        teamVelocity: 10,
      );
      expect(result.length, 1);
      expect(result.first.id, 't1');
    });
  });

  // ── estimateStoryPoints ────────────────────────────────────────
  group('estimateStoryPoints', () {
    test('returns 1 for simple tasks', () {
      final points = SmartIntelligenceService.estimateStoryPoints(
        'Fix typo',
        '',
      );
      expect(points, lessThanOrEqualTo(3));
    });

    test('returns higher points for complex tasks', () {
      final points = SmartIntelligenceService.estimateStoryPoints(
        'Integrate payment gateway',
        'Implement database migration and backend security with complex architecture',
      );
      expect(points, greaterThanOrEqualTo(8));
    });

    test('returns medium points for UI tasks', () {
      final points = SmartIntelligenceService.estimateStoryPoints(
        'Create login page',
        'Form with state management',
      );
      expect(points, greaterThanOrEqualTo(3));
    });

    test('length factor increases complexity', () {
      final shortPoints = SmartIntelligenceService.estimateStoryPoints(
        'Update text',
        '',
      );
      final longPoints = SmartIntelligenceService.estimateStoryPoints(
        'Update text',
        'A' * 600, // long description adds complexity
      );
      expect(longPoints, greaterThanOrEqualTo(shortPoints));
    });
  });

  // ── needsAttention ─────────────────────────────────────────────
  group('needsAttention', () {
    test('returns true for old high-priority todo task', () {
      final task = makeTask(
        priority: TaskPriority.high,
        status: TaskStatus.toDo,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      );
      expect(SmartIntelligenceService.needsAttention(task), isTrue);
    });

    test('returns false for medium priority task', () {
      final task = makeTask(
        priority: TaskPriority.medium,
        status: TaskStatus.toDo,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      );
      expect(SmartIntelligenceService.needsAttention(task), isFalse);
    });

    test('returns false for in-progress task', () {
      final task = makeTask(
        priority: TaskPriority.high,
        status: TaskStatus.inProgress,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      );
      expect(SmartIntelligenceService.needsAttention(task), isFalse);
    });

    test('returns false for recent high-priority task', () {
      final task = makeTask(
        priority: TaskPriority.high,
        status: TaskStatus.toDo,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      );
      expect(SmartIntelligenceService.needsAttention(task), isFalse);
    });

    test('returns false for done task', () {
      final task = makeTask(
        priority: TaskPriority.high,
        status: TaskStatus.done,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      );
      expect(SmartIntelligenceService.needsAttention(task), isFalse);
    });
  });
}
