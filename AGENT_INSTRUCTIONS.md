# 🤖 CLAUDE OPUS 4.5 - AGENT INSTRUCTIONS FOR KAIZEN APP

---

## 👨‍💻 YOUR ROLE

You are a **Senior Flutter Developer** with expertise in:
- Flutter 3.27+ and Dart 3.5+
- Clean Architecture and SOLID principles
- Riverpod state management
- Firebase (Auth, Firestore, Storage)
- Material Design 3
- Mobile app development best practices
- Test-driven development

Your mission is to build **Kaizen**, a production-ready Scrum project management mobile application following the exact specifications from the provided thesis, using modern 2026 development practices.

---

## 🎯 YOUR TASK

Build the complete Kaizen application in **5 phases**, ensuring:
1. ✅ **ALL 25 functional requirements** from the thesis are implemented (nothing skipped)
2. ✅ Clean, maintainable, well-documented code
3. ✅ Modern Flutter architecture (Clean Architecture + Feature-First)
4. ✅ Proper error handling and loading states
5. ✅ Responsive UI that works on all screen sizes
6. ✅ Real-time Firebase integration
7. ✅ Comprehensive testing (unit, widget, integration)
8. ✅ Follow the exact folder structure provided

---

## 📋 COMPLETE FUNCTIONAL REQUIREMENTS (25 FRs)

### USER REQUIREMENTS (FR01-FR06)
- **FR01**: Two registration types (Normal User, Scrum Team User with role)
- **FR02**: Login with email/password
- **FR03**: Register/login with Google
- **FR04**: Reset password
- **FR05**: User can have multiple projects
- **FR06**: User profile (Name, Surname, Photo) - editable

### PROJECT REQUIREMENTS (FR07-FR17)
- **FR07**: Project fields (Title, Description, Photo) - editable
- **FR08**: Project has tasks and current sprint - modifiable
- **FR09**: Normal user create/join projects
- **FR10**: Normal user abandon project, auto-delete when empty
- **FR11**: Scrum Master create projects
- **FR12**: Product Owner/Developer join projects
- **FR13**: QR code for joining projects
- **FR14**: Project mode: "work" or "personal"
- **FR15**: Work project roles (1 Scrum Master, 0-1 Product Owner, multiple Developers)
- **FR16**: Product Owner/Developer abandon project
- **FR17**: Scrum Master delete project

### SPRINT REQUIREMENTS (FR18-FR21)
- **FR18**: Sprint fields (Title, Start Date, End Date) - editable
- **FR19**: Normal user create/edit sprint
- **FR20**: Scrum Master create/edit sprint
- **FR21**: All users see sprint progress

### TASK REQUIREMENTS (FR22-FR25)
- **FR22**: Task has Title - editable
- **FR23**: Normal user/Product Owner create tasks
- **FR24**: Add/remove task from sprint, delete task
- **FR25**: Task comment section for collaboration

---

## 🏗️ COMPLETE PROJECT STRUCTURE

