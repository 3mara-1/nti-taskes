class StatusModel {
  final String id;
  final String name;
  final String? avatarUrl;
  final DateTime statusTime;
  final bool isViewed;

  StatusModel({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.statusTime,
    this.isViewed = false,
  });

  // دالة لتحويل الوقت إلى نص
  String getFormattedTime() {
    final now = DateTime.now();
    final difference = now.difference(statusTime);

    if (difference.inMinutes < 1) {
      return 'Now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hr ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} day ago';
    } else {
      return '${statusTime.day}/${statusTime.month}/${statusTime.year}';
    }
  }

  static List<StatusModel> getSampleStatuses() {
    final now = DateTime.now();
    return [
      StatusModel(
        id: '1',
        name: 'John Smith',
        avatarUrl: 'https://i.pravatar.cc/150?img=3',
        statusTime: now.subtract(const Duration(hours: 1)),
      ),
      StatusModel(
        id: '2',
        name: 'Emily Johnson',
        avatarUrl: 'https://i.pravatar.cc/150?img=5',
        statusTime: now.subtract(const Duration(hours: 3)),
      ),
      // أضف المزيد من البيانات التجريبية هنا
    ];
  }
}
