import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../core/database/database_repository.dart';

class AuthRepository {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final DatabaseRepository _databaseRepository;

  AuthRepository({
    firebase_auth.FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
    required DatabaseRepository databaseRepository,
  })  : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        _databaseRepository = databaseRepository;

  // Stream of auth state changes
  Stream<firebase_auth.User?> get authStateChanges =>
      _firebaseAuth.authStateChanges();

  // Get current Firebase user
  firebase_auth.User? get currentFirebaseUser => _firebaseAuth.currentUser;

  // Sign in with email and password
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw Exception('Failed to sign in');
      }

      // Fetch or create user in local database
      return await _syncUserToLocal(credential.user!);
    } catch (e) {
      rethrow;
    }
  }

  // Sign up with email and password
  Future<UserModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw Exception('Failed to create account');
      }

      // Update display name
      await credential.user!.updateDisplayName(displayName);
      await credential.user!.reload();

      // Create user in Firestore
      final user = UserModel(
        id: credential.user!.uid,
        firebaseUid: credential.user!.uid,
        email: email,
        displayName: displayName,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _createUserInFirestore(user);

      // Sync to local database
      return await _syncUserToLocal(credential.user!);
    } catch (e) {
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  // Get current user
  Future<UserModel?> getCurrentUser() async {
    final firebaseUser = _firebaseAuth.currentUser;
    if (firebaseUser == null) return null;

    try {
      // Try to get from local database first
      final localUser = await _databaseRepository.getUserByFirebaseUid(
        firebaseUser.uid,
      );

      if (localUser != null) {
        return UserModel.fromJson(localUser);
      }

      // If not in local database, sync from Firestore
      return await _syncUserToLocal(firebaseUser);
    } catch (e) {
      print('Error getting current user: $e');
      return null;
    }
  }

  // Sync Firebase user to local database
  Future<UserModel> _syncUserToLocal(firebase_auth.User firebaseUser) async {
    try {
      // Check if user exists in local database
      final existingUser = await _databaseRepository.getUserByFirebaseUid(
        firebaseUser.uid,
      );

      final now = DateTime.now();

      if (existingUser != null) {
        // Update existing user
        final user = UserModel.fromJson(existingUser);
        final updatedUser = user.copyWith(
          email: firebaseUser.email ?? user.email,
          displayName: firebaseUser.displayName ?? user.displayName,
          updatedAt: now,
          lastSynced: now,
        );

        await _databaseRepository.updateUser(
          updatedUser.id,
          updatedUser.toJson(),
        );

        return updatedUser;
      } else {
        // Create new user in local database
        final user = UserModel(
          id: firebaseUser.uid,
          firebaseUid: firebaseUser.uid,
          email: firebaseUser.email!,
          displayName: firebaseUser.displayName,
          createdAt: now,
          updatedAt: now,
          lastSynced: now,
        );

        await _databaseRepository.insertUser(user.toJson());
        return user;
      }
    } catch (e) {
      print('Error syncing user to local: $e');
      rethrow;
    }
  }

  // Create user in Firestore
  Future<void> _createUserInFirestore(UserModel user) async {
    try {
      await _firestore.collection('users').doc(user.id).set({
        'firebase_uid': user.firebaseUid,
        'email': user.email,
        'display_name': user.displayName,
        'created_at': Timestamp.fromDate(user.createdAt),
        'updated_at': Timestamp.fromDate(user.updatedAt),
      });
    } catch (e) {
      print('Error creating user in Firestore: $e');
      rethrow;
    }
  }

  // Reset password
  Future<void> resetPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } catch (e) {
      rethrow;
    }
  }

  // Update display name
  Future<void> updateDisplayName({required String displayName}) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) throw Exception('No user signed in');

      await user.updateDisplayName(displayName);
      await user.reload();

      // Update in local database
      final localUser = await _databaseRepository.getUserByFirebaseUid(user.uid);
      if (localUser != null) {
        await _databaseRepository.updateUser(
          localUser['id'],
          {
            'display_name': displayName,
            'updated_at': DateTime.now().toIso8601String(),
          },
        );
      }

      // Update in Firestore
      await _firestore.collection('users').doc(user.uid).update({
        'display_name': displayName,
        'updated_at': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Update email
  Future<void> updateEmail({required String newEmail}) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) throw Exception('No user signed in');

      await user.updateEmail(newEmail);
      await user.reload();

      // Update in local database
      final localUser = await _databaseRepository.getUserByFirebaseUid(user.uid);
      if (localUser != null) {
        await _databaseRepository.updateUser(
          localUser['id'],
          {
            'email': newEmail,
            'updated_at': DateTime.now().toIso8601String(),
          },
        );
      }

      // Update in Firestore
      await _firestore.collection('users').doc(user.uid).update({
        'email': newEmail,
        'updated_at': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Delete account
  Future<void> deleteAccount() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) throw Exception('No user signed in');

      // Delete from Firestore
      await _firestore.collection('users').doc(user.uid).delete();

      // Delete from local database
      final localUser = await _databaseRepository.getUserByFirebaseUid(user.uid);
      if (localUser != null) {
        // Soft delete by clearing data
        await _databaseRepository.clearAllData();
      }

      // Delete Firebase auth account
      await user.delete();
    } catch (e) {
      rethrow;
    }
  }
}
