import '../../features/projects/data/models/project_member_model.dart';
import '../../features/sprints/data/models/sprint_model.dart';
import '../../features/tasks/data/models/task_model.dart';

/// Local Smart Intelligence System
///
/// Uses heuristics, statistics, and text parsing to provide smart
/// suggestions without needing external APIs.
class SmartIntelligenceService {
  SmartIntelligenceService._();

  // ─── Feature 1: Smart Workload Balancer ────────────────────────

  /// Suggests the best assignee for a task based on current workload and role match.
  static ProjectMemberModel? suggestAssignee({
    required TaskModel taskToAssign,
    required List<TaskModel> allProjectTasks,
    required List<ProjectMemberModel> projectMembers,
  }) {
    if (projectMembers.isEmpty) return null;

    // 1. Calculate current "In Progress" workload for everyone
    final workloadMap = <String, int>{};
    for (final member in projectMembers) {
      workloadMap[member.userId] = 0;
    }

    final activeTasks =
        allProjectTasks.where((t) => t.status != TaskStatus.done);

    for (final task in activeTasks) {
      if (task.assignedToUserId != null &&
          workloadMap.containsKey(task.assignedToUserId)) {
        // Weight: In Progress = 2, To Do = 1
        final weight = task.status == TaskStatus.inProgress ? 2 : 1;
        workloadMap[task.assignedToUserId!] =
            (workloadMap[task.assignedToUserId!] ?? 0) + weight;
      }
    }

    // 2. Determine ideal role from task description keywords
    String idealRole;
    final text = '${taskToAssign.title} ${taskToAssign.description}'.toLowerCase();

    if (text.contains('design') ||
        text.contains('ui') ||
        text.contains('ux') ||
        text.contains('mockup') ||
        text.contains('code') ||
        text.contains('refactor') ||
        text.contains('fix')) {
      idealRole = 'developer';
    } else if (text.contains('manage') ||
        text.contains('plan') ||
        text.contains('review') ||
        text.contains('blocker')) {
      idealRole = 'scrumMaster';
    } else if (text.contains('requirement') ||
        text.contains('user story') ||
        text.contains('acceptance')) {
      idealRole = 'productOwner';
    } else {
      idealRole = 'developer'; // Default for most tasks
    }

    // 3. Score members (Lower score is better)
    ProjectMemberModel? bestMember;
    double bestScore = double.infinity;

    for (final member in projectMembers) {
      double score = workloadMap[member.userId]?.toDouble() ?? 0.0;

      // Penalty if role doesn't match ideal role
      if (member.role != idealRole) {
        score += 5.0; // Significant penalty
      }

      // Small random tie-breaker factor if scores are identical
      if (score < bestScore) {
        bestScore = score;
        bestMember = member;
      }
    }

    return bestMember;
  }

  // ─── Feature 2: Historical Velocity Planner ────────────────────

  /// Calculates team velocity (average completed points per sprint)
  static int calculateVelocity(
      List<SprintModel> completedSprints, List<TaskModel> allTasks) {
    if (completedSprints.isEmpty) return 10; // Default baseline

    // Sort descending by completion date, take last 3
    final sortedSprints = List<SprintModel>.from(completedSprints)
      ..sort((a, b) => b.completedAt?.compareTo(a.completedAt ?? DateTime.now()) ?? 0);
    
    final recentSprints = sortedSprints.take(3).toList();

    int totalPoints = 0;
    int sprintsWithPoints = 0;

    for (final sprint in recentSprints) {
      final sprintTasks =
          allTasks.where((t) => t.sprintId == sprint.id && t.status == TaskStatus.done);
      
      int sprintPoints = 0;
      for (final t in sprintTasks) {
        sprintPoints += t.storyPoints ?? 0;
      }

      if (sprintPoints > 0) {
        totalPoints += sprintPoints;
        sprintsWithPoints++;
      }
    }

    if (sprintsWithPoints == 0) return 10;
    return (totalPoints / sprintsWithPoints).round();
  }

  /// Suggests tasks to include in the next sprint based on historical velocity
  static List<TaskModel> suggestSprintBacklog({
    required List<TaskModel> productBacklog,
    required int teamVelocity,
  }) {
    // Sort backlog by priority (High -> Medium -> Low), then creation date
    final sortedBacklog = List<TaskModel>.from(productBacklog)
      ..sort((a, b) {
        // Priority logic: high = 0, medium = 1, low = 2
        int p(TaskPriority p) => p == TaskPriority.high
            ? 0
            : p == TaskPriority.medium
                ? 1
                : 2;
        final pCompare = p(a.priority).compareTo(p(b.priority));
        if (pCompare != 0) return pCompare;
        return a.createdAt.compareTo(b.createdAt);
      });

    final suggestedTasks = <TaskModel>[];
    int currentPoints = 0;

    for (final task in sortedBacklog) {
      final points = task.storyPoints ?? 0;
      
      // We skip unestimated tasks for auto-planning
      if (task.storyPoints == null) continue;

      if (currentPoints + points <= teamVelocity) {
        suggestedTasks.add(task);
        currentPoints += points;
      } else {
        // Trying to pack tightly: if this task is too big, see if the next, smaller one fits
        continue;
      }
    }

    return suggestedTasks;
  }

  // ─── Feature 3: Keyword Story Point Estimator ──────────────────

  /// Analyzes text and suggests a Fibonacci story point complexity
  static int estimateStoryPoints(String title, String description) {
    final text = '$title $description'.toLowerCase();
    
    // Scoring weights
    int score = 0;

    // High complexity keywords (+5)
    final highWords = ['auth', 'database', 'payment', 'architecture', 'integrate', 'complex', 'security', 'migration', 'backend', 'api design'];
    // Medium complexity keywords (+3)
    final mediumWords = ['create', 'page', 'screen', 'form', 'api', 'endpoint', 'component', 'refactor', 'state', 'model'];
    // Low complexity keywords (+1)
    final lowWords = ['update', 'fix', 'text', 'color', 'change', 'typography', 'button', 'typo', 'padding', 'margin'];

    for (final word in highWords) {
      if (text.contains(word)) score += 5;
    }
    for (final word in mediumWords) {
      if (text.contains(word)) score += 3;
    }
    for (final word in lowWords) {
      if (text.contains(word)) score += 1;
    }

    // Length factor: longer descriptions usually mean more hidden complexity
    // +1 point per 200 characters
    score += (text.length / 200).floor();

    // Mapping score to Fibonacci sequence
    if (score <= 1) return 1;
    if (score <= 3) return 2;
    if (score <= 6) return 3;
    if (score <= 10) return 5;
    if (score <= 15) return 8;
    return 13; // Max suggestion
  }

  // ─── Feature 4: Smart Contextual Filtering Logic ──────────────────

  /// Checks if a task "Needs Attention" (High priority, ToDo, old)
  static bool needsAttention(TaskModel task) {
    if (task.priority != TaskPriority.high) return false;
    if (task.status != TaskStatus.toDo) return false;
    
    // Created more than 3 days ago
    final age = DateTime.now().difference(task.createdAt).inDays;
    return age >= 3;
  }
}