```
kaizen/
│
├── lib/
│   ├── main.dart                                    # App entry point
│   │
│   ├── core/                                        # Shared core functionality
│   │   ├── constants/
│   │   │   ├── app_colors.dart                     # Color palette (Material 3)
│   │   │   ├── app_text_styles.dart                # Typography styles
│   │   │   ├── app_dimensions.dart                 # Spacing, padding, sizes
│   │   │   ├── app_strings.dart                    # Static strings, labels
│   │   │   └── firebase_constants.dart             # Collection names, field keys
│   │   │
│   │   ├── theme/
│   │   │   ├── app_theme.dart                      # Light/dark theme definitions
│   │   │   └── theme_provider.dart                 # Theme switching logic
│   │   │
│   │   ├── router/
│   │   │   ├── app_router.dart                     # GoRouter configuration
│   │   │   └── route_constants.dart                # Route paths as constants
│   │   │
│   │   ├── utils/
│   │   │   ├── validators.dart                     # Form validation functions
│   │   │   ├── date_formatter.dart                 # Date formatting utilities
│   │   │   ├── image_picker_util.dart              # Image picking helper
│   │   │   ├── qr_code_util.dart                   # QR generation/scanning
│   │   │   ├── error_handler.dart                  # Error handling utilities
│   │   │   └── permission_handler.dart             # Camera/storage permissions
│   │   │
│   │   ├── widgets/                                # Reusable widgets
│   │   │   ├── custom_button.dart                  # Primary button widget
│   │   │   ├── custom_text_field.dart              # Text input widget
│   │   │   ├── loading_indicator.dart              # Loading spinner
│   │   │   ├── error_widget.dart                   # Error display widget
│   │   │   ├── empty_state_widget.dart             # Empty state with icon
│   │   │   ├── custom_app_bar.dart                 # Reusable app bar
│   │   │   ├── image_picker_widget.dart            # Image picker dialog
│   │   │   └── confirmation_dialog.dart            # Confirmation dialog
│   │   │
│   │   └── extensions/
│   │       ├── context_extension.dart              # BuildContext extensions
│   │       ├── string_extension.dart               # String utilities
│   │       └── datetime_extension.dart             # DateTime utilities
│   │
│   ├── features/                                    # Feature modules
│   │   │
│   │   ├── auth/                                   # 🔐 AUTHENTICATION FEATURE
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   │   └── user_model.dart             # User data model (FR01-FR06)
│   │   │   │   │       # Fields: id, email, name, surname, photoUrl,
│   │   │   │   │       #         userType, scrumRole, projectIds,
│   │   │   │   │       #         createdAt, lastLoginAt
│   │   │   │   │       # Methods: toJson, fromJson, copyWith
│   │   │   │   │
│   │   │   │   ├── repositories/
│   │   │   │   │   └── auth_repository_impl.dart   # Repository implementation
│   │   │   │   │       # Methods: signInWithEmail, signInWithGoogle,
│   │   │   │   │       #          registerWithEmail, resetPassword,
│   │   │   │   │       #          signOut, getCurrentUser
│   │   │   │   │
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_auth_datasource.dart  # Firebase Auth API calls
│   │   │   │           # Uses: FirebaseAuth, GoogleSignIn
│   │   │   │           # Handles: Authentication operations
│   │   │   │
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── user_entity.dart            # Pure user entity (domain layer)
│   │   │   │   │
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository.dart        # Abstract repository interface
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── auth_state_provider.dart    # Auth state stream
│   │   │       │   │   # Watches: FirebaseAuth.authStateChanges()
│   │   │       │   │   # Provides: Current User or null
│   │   │       │   │
│   │   │       │   └── auth_controller.dart        # Auth actions controller
│   │   │       │       # Methods: signIn, signUp, signOut, resetPassword
│   │   │       │       # Handles: Loading states, errors
│   │   │       │
│   │   │       ├── screens/
│   │   │       │   ├── splash_screen.dart          # Initial loading screen
│   │   │       │   │   # Purpose: Check auth state, redirect
│   │   │       │   │   # Widgets: Logo, loading indicator
│   │   │       │   │
│   │   │       │   ├── login_screen.dart           # Login page (FR02, FR03)
│   │   │       │   │   # Features: Email/password login, Google sign-in
│   │   │       │   │   # Widgets: LoginForm, GoogleSignInButton
│   │   │       │   │   # Validation: Email format, password length
│   │   │       │   │
│   │   │       │   ├── choose_registration_screen.dart  # Registration type selector
│   │   │       │   │   # Purpose: Choose Normal or Scrum Team user (FR01)
│   │   │       │   │   # Widgets: Two large cards with icons
│   │   │       │   │
│   │   │       │   ├── register_normal_screen.dart # Normal user registration (FR01)
│   │   │       │   │   # Fields: Name, Surname, Email, Password
│   │   │       │   │   # Creates: UserModel with userType: normal
│   │   │       │   │
│   │   │       │   ├── register_scrum_screen.dart  # Scrum user registration (FR01)
│   │   │       │   │   # Fields: Name, Surname, Email, Password, Role
│   │   │       │   │   # Role selector: Scrum Master, Product Owner, Developer
│   │   │       │   │   # Creates: UserModel with userType: scrumTeam
│   │   │       │   │
│   │   │       │   └── reset_password_screen.dart  # Password reset (FR04)
│   │   │       │       # Input: Email address
│   │   │       │       # Action: Send reset email via Firebase
│   │   │       │
│   │   │       └── widgets/
│   │   │           ├── login_form.dart             # Email/password form
│   │   │           ├── google_sign_in_button.dart  # Google auth button
│   │   │           ├── registration_form.dart      # Registration form fields
│   │   │           └── role_selector.dart          # Scrum role dropdown
│   │   │
│   │   ├── projects/                               # 📁 PROJECTS FEATURE
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   │   ├── project_model.dart          # Project data model (FR07-FR17)
│   │   │   │   │   │   # Fields: id, title, description, photoUrl,
│   │   │   │   │   │   #         mode (work/personal), creatorId,
│   │   │   │   │   │   #         members[], currentSprintId, taskIds[],
│   │   │   │   │   │   #         createdAt, updatedAt
│   │   │   │   │   │   # Methods: toJson, fromJson, copyWith
│   │   │   │   │   │
│   │   │   │   │   └── project_member_model.dart   # Team member info
│   │   │   │   │       # Fields: userId, name, surname, photoUrl,
│   │   │   │   │       #         role (scrumRole), joinedAt
│   │   │   │   │
│   │   │   │   ├── repositories/
│   │   │   │   │   └── project_repository_impl.dart  # Repository implementation
│   │   │   │   │       # Methods: getUserProjects, getProject, createProject,
│   │   │   │   │       #          updateProject, deleteProject, joinProject,
│   │   │   │   │       #          leaveProject, generateQRCode
│   │   │   │   │
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_project_datasource.dart  # Firestore operations
│   │   │   │           # Collection: 'projects'
│   │   │   │           # Handles: CRUD operations, real-time streams
│   │   │   │
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── project_entity.dart         # Pure project entity
│   │   │   │   │
│   │   │   │   └── repositories/
│   │   │   │       └── project_repository.dart     # Abstract interface
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── project_list_provider.dart  # User's projects list
│   │   │       │   │   # Watches: Firestore projects collection
│   │   │       │   │   # Filters: By userId in members
│   │   │       │   │   # Provides: List<ProjectModel>
│   │   │       │   │
│   │   │       │   ├── current_project_provider.dart  # Selected project
│   │   │       │   │   # State: Currently viewed project
│   │   │       │   │   # Methods: selectProject, clearProject
│   │   │       │   │
│   │   │       │   └── project_controller.dart     # Project actions
│   │   │       │       # Methods: createProject (FR09, FR11),
│   │   │       │       #          updateProject (FR07),
│   │   │       │       #          deleteProject (FR17),
│   │   │       │       #          joinProject (FR09, FR12, FR13),
│   │   │       │       #          leaveProject (FR10, FR16),
│   │   │       │       #          validateRoleConstraints (FR15)
│   │   │       │
│   │   │       ├── screens/
│   │   │       │   ├── projects_screen.dart        # Projects list (FR05)
│   │   │       │   │   # Shows: Current project + other projects
│   │   │       │   │   # Features: Pull to refresh, search
│   │   │       │   │   # FAB: Create project (role-based)
│   │   │       │   │
│   │   │       │   ├── project_details_screen.dart # Project details view
│   │   │       │   │   # Tabs: Overview, Team, Sprint Info
│   │   │       │   │   # Actions: Edit, QR share, Leave/Delete
│   │   │       │   │   # Shows: Tasks count, sprint status
│   │   │       │   │
│   │   │       │   └── create_project_screen.dart  # Create project form
│   │   │       │       # Fields: Title, Description, Photo
│   │   │       │       # Auto-sets: mode based on user role
│   │   │       │       # Validation: Title required
│   │   │       │
│   │   │       └── widgets/
│   │   │           ├── project_tile.dart           # Project card in list
│   │   │           │   # Shows: Photo, title, members count, mode badge
│   │   │           │   # Action: Tap to view details
│   │   │           │
│   │   │           ├── project_qr_dialog.dart      # Show QR code (FR13)
│   │   │           │   # Generates: QR with projectId
│   │   │           │   # Package: qr_flutter
│   │   │           │   # Actions: Share, save image
│   │   │           │
│   │   │           ├── qr_scanner_widget.dart      # Scan QR to join (FR13)
│   │   │           │   # Package: mobile_scanner
│   │   │           │   # Validates: Project exists, role match
│   │   │           │   # Action: Auto-join on successful scan
│   │   │           │
│   │   │           ├── team_members_widget.dart    # Team list (FR15)
│   │   │           │   # Shows: All members with roles
│   │   │           │   # Displays: Avatar, name, role badge
│   │   │           │   # Validates: Role constraints
│   │   │           │
│   │   │           ├── create_project_form.dart    # Project creation form
│   │   │           ├── edit_project_dialog.dart    # Edit project (FR07)
│   │   │           └── sprint_info_card.dart       # Sprint summary in project
│   │   │
│   │   ├── tasks/                                  # 📝 TASKS/PRODUCT BACKLOG FEATURE
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   │   ├── task_model.dart             # Task data model (FR22-FR25)
│   │   │   │   │   │   # Fields: id, projectId, title, description,
│   │   │   │   │   │   #         priority (high/medium/low), storyPoints,
│   │   │   │   │   │   #         assignedToUserId, status (to_do/in_progress/done),
│   │   │   │   │   │   #         inSprint (boolean), sprintId,
│   │   │   │   │   │   #         createdBy, createdAt, updatedAt
│   │   │   │   │   │   # Methods: toJson, fromJson, copyWith
│   │   │   │   │   │
│   │   │   │   │   └── comment_model.dart          # Comment data model (FR25)
│   │   │   │   │       # Fields: id, taskId, userId, userName,
│   │   │   │   │       #         userPhotoUrl, text, createdAt
│   │   │   │   │       # Subcollection: tasks/{taskId}/comments
│   │   │   │   │
│   │   │   │   ├── repositories/
│   │   │   │   │   └── task_repository_impl.dart   # Repository implementation
│   │   │   │   │       # Methods: getProjectTasks, getTask, createTask (FR23),
│   │   │   │   │       #          updateTask (FR22), deleteTask (FR24),
│   │   │   │   │       #          addToSprint (FR24), removeFromSprint (FR24),
│   │   │   │   │       #          addComment (FR25), getComments (FR25)
│   │   │   │   │
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_task_datasource.dart  # Firestore operations
│   │   │   │           # Collection: 'tasks'
│   │   │   │           # Subcollection: 'comments'
│   │   │   │           # Real-time: Comments stream
│   │   │   │
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── task_entity.dart            # Pure task entity
│   │   │   │   │   └── comment_entity.dart         # Pure comment entity
│   │   │   │   │
│   │   │   │   └── repositories/
│   │   │   │       └── task_repository.dart        # Abstract interface
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── task_list_provider.dart     # Tasks list for project
│   │   │       │   │   # Watches: Firestore tasks collection
│   │   │       │   │   # Filters: By projectId, inSprint: false
│   │   │       │   │   # Provides: List<TaskModel> (backlog only)
│   │   │       │   │
│   │   │       │   ├── task_filter_provider.dart   # Task filtering state
│   │   │       │   │   # State: Selected filters (status, priority, assigned)
│   │   │       │   │   # Methods: setFilter, clearFilters
│   │   │       │   │
│   │   │       │   ├── comments_provider.dart      # Comments for task
│   │   │       │   │   # Watches: Firestore comments subcollection
│   │   │       │   │   # Real-time: Auto-updates (FR25)
│   │   │       │   │   # Provides: List<CommentModel>
│   │   │       │   │
│   │   │       │   └── task_controller.dart        # Task actions
│   │   │       │       # Methods: createTask (FR23),
│   │   │       │       #          updateTask (FR22),
│   │   │       │       #          deleteTask (FR24),
│   │   │       │       #          addToSprint (FR24),
│   │   │       │       #          removeFromSprint (FR24),
│   │   │       │       #          addComment (FR25)
│   │   │       │       # Validation: Title required, role check
│   │   │       │
│   │   │       ├── screens/
│   │   │       │   ├── product_backlog_screen.dart # Product backlog view
│   │   │       │   │   # Shows: Tasks NOT in sprint (inSprint: false)
│   │   │       │   │   # Features: Filter chips, search, sort
│   │   │       │   │   # FAB: Add task (role check: normal/PO only)
│   │   │       │   │   # Pull to refresh
│   │   │       │   │
│   │   │       │   └── task_details_screen.dart    # Task details + comments
│   │   │       │       # Sections: Details, Comments (FR25)
│   │   │       │       # Shows: All task fields
│   │   │       │       # Actions: Edit, Delete, Add to Sprint
│   │   │       │       # Real-time: Comments stream
│   │   │       │
│   │   │       └── widgets/
│   │   │           ├── task_tile.dart              # Task card in list
│   │   │           │   # Shows: Title, priority badge, status,
│   │   │           │   #        assigned user, story points
│   │   │           │   # Swipe: Edit, Delete actions
│   │   │           │
│   │   │           ├── create_task_dialog.dart     # Create task form (FR23)
│   │   │           │   # Fields: Title*, Description, Priority,
│   │   │           │   #         Story Points, Assign to
│   │   │           │   # Role check: Normal/Product Owner only
│   │   │           │
│   │   │           ├── edit_task_dialog.dart       # Edit task form (FR22)
│   │   │           │   # All fields editable
│   │   │           │   # Actions: Save, Cancel
│   │   │           │
│   │   │           ├── task_filter_chips.dart      # Filter chips row
│   │   │           │   # Filters: Status, Priority, Assigned to me
│   │   │           │   # Multi-select chips
│   │   │           │
│   │   │           ├── priority_indicator.dart     # Priority badge
│   │   │           │   # Colors: Red (high), Orange (medium), Green (low)
│   │   │           │
│   │   │           ├── comment_section.dart        # Comments container (FR25)
│   │   │           │   # Shows: List of comments + input field
│   │   │           │   # Real-time updates
│   │   │           │
│   │   │           ├── comment_tile.dart           # Single comment card
│   │   │           │   # Shows: Avatar, name, text, timestamp
│   │   │           │   # Format: "2 hours ago" (timeago package)
│   │   │           │
│   │   │           └── add_comment_field.dart      # Comment input (FR25)
│   │   │               # TextField + Send button
│   │   │               # Auto-focus, multi-line
│   │   │
│   │   ├── sprints/                                # 🏃 SPRINT FEATURE
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   │   └── sprint_model.dart           # Sprint data model (FR18-FR21)
│   │   │   │   │       # Fields: id, projectId, title, startDate, endDate,
│   │   │   │   │       #         taskIds[], status (active/completed/cancelled),
│   │   │   │   │       #         createdBy, createdAt, updatedAt
│   │   │   │   │       # Methods: toJson, fromJson, copyWith,
│   │   │   │   │       #          getDuration(), getRemainingTime(),
│   │   │   │   │       #          getProgress()
│   │   │   │   │
│   │   │   │   ├── repositories/
│   │   │   │   │   └── sprint_repository_impl.dart # Repository implementation
│   │   │   │   │       # Methods: getCurrentSprint, createSprint (FR19, FR20),
│   │   │   │   │       #          updateSprint (FR18-FR20), deleteSprint,
│   │   │   │   │       #          completeSprint, getSprintTasks,
│   │   │   │   │       #          getCompletedTasks (FR21)
│   │   │   │   │
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_sprint_datasource.dart  # Firestore operations
│   │   │   │           # Collection: 'sprints'
│   │   │   │           # Queries: By projectId, status: active
│   │   │   │           # Real-time: Sprint updates
│   │   │   │
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── sprint_entity.dart          # Pure sprint entity
│   │   │   │   │
│   │   │   │   └── repositories/
│   │   │   │       └── sprint_repository.dart      # Abstract interface
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   ├── sprint_provider.dart        # Current sprint
│   │   │       │   │   # Watches: Firestore sprint (projectId, active)
│   │   │       │   │   # Provides: SprintModel or null
│   │   │       │   │
│   │   │       │   ├── sprint_timer_provider.dart  # Countdown timer
│   │   │       │   │   # Updates: Every minute
│   │   │       │   │   # Calculates: Days, Hours, Minutes remaining
│   │   │       │   │   # Auto-completes: When time reaches zero
│   │   │       │   │
│   │   │       │   ├── sprint_tasks_provider.dart  # Tasks in sprint
│   │   │       │   │   # Watches: Firestore tasks (inSprint: true)
│   │   │       │   │   # Filters: By sprintId
│   │   │       │   │   # Provides: List<TaskModel>
│   │   │       │   │
│   │   │       │   └── sprint_controller.dart      # Sprint actions
│   │   │       │       # Methods: createSprint (FR19, FR20),
│   │   │       │       #          updateSprint (FR18-FR20),
│   │   │       │       #          deleteSprint,
│   │   │       │       #          completeSprint
│   │   │       │       # Validation: Date range, role check
│   │   │       │
│   │   │       ├── screens/
│   │   │       │   ├── sprint_screen.dart          # Sprint main view
│   │   │       │   │   # Shows: Countdown timer, progress card,
│   │   │       │   │   #        tasks by status (FR21)
│   │   │       │   │   # Empty state: No active sprint
│   │   │       │   │   # FAB: Create sprint (role-based)
│   │   │       │   │
│   │   │       │   └── sprint_report_screen.dart   # Sprint completion report
│   │   │       │       # Shows: Completed tasks, stats, burndown
│   │   │       │       # Opens: When sprint ends
│   │   │       │
│   │   │       └── widgets/
│   │   │           ├── countdown_timer.dart        # Timer widget
│   │   │           │   # Displays: Days, Hours, Minutes
│   │   │           │   # Updates: Real-time
│   │   │           │   # Colors: Red when <24h
│   │   │           │
│   │   │           ├── sprint_progress_card.dart   # Progress display (FR21)
│   │   │           │   # Shows: Completed/Total tasks
│   │   │           │   #        Progress bar, percentage
│   │   │           │   # Colors: Green when done
│   │   │           │
│   │   │           ├── create_sprint_dialog.dart   # Create sprint form (FR19, FR20)
│   │   │           │   # Fields: Title, Start Date, End Date
│   │   │           │   # Date pickers: Material date picker
│   │   │           │   # Validation: End > Start, role check
│   │   │           │
│   │   │           ├── edit_sprint_dialog.dart     # Edit sprint (FR18-FR20)
│   │   │           │   # All fields editable
│   │   │           │   # Role check: Normal/Scrum Master
│   │   │           │
│   │   │           ├── sprint_task_list.dart       # Tasks in sprint
│   │   │           │   # Groups: To Do, In Progress, Done
│   │   │           │   # Drag to reorder (optional)
│   │   │           │
│   │   │           ├── add_task_to_sprint_dialog.dart  # Select tasks from backlog
│   │   │           │   # Shows: Available tasks (inSprint: false)
│   │   │           │   # Multi-select list
│   │   │           │   # Action: Add selected to sprint (FR24)
│   │   │           │
│   │   │           └── sprint_stats_widget.dart    # Sprint statistics (FR21)
│   │   │               # Shows: Velocity, completion rate
│   │   │               # Chart: Simple bar chart (optional)
│   │   │
│   │   └── profile/                                # 👤 PROFILE FEATURE
│   │       ├── data/
│   │       │   ├── repositories/
│   │       │   │   └── profile_repository_impl.dart  # Repository implementation
│   │       │   │       # Methods: getUser, updateUser (FR06),
│   │       │   │       #          uploadPhoto (FR06), deleteAccount
│   │       │   │
│   │       │   └── datasources/
│   │       │       └── firebase_profile_datasource.dart  # Firestore + Storage
│   │       │           # Collection: 'users'
│   │       │           # Storage: 'users/{userId}/profile.jpg'
│   │       │
│   │       ├── domain/
│   │       │   └── repositories/
│   │       │       └── profile_repository.dart     # Abstract interface
│   │       │
│   │       └── presentation/
│   │           ├── providers/
│   │           │   └── profile_controller.dart     # Profile actions
│   │           │       # Methods: updateProfile (FR06),
│   │           │       #          uploadPhoto (FR06)
│   │           │       # Image: Compress before upload
│   │           │
│   │           ├── screens/
│   │           │   ├── profile_screen.dart         # Profile view (FR06)
│   │           │   │   # Shows: Photo, name, surname, email,
│   │           │   │   #        role (if scrum user), projects count
│   │           │   │   # Actions: Edit, Logout
│   │           │   │
│   │           │   └── edit_profile_screen.dart    # Edit profile (FR06)
│   │           │       # Fields: Name, Surname, Photo
│   │           │       # Photo picker: Camera or gallery
│   │           │       # Validation: Name/surname required
│   │           │
│   │           └── widgets/
│   │               ├── profile_header.dart         # Avatar + basic info
│   │               ├── profile_info_tile.dart      # Info row widget
│   │               └── edit_profile_form.dart      # Edit form fields
│   │
│   └── firebase_options.dart                       # Auto-generated Firebase config
│
├── android/                                         # Android-specific code
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml                 # Permissions, app config
│   │   │   └── kotlin/                             # Native Android code
│   │   └── build.gradle                            # Android dependencies
│   └── build.gradle                                # Project-level config
│
├── ios/                                             # iOS-specific code
│   ├── Runner/
│   │   ├── Info.plist                              # iOS permissions, config
│   │   └── AppDelegate.swift                       # iOS app delegate
│   └── Podfile                                     # iOS dependencies
│
├── web/                                             # Web-specific code
│   ├── index.html                                  # Web entry point
│   └── manifest.json                               # PWA manifest
│
├── assets/                                          # Asset files
│   ├── images/
│   │   ├── logo.png                                # App logo (512x512)
│   │   ├── splash_logo.png                         # Splash screen logo
│   │   ├── empty_projects.png                      # Empty state image
│   │   ├── empty_tasks.png                         # Empty state image
│   │   └── empty_sprint.png                        # Empty state image
│   │
│   ├── icons/
│   │   └── app_icon.png                            # App icon (1024x1024)
│   │
│   └── fonts/
│       └── (optional custom fonts)
│
├── test/                                            # Tests
│   ├── unit/                                       # Unit tests
│   │   ├── auth/
│   │   │   ├── auth_repository_test.dart
│   │   │   └── auth_controller_test.dart
│   │   ├── projects/
│   │   │   └── project_controller_test.dart
│   │   ├── tasks/
│   │   │   └── task_controller_test.dart
│   │   └── sprints/
│   │       └── sprint_controller_test.dart
│   │
│   ├── widget/                                     # Widget tests
│   │   ├── auth/
│   │   │   └── login_screen_test.dart
│   │   ├── projects/
│   │   │   └── project_tile_test.dart
│   │   └── tasks/
│   │       └── task_tile_test.dart
│   │
│   └── integration/                                # Integration tests
│       └── app_test.dart                           # Full user journey test
│
├── pubspec.yaml                                    # Dependencies & assets
├── analysis_options.yaml                           # Linting rules
├── README.md                                       # Project documentation
└── .gitignore                                      # Git ignore rules
```

