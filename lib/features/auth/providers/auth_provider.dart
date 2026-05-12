import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/app_models.dart';

/// Authentication state
enum AuthStatus { initial, authenticated, unauthenticated, loading }

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? error;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.error,
  });

  AuthState copyWith({AuthStatus? status, UserModel? user, String? error}) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  /// Sign in with phone number (sends OTP)
  Future<void> signInWithPhone(String phoneNumber) async {
    state = state.copyWith(status: AuthStatus.loading);
    try {
      // TODO: Firebase Phone Auth
      // await FirebaseAuth.instance.verifyPhoneNumber(
      //   phoneNumber: '+91$phoneNumber',
      //   verificationCompleted: (credential) { ... },
      //   verificationFailed: (e) { ... },
      //   codeSent: (verificationId, resendToken) { ... },
      //   codeAutoRetrievalTimeout: (verificationId) { ... },
      // );
      await Future.delayed(const Duration(seconds: 1)); // Simulate
      state = state.copyWith(status: AuthStatus.unauthenticated);
    } catch (e) {
      state = state.copyWith(status: AuthStatus.unauthenticated, error: e.toString());
    }
  }

  /// Verify OTP
  Future<bool> verifyOtp(String otp) async {
    state = state.copyWith(status: AuthStatus.loading);
    try {
      // TODO: Firebase OTP verification
      await Future.delayed(const Duration(seconds: 1)); // Simulate
      final user = UserModel(
        uid: 'user_001',
        name: 'Farmer Prajwal',
        phone: '9876543210',
        location: 'Hubli, Karnataka',
        primaryCrop: 'Rice',
        farmSize: '5.2 Acres',
      );
      state = state.copyWith(status: AuthStatus.authenticated, user: user);
      return true;
    } catch (e) {
      state = state.copyWith(status: AuthStatus.unauthenticated, error: e.toString());
      return false;
    }
  }

  /// Sign in with Google
  Future<void> signInWithGoogle() async {
    state = state.copyWith(status: AuthStatus.loading);
    try {
      // TODO: Google Sign-In + Firebase
      await Future.delayed(const Duration(seconds: 1));
      final user = UserModel(
        uid: 'google_001',
        name: 'Farmer Prajwal',
        phone: '9876543210',
        email: 'prajwal@gmail.com',
      );
      state = state.copyWith(status: AuthStatus.authenticated, user: user);
    } catch (e) {
      state = state.copyWith(status: AuthStatus.unauthenticated, error: e.toString());
    }
  }

  /// Continue as guest
  void continueAsGuest() {
    final user = UserModel(
      uid: 'guest',
      name: 'Guest Farmer',
      phone: '',
    );
    state = state.copyWith(status: AuthStatus.authenticated, user: user);
  }

  /// Sign out
  Future<void> signOut() async {
    // TODO: Firebase sign out
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

/// Auth provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

/// Convenience accessor for current user
final currentUserProvider = Provider<UserModel?>((ref) {
  return ref.watch(authProvider).user;
});

/// Check if user is authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).status == AuthStatus.authenticated;
});
