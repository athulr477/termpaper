import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../core/constants/firebase_constants.dart';
import '../../data/models/user_model.dart';
import '../../../profile/presentation/providers/profile_controller.dart';
import '../../../projects/presentation/providers/project_list_provider.dart';
import 'auth_state_provider.dart';
import 'google_registration_provider.dart';

/// Auth actions controller using Riverpod AsyncNotifier
///
/// Handles: signIn, signUp, signOut, resetPassword
/// Loading states and error handling built-in
///
/// Uses non-AutoDispose so the notifier survives auth navigation transitions
/// (login/register → home redirect) without being disposed mid-Future.
class AuthController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// FR02: Sign in with email and password
  Future<bool> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update last login time
      final userId = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(userId)
          .update({
        FirebaseConstants.fieldLastLoginAt: FieldValue.serverTimestamp(),
      });

      // Force re-fetch of user document
      ref.invalidate(currentUserProvider);

      debugPrint('[Auth] Email sign-in successful: uid=$userId, email=$email');

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR01: Register normal user with email and password
  Future<bool> registerNormalUser({
    required String email,
    required String password,
    required String name,
    required String surname,
  }) async {
    state = const AsyncLoading();
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = UserModel(
        id: credential.user!.uid,
        email: email,
        name: name,
        surname: surname,
        userType: UserType.normal,
        projectIds: [],
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );

      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.id)
          .set(user.toJson());

      // Invalidate so currentUserProvider re-fetches the newly created doc
      ref.invalidate(currentUserProvider);

      debugPrint('[Auth] Normal user registered: uid=${user.id}, '
          'userType=${user.userType.name}, email=${user.email}');

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR01: Register scrum team user with email, password, and role
  Future<bool> registerScrumUser({
    required String email,
    required String password,
    required String name,
    required String surname,
    required ScrumRole role,
  }) async {
    state = const AsyncLoading();
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = UserModel(
        id: credential.user!.uid,
        email: email,
        name: name,
        surname: surname,
        userType: UserType.scrumTeam,
        scrumRole: role,
        projectIds: [],
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );

      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.id)
          .set(user.toJson());

      // Invalidate so currentUserProvider re-fetches the newly created doc
      ref.invalidate(currentUserProvider);

      debugPrint('[Auth] Scrum user registered: uid=${user.id}, '
          'userType=${user.userType.name}, scrumRole=${role.name}, '
          'email=${user.email}');

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR03: Sign in with Google
  ///
  /// Two-phase flow:
  /// - If user already has a Firestore document → sign in normally.
  /// - If not → store Google credentials & profile data in
  ///   [googleRegistrationDataProvider] and return 'new' so the UI
  ///   can navigate to the registration flow.
  ///
  /// Returns: 'existing' | 'new' | null (cancelled / error).
  Future<String?> signInWithGoogle() async {
    state = const AsyncLoading();
    try {
      final googleSignIn = GoogleSignIn(
        serverClientId:
            '799789394566-mr5ueh0gg22jamgs4n09rcac14sfo4mg.apps.googleusercontent.com',
      );

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        state = const AsyncData(null);
        return null; // user cancelled
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Check if a Firestore user doc already exists (by email)
      final existingDocs = await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .where(FirebaseConstants.fieldEmail, isEqualTo: googleUser.email)
          .limit(1)
          .get();

      if (existingDocs.docs.isNotEmpty) {
        // ── Existing user → normal sign-in ──
        await FirebaseAuth.instance.signInWithCredential(credential);

        final existingDocId = existingDocs.docs.first.id;
        await FirebaseFirestore.instance
            .collection(FirebaseConstants.usersCollection)
            .doc(existingDocId)
            .update({
          FirebaseConstants.fieldLastLoginAt: FieldValue.serverTimestamp(),
        });

        // Force re-fetch of user document
        ref.invalidate(currentUserProvider);

        final existingData = existingDocs.docs.first.data();
        debugPrint('[Auth] Google sign-in (existing): uid=$existingDocId, '
            'userType=${existingData['userType']}, '
            'scrumRole=${existingData['scrumRole']}, '
            'email=${googleUser.email}');

        state = const AsyncData(null);
        return 'existing';
      } else {
        // ── New user → store data for registration, do NOT sign in yet ──
        final nameParts =
            googleUser.displayName?.split(' ') ?? ['', ''];

        ref.read(googleRegistrationDataProvider.notifier).state =
            GoogleRegistrationData(
          email: googleUser.email,
          name: nameParts.first,
          surname:
              nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
          photoUrl: googleUser.photoUrl,
          credential: credential,
        );

        // Sign out of Google so auth state stays null
        await googleSignIn.signOut();

        state = const AsyncData(null);
        return 'new';
      }
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return null;
    }
  }

  /// FR03 + FR01: Complete Google registration as Normal user.
  ///
  /// Links an email/password credential for dual-auth, then creates
  /// the Firestore user document.
  Future<bool> completeGoogleRegistrationNormal({
    required String password,
    required String name,
    required String surname,
  }) async {
    state = const AsyncLoading();
    try {
      final googleData = ref.read(googleRegistrationDataProvider);
      if (googleData == null) {
        throw Exception('No pending Google registration data');
      }

      // 1. Sign in with the stored Google credential
      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(
        googleData.credential,
      );

      // 2. Link email + password so the user can also sign in with email
      try {
        final emailCred = EmailAuthProvider.credential(
          email: googleData.email,
          password: password,
        );
        await userCredential.user!.linkWithCredential(emailCred);
      } on FirebaseAuthException catch (_) {
        // If linking fails (e.g. provider already linked) continue –
        // the Google credential is still valid.
      }

      // 3. Create the Firestore user document
      final user = UserModel(
        id: userCredential.user!.uid,
        email: googleData.email,
        name: name,
        surname: surname,
        photoUrl: googleData.photoUrl,
        userType: UserType.normal,
        projectIds: [],
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );

      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.id)
          .set(user.toJson());

      // 4. Clear pending data & refresh user provider
      ref.read(googleRegistrationDataProvider.notifier).state = null;
      ref.invalidate(currentUserProvider);

      debugPrint('[Auth] Google normal registration complete: uid=${user.id}, '
          'userType=${user.userType.name}, email=${user.email}');

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR03 + FR01: Complete Google registration as Scrum Team user.
  Future<bool> completeGoogleRegistrationScrum({
    required String password,
    required String name,
    required String surname,
    required ScrumRole role,
  }) async {
    state = const AsyncLoading();
    try {
      final googleData = ref.read(googleRegistrationDataProvider);
      if (googleData == null) {
        throw Exception('No pending Google registration data');
      }

      // 1. Sign in with the stored Google credential
      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(
        googleData.credential,
      );

      // 2. Link email + password
      try {
        final emailCred = EmailAuthProvider.credential(
          email: googleData.email,
          password: password,
        );
        await userCredential.user!.linkWithCredential(emailCred);
      } on FirebaseAuthException catch (_) {
        // continue if linking fails
      }

      // 3. Create the Firestore user document
      final user = UserModel(
        id: userCredential.user!.uid,
        email: googleData.email,
        name: name,
        surname: surname,
        photoUrl: googleData.photoUrl,
        userType: UserType.scrumTeam,
        scrumRole: role,
        projectIds: [],
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );

      await FirebaseFirestore.instance
          .collection(FirebaseConstants.usersCollection)
          .doc(user.id)
          .set(user.toJson());

      // 4. Clear pending data & refresh user provider
      ref.read(googleRegistrationDataProvider.notifier).state = null;
      ref.invalidate(currentUserProvider);

      debugPrint('[Auth] Google scrum registration complete: uid=${user.id}, '
          'userType=${user.userType.name}, scrumRole=${role.name}, '
          'email=${user.email}');

      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// FR04: Reset password
  Future<bool> resetPassword(String email) async {
    state = const AsyncLoading();
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      state = const AsyncData(null);
      return true;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    state = const AsyncLoading();
    try {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn(
        serverClientId: '799789394566-mr5ueh0gg22jamgs4n09rcac14sfo4mg.apps.googleusercontent.com',
      ).signOut();

      // Invalidate all user-scoped providers to prevent stale data
      ref.invalidate(currentUserProvider);
      ref.invalidate(projectListProvider);
      ref.invalidate(userProfileProvider);
      ref.read(currentProjectProvider.notifier).state = null;

      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

/// Provider for auth controller
final authControllerProvider =
    AsyncNotifierProvider<AuthController, void>(
  () => AuthController(),
);
