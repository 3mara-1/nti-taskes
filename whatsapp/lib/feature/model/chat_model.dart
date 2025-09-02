class ChatModel {
  final String id;
  final String name;
  final String? avatarUrl;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;
  final bool isOnline;

  ChatModel({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isOnline = false,
  });

  // Factory constructor for creating ChatModel from JSON
  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'],
      name: json['name'],
      avatarUrl: json['avatarUrl'] ?? 'https://i.pravatar.cc/150?img=1',
      lastMessage: json['lastMessage'],
      lastMessageTime: DateTime.parse(json['lastMessageTime']),
      unreadCount: json['unreadCount'] ?? 0,
      isOnline: json['isOnline'] ?? false,
    );
  }

  // Convert ChatModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatarUrl': avatarUrl,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime.toIso8601String(),
      'unreadCount': unreadCount,
      'isOnline': isOnline,
    };
  }

  // Static method to get sample data (English content + real images)
  static List<ChatModel> getSampleChats() {
    final now = DateTime.now();
    return [
      ChatModel(
        id: '1',
        name: 'John Smith',
        avatarUrl: 'https://i.pravatar.cc/150?img=3',
        lastMessage: 'Hi, how are you doing?',
        lastMessageTime: now.subtract(const Duration(minutes: 5)),
        unreadCount: 2,
        isOnline: true,
      ),
      ChatModel(
        id: '2',
        name: 'Emily Johnson',
        avatarUrl: 'https://i.pravatar.cc/150?img=5',
        lastMessage: 'Thanks for your help!',
        lastMessageTime: now.subtract(const Duration(minutes: 15)),
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '3',
        name: 'Michael Brown',
        avatarUrl: 'https://i.pravatar.cc/150?img=7',
        lastMessage: 'Can we meet tomorrow?',
        lastMessageTime: now.subtract(const Duration(hours: 1)),
        unreadCount: 1,
        isOnline: true,
      ),
      ChatModel(
        id: '4',
        name: 'Sarah Davis',
        avatarUrl: 'https://i.pravatar.cc/150?img=10',
        lastMessage: 'Files sent successfully',
        lastMessageTime: now.subtract(const Duration(hours: 2)),
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '5',
        name: 'David Wilson',
        avatarUrl: 'https://i.pravatar.cc/150?img=12',
        lastMessage: 'See you later!',
        lastMessageTime: now.subtract(const Duration(hours: 3)),
        unreadCount: 3,
        isOnline: true,
      ),
      ChatModel(
        id: '6',
        name: 'Jessica Lee',
        avatarUrl: 'https://i.pravatar.cc/150?img=15',
        lastMessage: 'Great! I will review the details',
        lastMessageTime: now.subtract(const Duration(days: 1)),
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '7',
        name: 'Robert Taylor',
        avatarUrl: 'https://i.pravatar.cc/150?img=18',
        lastMessage: 'Yes, I will be there on time',
        lastMessageTime: now.subtract(const Duration(days: 1)),
        unreadCount: 1,
        isOnline: true,
      ),
      ChatModel(
        id: '8',
        name: 'Lisa Martinez',
        avatarUrl: 'https://i.pravatar.cc/150?img=20',
        lastMessage: 'Thank you so much!',
        lastMessageTime: now.subtract(const Duration(days: 2)),
        unreadCount: 0,
        isOnline: false,
      ),
    ];
  }

  // Method to format last message time
  String getFormattedTime() {
    final now = DateTime.now();
    final difference = now.difference(lastMessageTime);

    if (difference.inMinutes < 1) {
      return 'Now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'min' : 'mins'}';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hr' : 'hrs'}';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days ${days == 1 ? 'day' : 'days'}';
    } else {
      return '${lastMessageTime.day}/${lastMessageTime.month}';
    }
  }

  // copyWith method for immutable updates
  ChatModel copyWith({
    String? id,
    String? name,
    String? avatarUrl,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
    bool? isOnline,
  }) {
    return ChatModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  // Equality and hashing
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