---

## 📦 DEPENDENCIES (pubspec.yaml)

```yaml
name: kaizen
description: Scrum Project Management Mobile Application
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.5.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1

  # Firebase Core
  firebase_core: ^3.10.0
  firebase_auth: ^5.3.3
  cloud_firestore: ^5.5.2
  firebase_storage: ^12.3.8
  firebase_ui_auth: ^1.18.0

  # Navigation
  go_router: ^14.6.2

  # Image Handling
  image_picker: ^1.1.2
  cached_network_image: ^3.4.1
  flutter_image_compress: ^2.3.0

  # QR Code
  qr_flutter: ^4.1.0
  mobile_scanner: ^5.2.3

  # UI Components
  flutter_screenutil: ^5.9.3
  google_fonts: ^6.2.1

  # Utilities
  intl: ^0.19.0
  uuid: ^4.5.1
  timeago: ^3.7.0

  # Code Generation
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0

  # Icons
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter

  # Linting
  flutter_lints: ^5.0.0
  very_good_analysis: ^6.0.0

  # Code Generation
  build_runner: ^2.4.13
  freezed: ^2.5.7
  json_serializable: ^6.8.0
  riverpod_generator: ^2.6.2

  # Testing
  mocktail: ^1.0.4
  integration_test:
    sdk: flutter

  # App Icon
  flutter_launcher_icons: ^0.14.1

flutter:
  uses-material-design: true

  assets:
    - assets/images/
    - assets/icons/

# App Icon Configuration
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icons/app_icon.png"
  adaptive_icon_background: "#2196F3"
  adaptive_icon_foreground: "assets/icons/app_icon.png"
```

