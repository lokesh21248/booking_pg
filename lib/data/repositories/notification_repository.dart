import '../../models/user_model.dart';
import '../../models/notification_model.dart';
import '../services/supabase_service.dart';

class NotificationRepository {
  Future<List<NotificationModel>> getNotifications(String userId) async {
    final data = await SupabaseService.getNotifications(userId);
    return data.map(NotificationModel.fromJson).toList();
  }

  Future<int> getUnreadCount(String userId) async {
    return SupabaseService.getUnreadCount(userId);
  }

  Future<void> markAsRead(String id) async {
    await SupabaseService.markNotificationRead(id);
  }
}
