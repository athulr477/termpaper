/// Static strings used throughout the app
class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'Kaizen';
  static const String appTagline = 'Scrum Project Management';

  // Auth
  static const String welcomeBack = 'Welcome Back';
  static const String signInToContinue = 'Sign in to continue';
  static const String signIn = 'Sign In';
  static const String signUp = 'Sign Up';
  static const String signOut = 'Sign Out';
  static const String register = 'Register';
  static const String forgotPassword = 'Forgot Password?';
  static const String resetPassword = 'Reset Password';
  static const String sendResetEmail = 'Send Reset Email';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String name = 'Name';
  static const String surname = 'Surname';
  static const String enterEmail = 'Enter your email';
  static const String enterPassword = 'Enter your password';
  static const String enterName = 'Enter your name';
  static const String enterSurname = 'Enter your surname';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String or = 'OR';
  static const String signInWithGoogle = 'Sign in with Google';
  static const String signUpWithGoogle = 'Sign up with Google';

  // Registration Types
  static const String chooseAccountType = 'Choose Account Type';
  static const String normalUser = 'Normal User';
  static const String scrumTeamUser = 'Scrum Team User';
  static const String normalUserDescription =
      'Create and manage personal projects with full control';
  static const String scrumTeamDescription =
      'Join scrum teams with specific roles (SM, PO, Dev)';

  // Scrum Roles
  static const String selectRole = 'Select Your Role';
  static const String scrumMaster = 'Scrum Master';
  static const String productOwner = 'Product Owner';
  static const String developer = 'Developer';

  // Password Reset
  static const String resetPasswordTitle = 'Reset Password';
  static const String resetPasswordDescription =
      'Enter your email address and we\'ll send you a link to reset your password.';
  static const String resetEmailSent =
      'Password reset email sent. Check your inbox.';

  // Projects
  static const String projects = 'Projects';
  static const String myProjects = 'My Projects';
  static const String createProject = 'Create Project';
  static const String projectTitle = 'Project Title';
  static const String projectDescription = 'Description';
  static const String noProjects = 'No Projects Yet';
  static const String noProjectsDescription =
      'Create a new project or join an existing one';
  static const String workMode = 'Work';
  static const String personalMode = 'Personal';
  static const String editProject = 'Edit Project';
  static const String deleteProject = 'Delete Project';
  static const String leaveProject = 'Leave Project';
  static const String joinProject = 'Join Project';
  static const String shareQRCode = 'Share QR Code';
  static const String scanQRCode = 'Scan QR Code';

  // Tasks
  static const String tasks = 'Tasks';
  static const String productBacklog = 'Product Backlog';
  static const String createTask = 'Create Task';
  static const String editTask = 'Edit Task';
  static const String deleteTask = 'Delete Task';
  static const String taskTitle = 'Task Title';
  static const String noTasks = 'No Tasks Yet';
  static const String noTasksDescription = 'Create your first task to get started';
  static const String addToSprint = 'Add to Sprint';
  static const String removeFromSprint = 'Remove from Sprint';

  // Priority
  static const String high = 'High';
  static const String medium = 'Medium';
  static const String low = 'Low';

  // Status
  static const String toDo = 'To Do';
  static const String inProgress = 'In Progress';
  static const String done = 'Done';

  // Sprint
  static const String sprint = 'Sprint';
  static const String currentSprint = 'Current Sprint';
  static const String createSprint = 'Create Sprint';
  static const String editSprint = 'Edit Sprint';
  static const String noActiveSprint = 'No Active Sprint';
  static const String noActiveSprintDescription =
      'Create a new sprint to start tracking progress';
  static const String startDate = 'Start Date';
  static const String endDate = 'End Date';

  // Profile
  static const String profile = 'Profile';
  static const String editProfile = 'Edit Profile';
  static const String changePhoto = 'Change Photo';

  // Comments
  static const String comments = 'Comments';
  static const String addComment = 'Add a comment...';
  static const String noComments = 'No comments yet';

  // Common Actions
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String confirm = 'Confirm';
  static const String retry = 'Retry';
  static const String ok = 'OK';

  // Confirmation
  static const String areYouSure = 'Are you sure?';
  static const String deleteConfirmation =
      'This action cannot be undone. Are you sure you want to proceed?';

  // Errors
  static const String genericError = 'Something went wrong. Please try again.';
  static const String networkError =
      'No internet connection. Please check your network.';
  static const String authError = 'Authentication failed. Please try again.';
  static const String permissionDenied =
      'You don\'t have permission to perform this action.';

  // Validation
  static const String fieldRequired = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email address';
  static const String passwordTooShort =
      'Password must be at least 6 characters';
  static const String passwordsDoNotMatch = 'Passwords do not match';
  static const String nameTooShort = 'Name must be at least 2 characters';

  // Success
  static const String profileUpdated = 'Profile updated successfully';
  static const String projectCreated = 'Project created successfully';
  static const String taskCreated = 'Task created successfully';
  static const String sprintCreated = 'Sprint created successfully';
  static const String commentAdded = 'Comment added';
}
