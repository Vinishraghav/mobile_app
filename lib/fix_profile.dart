import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../core/services/user_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Get current user
  final user = FirebaseAuth.instance.currentUser;
  
  if (user != null) {
    print(' Current user: ${user.email}');
    
    // Create user service
    final userService = UserService();
    
    // Check if profile exists
    final exists = await userService.userProfileExists(user.uid);
    
    if (!exists) {
      print(' Profile does not exist. Creating...');
      
      // Create profile
      await userService.createUserProfile(
        userId: user.uid,
        email: user.email ?? 'unknown@email.com',
        name: user.email?.split('@')[0] ?? 'User',
      );
      
      print(' Profile created successfully!');
    } else {
      print(' Profile already exists!');
    }
  } else {
    print(' No user logged in');
  }
}
