class CommunityModel {
  final String id;
  final String name;
  final String? avatarUrl;
  final String lastMessage;
  final DateTime lastMessageTime;

  CommunityModel({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.lastMessage,
    required this.lastMessageTime,
  });

  // دالة لتحويل الوقت إلى نص
  String getFormattedTime() {
    final now = DateTime.now();
    final difference = now.difference(lastMessageTime);

    if (difference.inMinutes < 1) {
      return 'Now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hr';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} day';
    } else {
      return '${lastMessageTime.day}/${lastMessageTime.month}';
    }
  }

  static List<CommunityModel> getSampleCommunities() {
    final now = DateTime.now();
    return [
      CommunityModel(
        id: '1',
        name: 'Flutter Developers',
        avatarUrl: 'https://i.pravatar.cc/150?img=5',
        lastMessage: 'New Flutter update!',
        lastMessageTime: now.subtract(const Duration(hours: 2)),
      ),
      // ... (أضف المزيد)
    ];
  }
}