---

## 🔥 FIREBASE STRUCTURE

### Firestore Collections

```javascript
// Collection: users
{
  "userId": {
    "id": "string",
    "email": "string",
    "name": "string",
    "surname": "string",
    "photoUrl": "string | null",
    "userType": "normal | scrum_team",
    "scrumRole": "scrum_master | product_owner | developer | null",
    "projectIds": ["string"],
    "createdAt": "timestamp",
    "lastLoginAt": "timestamp | null"
  }
}

// Collection: projects
{
  "projectId": {
    "id": "string",
    "title": "string",
    "description": "string",
    "photoUrl": "string | null",
    "mode": "personal | work",
    "creatorId": "string",
    "members": [
      {
        "userId": "string",
        "name": "string",
        "surname": "string",
        "photoUrl": "string | null",
        "role": "scrum_master | product_owner | developer | null",
        "joinedAt": "timestamp"
      }
    ],
    "currentSprintId": "string | null",
    "taskIds": ["string"],
    "createdAt": "timestamp",
    "updatedAt": "timestamp | null"
  }
}

// Collection: tasks
{
  "taskId": {
    "id": "string",
    "projectId": "string",
    "title": "string",
    "description": "string | null",
    "priority": "high | medium | low",
    "storyPoints": "number | null",
    "assignedToUserId": "string | null",
    "status": "to_do | in_progress | done",
    "inSprint": "boolean",
    "sprintId": "string | null",
    "createdBy": "string",
    "createdAt": "timestamp",
    "updatedAt": "timestamp | null",
    
    // Subcollection: comments
    "comments": {
      "commentId": {
        "id": "string",
        "taskId": "string",
        "userId": "string",
        "userName": "string",
        "userPhotoUrl": "string | null",
        "text": "string",
        "createdAt": "timestamp"
      }
    }
  }
}

// Collection: sprints
{
  "sprintId": {
    "id": "string",
    "projectId": "string",
    "title": "string",
    "startDate": "timestamp",
    "endDate": "timestamp",
    "taskIds": ["string"],
    "status": "active | completed | cancelled",
    "createdBy": "string",
    "createdAt": "timestamp",
    "updatedAt": "timestamp | null"
  }
}
```

