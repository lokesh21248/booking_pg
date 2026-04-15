import '../../models/user_model.dart';
import '../services/supabase_service.dart';

class AuthRepository {
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final res = await SupabaseService.signUp(
      email: email, password: password, fullName: fullName,
    );
    if (res.user == null) throw Exception('Registration failed');

    // Create profile
    await SupabaseService.upsertProfile({
      'id': res.user!.id,
      'email': email,
      'full_name': fullName,
    });

    return UserModel(
      id: res.user!.id,
      email: email,
      fullName: fullName,
      createdAt: DateTime.now(),
    );
  }

  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final res = await SupabaseService.signIn(email: email, password: password);
    if (res.user == null) throw Exception('Invalid email or password');

    final profile = await SupabaseService.getProfile(res.user!.id);
    return UserModel.fromJson({
      'id': res.user!.id,
      'email': email,
      'full_name': profile?['full_name'] ?? fullNameFromMeta(res),
      'avatar_url': profile?['avatar_url'],
      'role': res.user!.userMetadata?['role'] ?? 'guest',
      'created_at': res.user!.createdAt,
    });
  }

  String fullNameFromMeta(dynamic res) =>
      res.user?.userMetadata?['full_name'] as String? ?? 'User';

  Future<void> signOut() async => SupabaseService.signOut();

  Future<UserModel?> getCurrentUser() async {
    final user = SupabaseService.currentUser;
    if (user == null) return null;
    try {
      final profile = await SupabaseService.getProfile(user.id);
      if (profile == null) return null;
      return UserModel.fromJson({
        'id': user.id,
        'email': user.email ?? '',
        ...profile,
      });
    } catch (_) {
      return null;
    }
  }

  Future<UserModel> updateProfile(String userId, {
    String? fullName,
    String? avatarUrl,
  }) async {
    await SupabaseService.upsertProfile({
      'id': userId,
      if (fullName  != null) 'full_name':  fullName,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
    });
    final profile = await SupabaseService.getProfile(userId);
    return UserModel.fromJson({'id': userId, 'email': '', ...?profile});
  }
}
