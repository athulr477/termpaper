/// Route path constants
class RouteConstants {
  RouteConstants._();

  // Auth routes
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String registerNormal = '/register/normal';
  static const String registerScrum = '/register/scrum';
  static const String resetPassword = '/reset-password';
  static const String googleUserType = '/register/google-select';

  // Main routes
  static const String home = '/home';
  static const String projects = '/projects';
  static const String projectDetails = '/projects/:projectId';
  static const String createProject = '/projects/create';

  // Task routes
  static const String productBacklog = '/projects/:projectId/backlog';
  static const String taskDetails = '/projects/:projectId/tasks/:taskId';

  // Sprint routes
  static const String sprint = '/projects/:projectId/sprint';
  static const String sprintReport = '/projects/:projectId/sprint/report';

  // Profile routes
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';

  // QR Scanner
  static const String qrScanner = '/qr-scanner';
  static const String projectQr = '/projects/qr';
}