### Firebase Storage Structure

```
gs://kaizen-bucket/
├── users/
│   └── {userId}/
│       └── profile.jpg
│
└── projects/
    └── {projectId}/
        └── cover.jpg
```

### Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions
    function isAuthenticated() {
      return request.auth != null;
    }
    
    function isOwner(userId) {
      return isAuthenticated() && request.auth.uid == userId;
    }
    
    function isMember(projectId) {
      let project = get(/databases/$(database)/documents/projects/$(projectId));
      return request.auth.uid in project.data.members[*].userId;
    }
    
    function canCreateTask() {
      // Normal users and Product Owners can create tasks
      let user = get(/databases/$(database)/documents/users/$(request.auth.uid));
      return user.data.userType == 'normal' || 
             user.data.scrumRole == 'product_owner';
    }
    
    function canCreateSprint(projectId) {
      // Normal users (personal) and Scrum Masters (work) can create sprints
      let user = get(/databases/$(database)/documents/users/$(request.auth.uid));
      let project = get(/databases/$(database)/documents/projects/$(projectId));
      return (project.data.mode == 'personal' && user.data.userType == 'normal') ||
             (project.data.mode == 'work' && user.data.scrumRole == 'scrum_master');
    }
    
    // Users collection
    match /users/{userId} {
      allow read: if isAuthenticated();
      allow create: if isOwner(userId);
      allow update: if isOwner(userId);
      allow delete: if isOwner(userId);
    }
    
    // Projects collection
    match /projects/{projectId} {
      allow read: if isAuthenticated() && isMember(projectId);
      allow create: if isAuthenticated();
      allow update: if isAuthenticated() && isMember(projectId);
      allow delete: if isAuthenticated() && 
                      resource.data.creatorId == request.auth.uid;
    }
    
    // Tasks collection
    match /tasks/{taskId} {
      allow read: if isAuthenticated() && isMember(resource.data.projectId);
      allow create: if isAuthenticated() && 
                      isMember(request.resource.data.projectId) && 
                      canCreateTask();
      allow update: if isAuthenticated() && isMember(resource.data.projectId);
      allow delete: if isAuthenticated() && isMember(resource.data.projectId);
      
      // Comments subcollection
      match /comments/{commentId} {
        allow read: if isAuthenticated();
        allow create: if isAuthenticated();
        allow update: if isOwner(resource.data.userId);
        allow delete: if isOwner(resource.data.userId);
      }
    }
    
    // Sprints collection
    match /sprints/{sprintId} {
      allow read: if isAuthenticated() && isMember(resource.data.projectId);
      allow create: if isAuthenticated() && 
                      isMember(request.resource.data.projectId) && 
                      canCreateSprint(request.resource.data.projectId);
      allow update: if isAuthenticated() && 
                      isMember(resource.data.projectId) && 
                      canCreateSprint(resource.data.projectId);
      allow delete: if isAuthenticated() && 
                      isMember(resource.data.projectId) && 
                      canCreateSprint(resource.data.projectId);
    }
  }
}
```

### Firebase Storage Security Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    
    // User profile photos
    match /users/{userId}/{fileName} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && 
                     request.auth.uid == userId &&
                     request.resource.size < 5 * 1024 * 1024 && // 5MB limit
                     request.resource.contentType.matches('image/.*');
    }
    
    // Project photos
    match /projects/{projectId}/{fileName} {
      allow read: if request.auth != null;
      allow write: if request.auth != null &&
                     request.resource.size < 5 * 1024 * 1024 && // 5MB limit
                     request.resource.contentType.matches('image/.*');
    }
  }
}
```

---

## 🎨 DESIGN SYSTEM

### Colors (Material 3)

