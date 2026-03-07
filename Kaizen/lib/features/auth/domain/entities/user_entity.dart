/// Pure user entity for the domain layer (no Firebase dependencies)
class UserEntity {
  final String id;
  final String email;
  final String name;
  final String surname;
  final String? photoUrl;
  final String userType;
  final String? scrumRole;
  final List<String> projectIds;
  final DateTime createdAt;
  final DateTime? lastLoginAt;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    required this.surname,
    this.photoUrl,
    required this.userType,
    this.scrumRole,
    required this.projectIds,
    required this.createdAt,
    this.lastLoginAt,
  });

  /// Full name
  String get fullName => '$name $surname';

  /// Check if user is a normal user
  bool get isNormalUser => userType == 'normal';

  /// Check if user is a scrum team user
  bool get isScrumTeamUser => userType == 'scrum_team';

  /// Check if user is a scrum master
  bool get isScrumMaster => scrumRole == 'scrum_master';

  /// Check if user is a product owner
  bool get isProductOwner => scrumRole == 'product_owner';

  /// Check if user is a developer
  bool get isDeveloper => scrumRole == 'developer';
}
