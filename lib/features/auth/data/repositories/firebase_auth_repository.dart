import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/auth/domain/entities/user.dart';
import 'package:workout_tracker/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:workout_tracker/features/auth/data/models/user_model.dart';

class FirebaseAuthRepository implements IAuthRepository {
  final fb.FirebaseAuth _firebaseAuth;

  FirebaseAuthRepository(this._firebaseAuth);

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = _mapFirebaseUserToUser(userCredential.user!);
      return Right(user);
    } on fb.FirebaseAuthException catch (e) {
      return Left(AuthenticationFailure(_getErrorMessage(e.code)));
    } catch (e) {
      return Left(UnknownFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, User>> register(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user?.updateDisplayName(displayName);
      await userCredential.user?.reload();

      final user = _mapFirebaseUserToUser(userCredential.user!);
      return Right(user);
    } on fb.FirebaseAuthException catch (e) {
      return Left(AuthenticationFailure(_getErrorMessage(e.code)));
    } catch (e) {
      return Left(UnknownFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _firebaseAuth.signOut();
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure('Failed to logout'));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final fbUser = _firebaseAuth.currentUser;
      if (fbUser == null) {
        return Left(AuthenticationFailure('No user logged in'));
      }

      final user = _mapFirebaseUserToUser(fbUser);
      return Right(user);
    } catch (e) {
      return Left(UnknownFailure('Failed to get current user'));
    }
  }

  @override
  Future<Either<Failure, bool>> isUserLoggedIn() async {
    try {
      final isLoggedIn = _firebaseAuth.currentUser != null;
      return Right(isLoggedIn);
    } catch (e) {
      return Left(UnknownFailure('Failed to check auth status'));
    }
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return const Right(null);
    } on fb.FirebaseAuthException catch (e) {
      return Left(AuthenticationFailure(_getErrorMessage(e.code)));
    } catch (e) {
      return Left(UnknownFailure('Failed to send reset email'));
    }
  }

  /// Maps Firebase User to domain User entity
  User _mapFirebaseUserToUser(fb.User fbUser) {
    return UserModel(
      uid: fbUser.uid,
      displayName: fbUser.displayName ?? 'User',
      email: fbUser.email ?? '',
      photoUrl: fbUser.photoURL,
      createdAt: fbUser.metadata.creationTime ?? DateTime.now(),
    );
  }

  /// Maps Firebase error codes to user-friendly messages
  String _getErrorMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-not-found':
        return 'User not found';
      case 'wrong-password':
        return 'Wrong password';
      case 'weak-password':
        return 'Password is too weak';
      case 'email-already-in-use':
        return 'Email already in use';
      case 'operation-not-allowed':
        return 'Operation not allowed';
      case 'user-disabled':
        return 'User account is disabled';
      default:
        return 'Authentication failed';
    }
  }
}