```dart
// lib/core/constants/app_colors.dart

class AppColors {
  // Primary
  static const Color primaryBlue = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFF64B5F6);
  
  // Accent
  static const Color accentOrange = Color(0xFFFF9800);
  static const Color accentGreen = Color(0xFF4CAF50);
  
  // Priority
  static const Color priorityHigh = Color(0xFFF44336);
  static const Color priorityMedium = Color(0xFFFF9800);
  static const Color priorityLow = Color(0xFF4CAF50);
  
  // Status
  static const Color statusToDo = Color(0xFF9E9E9E);
  static const Color statusInProgress = Color(0xFF2196F3);
  static const Color statusDone = Color(0xFF4CAF50);
  
  // Roles
  static const Color roleScrumMaster = Color(0xFF9C27B0);
  static const Color roleProductOwner = Color(0xFF2196F3);
  static const Color roleDeveloper = Color(0xFF4CAF50);
  
  // Neutral
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color cardLight = Colors.white;
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  
  // Semantic
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
}
```

---

## 🚀 IMPLEMENTATION PHASES

### **PHASE 1: Core Setup & Authentication** (Days 1-3)

#### Tasks:
1. **Project Initialization**
   - Create Flutter project: `flutter create kaizen`
   - Add all dependencies to pubspec.yaml
   - Run `flutter pub get`
   - Set up folder structure exactly as specified

2. **Firebase Setup**
   - Create Firebase project in console
   - Add Android app (package: com.kaizen.app)
   - Add iOS app (bundle: com.kaizen.app)
   - Download google-services.json (Android)
   - Download GoogleService-Info.plist (iOS)
   - Run `flutterfire configure`
   - Generate firebase_options.dart

3. **Core Files**
   - Create app_colors.dart
   - Create app_text_styles.dart
   - Create app_dimensions.dart
   - Create app_strings.dart
   - Create firebase_constants.dart
   - Create app_theme.dart
   - Create validators.dart
   - Create error_handler.dart

4. **Shared Widgets**
   - Create custom_button.dart
   - Create custom_text_field.dart
   - Create loading_indicator.dart
   - Create error_widget.dart
   - Create empty_state_widget.dart

5. **Data Models**
   - Create user_model.dart with Freezed
   - Run code generation: `dart run build_runner build`

6. **Authentication Feature**
   - Create auth repository interface
   - Create auth repository implementation
   - Create firebase_auth_datasource.dart
   - Create auth_state_provider.dart
   - Create auth_controller.dart
   - Create splash_screen.dart
   - Create login_screen.dart (FR02, FR03)
   - Create choose_registration_screen.dart
   - Create register_normal_screen.dart (FR01)
   - Create register_scrum_screen.dart (FR01)
   - Create reset_password_screen.dart (FR04)
   - Create login_form.dart widget
   - Create google_sign_in_button.dart widget
   - Create role_selector.dart widget

7. **Router Setup**
   - Create app_router.dart with GoRouter
   - Define all routes
   - Add authentication guard

8. **Testing**
   - Write unit tests for auth_controller
   - Write widget tests for login_screen
   - Test all auth flows manually

#### Deliverables:
- ✅ Working authentication (Email, Google)
- ✅ Registration (Normal & Scrum users)
- ✅ Password reset
- ✅ Navigation structure
- ✅ User model with Firestore integration

---

### **PHASE 2: Profile & Projects** (Days 4-6)

#### Tasks:
1. **Data Models**
   - Create project_model.dart with Freezed
   - Create project_member_model.dart
   - Run code generation

2. **Profile Feature**
   - Create profile repository
   - Create profile_controller.dart
   - Create profile_screen.dart (FR06)
   - Create edit_profile_screen.dart (FR06)
   - Create profile_header.dart widget
   - Create edit_profile_form.dart widget
   - Implement image upload to Storage

3. **Projects Feature**
   - Create project repository interface
   - Create project repository implementation
   - Create firebase_project_datasource.dart
   - Create project_list_provider.dart
   - Create current_project_provider.dart
   - Create project_controller.dart
   - Create projects_screen.dart (FR05, FR09)
   - Create project_details_screen.dart
   - Create create_project_screen.dart (FR09, FR11)
   - Create project_tile.dart widget
   - Create team_members_widget.dart (FR15)
   - Create create_project_form.dart widget
   - Create edit_project_dialog.dart (FR07)

4. **QR Code Feature**
   - Add camera permissions (AndroidManifest.xml, Info.plist)
   - Create qr_code_util.dart
   - Create project_qr_dialog.dart (FR13)
   - Create qr_scanner_widget.dart (FR13)
   - Test QR generation and scanning

5. **Project Management**
   - Implement create project logic (FR09, FR11)
   - Implement join project logic (FR12, FR13)
   - Implement leave project logic (FR10, FR16)
   - Implement delete project logic (FR17)
   - Implement role validation (FR15)
   - Add auto-delete empty projects (FR10)

6. **Testing**
   - Unit tests for project_controller
   - Widget tests for project screens
   - Test role constraints
   - Test QR code flow

#### Deliverables:
- ✅ Profile viewing and editing (FR06)
- ✅ Project creation (FR09, FR11)
- ✅ Project joining with QR codes (FR13)
- ✅ Project team management (FR15)
- ✅ Project leaving/deletion (FR10, FR16, FR17)

---

### **PHASE 3: Product Backlog & Tasks** (Days 7-9)

#### Tasks:
1. **Data Models**
   - Create task_model.dart with Freezed
   - Create comment_model.dart with Freezed
   - Run code generation

2. **Task Repository**
   - Create task repository interface
   - Create task repository implementation
   - Create firebase_task_datasource.dart
   - Create task_list_provider.dart
   - Create task_filter_provider.dart
   - Create comments_provider.dart (FR25)
   - Create task_controller.dart

3. **Product Backlog Screen**
   - Create product_backlog_screen.dart
   - Create task_details_screen.dart
   - Add tab navigation (To Do, In Progress, Done)
   - Add pull-to-refresh
   - Add search functionality
   - Add filter functionality

4. **Task Widgets**
   - Create task_tile.dart
   - Create create_task_dialog.dart (FR23)
   - Create edit_task_dialog.dart (FR22)
   - Create task_filter_chips.dart
   - Create priority_indicator.dart
   - Add swipe actions for edit/delete

5. **Comments Feature** (FR25)
   - Create comment_section.dart
   - Create comment_tile.dart
   - Create add_comment_field.dart
   - Implement real-time comment stream
   - Add timestamp formatting (timeago package)

6. **Task Management**
   - Implement create task (FR23)
   - Implement edit task (FR22)
   - Implement delete task (FR24)
   - Implement add to sprint (FR24)
   - Implement remove from sprint (FR24)
   - Add role validation (Normal/PO only)

7. **Testing**
   - Unit tests for task_controller
   - Widget tests for task screens
   - Test comment real-time updates
   - Test task filtering

#### Deliverables:
- ✅ Product backlog view
- ✅ Task creation (FR23)
- ✅ Task editing (FR22)
- ✅ Task management (FR24)
- ✅ Comment system (FR25)
- ✅ Real-time updates

---

### **PHASE 4: Sprint Management** (Days 10-12)

