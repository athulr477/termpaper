/// Firebase collection names and field key constants
class FirebaseConstants {
  FirebaseConstants._();

  // Collection names
  static const String usersCollection = 'users';
  static const String projectsCollection = 'projects';
  static const String tasksCollection = 'tasks';
  static const String sprintsCollection = 'sprints';
  static const String commentsSubcollection = 'comments';

  // User fields
  static const String fieldId = 'id';
  static const String fieldEmail = 'email';
  static const String fieldName = 'name';
  static const String fieldSurname = 'surname';
  static const String fieldPhotoUrl = 'photoUrl';
  static const String fieldUserType = 'userType';
  static const String fieldScrumRole = 'scrumRole';
  static const String fieldProjectIds = 'projectIds';
  static const String fieldCreatedAt = 'createdAt';
  static const String fieldLastLoginAt = 'lastLoginAt';

  // Project fields
  static const String fieldTitle = 'title';
  static const String fieldDescription = 'description';
  static const String fieldMode = 'mode';
  static const String fieldCreatorId = 'creatorId';
  static const String fieldMembers = 'members';
  static const String fieldCurrentSprintId = 'currentSprintId';
  static const String fieldTaskIds = 'taskIds';
  static const String fieldUpdatedAt = 'updatedAt';

  // Task fields
  static const String fieldProjectId = 'projectId';
  static const String fieldPriority = 'priority';
  static const String fieldStoryPoints = 'storyPoints';
  static const String fieldAssignedToUserId = 'assignedToUserId';
  static const String fieldStatus = 'status';
  static const String fieldInSprint = 'inSprint';
  static const String fieldSprintId = 'sprintId';
  static const String fieldCreatedBy = 'createdBy';

  // Sprint fields
  static const String fieldStartDate = 'startDate';
  static const String fieldEndDate = 'endDate';

  // Comment fields
  static const String fieldTaskId = 'taskId';
  static const String fieldUserId = 'userId';
  static const String fieldUserName = 'userName';
  static const String fieldUserPhotoUrl = 'userPhotoUrl';
  static const String fieldText = 'text';

  // Member fields
  static const String fieldRole = 'role';
  static const String fieldJoinedAt = 'joinedAt';

  // User types
  static const String userTypeNormal = 'normal';
  static const String userTypeScrumTeam = 'scrum_team';

  // Scrum roles
  static const String roleScrumMaster = 'scrum_master';
  static const String roleProductOwner = 'product_owner';
  static const String roleDeveloper = 'developer';

  // Project modes
  static const String modePersonal = 'personal';
  static const String modeWork = 'work';

  // Task statuses
  static const String statusToDo = 'to_do';
  static const String statusInProgress = 'in_progress';
  static const String statusDone = 'done';

  // Task priorities
  static const String priorityHigh = 'high';
  static const String priorityMedium = 'medium';
  static const String priorityLow = 'low';

  // Sprint statuses
  static const String sprintActive = 'active';
  static const String sprintCompleted = 'completed';
  static const String sprintCancelled = 'cancelled';

}
