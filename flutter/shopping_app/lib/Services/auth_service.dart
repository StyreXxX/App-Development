import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  // Sign Up
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String fullName,
    required String country,
    required String address,
  }) async {
    return await supabase.auth.signUp(
      email: email,
      password: password,
      data: {
        'full_name': fullName,
        'country': country,
        'address': address,
      },
    );
  }

  // Sign In
  Future<AuthResponse> signIn(String email, String password) async {
    return await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Sign Out
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }


  //Send the OTP to the user's email
  Future<void> sendPasswordResetOtp(String email) async {
    await supabase.auth.resetPasswordForEmail(email);
  }

  //Verify the 6-digit OTP
  Future<AuthResponse> verifyPasswordResetOtp(String email, String otp) async {
    return await supabase.auth.verifyOTP(
      email: email,
      token: otp,
      type: OtpType.recovery, 
    );
  }

  //Update the password (User must be verified/logged in via OTP first)
  Future<UserResponse> updatePassword(String newPassword) async {
    return await supabase.auth.updateUser(
      UserAttributes(password: newPassword),
    );
  }
}