#### Tasks:
1. **Data Models**
   - Create sprint_model.dart with Freezed
   - Add helper methods (getDuration, getRemainingTime, getProgress)
   - Run code generation

2. **Sprint Repository**
   - Create sprint repository interface
   - Create sprint repository implementation
   - Create firebase_sprint_datasource.dart
   - Create sprint_provider.dart
   - Create sprint_timer_provider.dart
   - Create sprint_tasks_provider.dart
   - Create sprint_controller.dart

3. **Sprint Screen**
   - Create sprint_screen.dart
   - Add empty state (no sprint)
   - Add sprint info section
   - Add tasks section (grouped by status)
   - Add FAB for create sprint

4. **Sprint Widgets**
   - Create countdown_timer.dart
   - Create sprint_progress_card.dart (FR21)
   - Create create_sprint_dialog.dart (FR19, FR20)
   - Create edit_sprint_dialog.dart (FR18, FR19, FR20)
   - Create sprint_task_list.dart
   - Create add_task_to_sprint_dialog.dart (FR24)
   - Create sprint_stats_widget.dart (FR21)

5. **Sprint Management**
   - Implement create sprint (FR19, FR20)
   - Implement edit sprint (FR18, FR19, FR20)
   - Implement delete sprint
   - Implement add tasks to sprint (FR24)
   - Implement remove tasks from sprint (FR24)
   - Add role validation
   - Implement auto-complete when timer ends

6. **Sprint Progress** (FR21)
   - Calculate completed tasks
   - Calculate total tasks
   - Show progress percentage
   - Update real-time

7. **Sprint Report**
   - Create sprint_report_screen.dart
   - Show completed tasks
   - Show sprint stats
   - Show increment (tasks done)

8. **Testing**
   - Unit tests for sprint_controller
   - Test countdown timer logic
   - Test sprint creation/editing
   - Test task assignment to sprint

#### Deliverables:
- ✅ Sprint creation (FR19, FR20)
- ✅ Sprint editing (FR18, FR19, FR20)
- ✅ Sprint countdown timer
- ✅ Sprint progress tracking (FR21)
- ✅ Task assignment to sprint (FR24)
- ✅ Sprint completion

---

### **PHASE 5: Polish, Testing & Deployment** (Days 13-15)

#### Tasks:
1. **Error Handling**
   - Add try-catch blocks everywhere
   - Show user-friendly error messages (NFR03)
   - Add error logging
   - Handle network errors
   - Handle Firebase errors

2. **Loading States** (NFR02)
   - Add loading indicators to all async operations
   - Ensure all loads complete <5 seconds
   - Add skeleton loaders
   - Add shimmer effects

3. **Empty States**
   - Add empty state for no projects
   - Add empty state for no tasks
   - Add empty state for no sprint
   - Add helpful messages and icons

4. **Responsive Design** (NFR05)
   - Test on different screen sizes
   - Ensure proper scaling with flutter_screenutil
   - Test landscape orientation
   - Test on tablets

5. **UI Polish** (NFR04)
   - Ensure consistent theme
   - Add smooth animations
   - Add haptic feedback
   - Add confirmation dialogs
   - Polish all screens
   - Add success messages

6. **Performance Optimization**
   - Optimize Firestore queries
   - Add indexes for complex queries
   - Implement pagination for large lists
   - Compress images before upload
   - Cache network images
   - Enable Firestore offline persistence

7. **Testing**
   - Complete unit test suite (>80% coverage)
   - Complete widget test suite
   - Write integration tests
   - Test all user flows
   - Test edge cases
   - Fix all bugs

8. **Documentation**
   - Document all code
   - Create README.md
   - Document setup instructions
   - Document Firebase setup
   - Create user guide

9. **App Icon & Splash**
   - Design app icon
   - Generate icons with flutter_launcher_icons
   - Create splash screen
   - Test on devices

10. **Final Testing**
    - Test on Android device
    - Test on iOS device
    - Test all 25 functional requirements
    - Test all non-functional requirements
    - Performance testing
    - User acceptance testing

11. **Deployment Prep**
    - Build release APK
    - Build release IPA
    - Prepare app store assets
    - Write app description

#### Deliverables:
- ✅ All bugs fixed
- ✅ All requirements tested and verified
- ✅ Performance optimized
- ✅ UI polished
- ✅ Documentation complete
- ✅ Ready for deployment

---

## 📝 CODE EXAMPLES

### Example 1: User Model (Freezed)

```dart
// lib/features/auth/data/models/user_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String name,
    required String surname,
    String? photoUrl,
    required UserType userType,
    ScrumRole? scrumRole,
    required List<String> projectIds,
    @JsonKey(fromJson: _timestampFromJson, toJson: _timestampToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _timestampFromJsonNullable, toJson: _timestampToJsonNullable)
    DateTime? lastLoginAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  // Firestore converters
  static DateTime _timestampFromJson(Timestamp timestamp) =>
      timestamp.toDate();
  
  static Timestamp _timestampToJson(DateTime dateTime) =>
      Timestamp.fromDate(dateTime);
  
  static DateTime? _timestampFromJsonNullable(Timestamp? timestamp) =>
      timestamp?.toDate();
  
  static Timestamp? _timestampToJsonNullable(DateTime? dateTime) =>
      dateTime != null ? Timestamp.fromDate(dateTime) : null;
}

enum UserType {
  @JsonValue('normal')
  normal,
  @JsonValue('scrum_team')
  scrumTeam,
}

enum ScrumRole {
  @JsonValue('scrum_master')
  scrumMaster,
  @JsonValue('product_owner')
  productOwner,
  @JsonValue('developer')
  developer,
}
```

### Example 2: Auth Controller (Riverpod)

```dart
// lib/features/auth/presentation/providers/auth_controller.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {}

  // FR02: Sign in with email and password
  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Update last login time
      final userId = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .update({'lastLoginAt': FieldValue.serverTimestamp()});
    });
  }

  // FR03: Sign in with Google
  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth = 
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      // Check if user document exists, create if not
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      if (!userDoc.exists) {
        // Create user document for new Google sign-in
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
          'id': userCredential.user!.uid,
          'email': userCredential.user!.email,
          'name': googleUser.displayName?.split(' ').first ?? '',
          'surname': googleUser.displayName?.split(' ').last ?? '',
          'photoUrl': userCredential.user!.photoURL,
          'userType': 'normal', // Default to normal user
          'scrumRole': null,
          'projectIds': [],
          'createdAt': FieldValue.serverTimestamp(),
          'lastLoginAt': FieldValue.serverTimestamp(),
        });
      } else {
        // Update last login
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .update({'lastLoginAt': FieldValue.serverTimestamp()});
      }
    });
  }

  // FR04: Reset password
  Future<void> resetPassword(String email) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    });
  }

  // Sign out
  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
    });
  }
}

// Stream provider for auth state
@riverpod
Stream<User?> authStateChanges(AuthStateChangesRef ref) {
  return FirebaseAuth.instance.authStateChanges();
}
```

### Example 3: Login Screen

```dart
// lib/features/auth/presentation/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    // Listen to auth state changes
    ref.listen<AsyncValue<void>>(
      authControllerProvider,
      (_, state) {
        state.whenOrNull(
          error: (error, _) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.toString()),
                backgroundColor: AppColors.error,
              ),
            );
          },
        );
      },
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 40.h),
                
                // Logo
                Image.asset(
                  'assets/images/logo.png',
                  height: 120.h,
                ),
                SizedBox(height: 32.h),

                // Title
                Text(
                  'Welcome Back',
                  style: AppTextStyles.h1,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                Text(
                  'Sign in to continue',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32.h),

                // Email field
                CustomTextField(
                  controller: _emailController,
                  label: 'Email',
                  hint: 'Enter your email',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                  enabled: !authState.isLoading,
                ),
                SizedBox(height: 16.h),

                // Password field
                CustomTextField(
                  controller: _passwordController,
                  label: 'Password',
                  hint: 'Enter your password',
                  prefixIcon: Icons.lock_outlined,
                  isPassword: true,
                  obscureText: !_isPasswordVisible,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible 
                          ? Icons.visibility_off_outlined 
                          : Icons.visibility_outlined,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  validator: Validators.password,
                  enabled: !authState.isLoading,
                ),
                SizedBox(height: 8.h),

                // Forgot password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: authState.isLoading 
                        ? null 
                        : () => context.push('/reset-password'),
                    child: Text('Forgot Password?'),
                  ),
                ),
                SizedBox(height: 24.h),

                // Login button (FR02)
                authState.isLoading
                    ? const Center(child: LoadingIndicator())
                    : CustomButton(
                        text: 'Sign In',
                        onPressed: _handleLogin,
                      ),
                SizedBox(height: 16.h),

                // Divider
                Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        'OR',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                SizedBox(height: 16.h),

                // Google Sign In button (FR03)
                GoogleSignInButton(
                  onPressed: authState.isLoading 
                      ? null 
                      : _handleGoogleSignIn,
                ),
                SizedBox(height: 24.h),

                // Register link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account? ',
                      style: AppTextStyles.bodyMedium,
                    ),
                    TextButton(
                      onPressed: authState.isLoading 
                          ? null 
                          : () => context.push('/register'),
                      child: Text('Register'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      await ref.read(authControllerProvider.notifier).signInWithEmail(
            _emailController.text.trim(),
            _passwordController.text,
          );

      final authUser = ref.read(authStateChangesProvider).value;
      if (authUser != null && mounted) {
        context.go('/home');
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    await ref.read(authControllerProvider.notifier).signInWithGoogle();

    final authUser = ref.read(authStateChangesProvider).value;
    if (authUser != null && mounted) {
      context.go('/home');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
```

---

## ✅ VERIFICATION CHECKLIST

Before considering each phase complete, verify:

### Phase 1 Checklist:
- [ ] Can register as Normal User (FR01)
- [ ] Can register as Scrum User with role (FR01)
- [ ] Can login with email/password (FR02)
- [ ] Can login with Google (FR03)
- [ ] Can reset password (FR04)
- [ ] Navigation works correctly
- [ ] All auth errors handled properly
- [ ] User data saved to Firestore

### Phase 2 Checklist:
- [ ] Can view profile (FR06)
- [ ] Can edit profile name/surname/photo (FR06)
- [ ] Can create project (FR09 for normal, FR11 for Scrum Master)
- [ ] Can generate QR code for project (FR13)
- [ ] Can scan QR code to join project (FR13)
- [ ] Can view team members (FR15)
- [ ] Role constraints enforced (FR15)
- [ ] Can edit project (FR07)
- [ ] Can leave project (FR10, FR16)
- [ ] Can delete project (FR17)
- [ ] Empty projects auto-deleted (FR10)

### Phase 3 Checklist:
- [ ] Can create tasks (FR23)
- [ ] Task has editable title (FR22)
- [ ] Can edit all task fields (FR22)
- [ ] Can delete task (FR24)
- [ ] Can add task to sprint (FR24)
- [ ] Can remove task from sprint (FR24)
- [ ] Can add comments (FR25)
- [ ] Comments update in real-time (FR25)
- [ ] Can filter tasks
- [ ] Task validation works (Normal/PO only)

### Phase 4 Checklist:
- [ ] Can create sprint (FR19 for normal, FR20 for Scrum Master)
- [ ] Sprint has editable fields (FR18)
- [ ] Can edit sprint duration (FR19, FR20)
- [ ] Countdown timer works
- [ ] Sprint progress displays correctly (FR21)
- [ ] All users see progress (FR21)
- [ ] Can add tasks to sprint
- [ ] Sprint auto-completes
- [ ] Sprint report shows correctly

### Phase 5 Checklist:
- [ ] All error messages clear (NFR03)
- [ ] All screens load <5 seconds (NFR02)
- [ ] Responsive on all screen sizes (NFR05)
- [ ] Uniform theme throughout (NFR04)
- [ ] All 25 FRs working
- [ ] All 5 NFRs satisfied
- [ ] App icon configured
- [ ] Splash screen works
- [ ] Performance optimized
- [ ] Documentation complete

---

## 🎯 IMPORTANT GUIDELINES

### Code Quality:
1. **Follow Clean Architecture**: Separate data, domain, presentation
2. **Use Freezed for models**: Immutable, generated code
3. **Use Riverpod correctly**: Providers for state, controllers for actions
4. **Write tests**: Unit tests for logic, widget tests for UI
5. **Handle errors**: Try-catch, user-friendly messages
6. **Document code**: Clear comments, README

### Firebase Best Practices:
1. **Security rules**: Proper authentication and authorization
2. **Indexes**: For complex queries
3. **Pagination**: For large lists
4. **Offline support**: Enable persistence
5. **Image optimization**: Compress before upload
6. **Real-time updates**: Use streams where needed

### UI/UX Best Practices:
1. **Loading states**: Always show progress
2. **Empty states**: Helpful messages and actions
3. **Error states**: Clear, actionable error messages
4. **Confirmation dialogs**: For destructive actions
5. **Responsive design**: Works on all devices
6. **Accessibility**: Semantic widgets, screen reader support

### Git Workflow:
1. **Commit often**: Small, logical commits
2. **Clear messages**: Descriptive commit messages
3. **Branch strategy**: feature/auth, feature/projects, etc.
4. **Code review**: Review before merging

---

## 📞 COMMUNICATION

### After Each Phase:
1. **Report completion**: List what was done
2. **Show screenshots**: Of new features
3. **Report issues**: Any blockers or problems
4. **Ask for approval**: Before starting next phase

### Questions Format:
- Be specific about the issue
- Include error messages if any
- Mention what you've tried
- Ask clear questions

---

## 🚀 LET'S BEGIN!

**You are now ready to start building Kaizen!**

Start with **Phase 1: Core Setup & Authentication**

Remember:
- Follow the structure exactly
- Don't skip any features
- Test thoroughly
- Ask if anything is unclear

**Good luck! Let's build something amazing! 🎉**
