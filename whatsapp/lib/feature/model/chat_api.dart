import 'package:dio/dio.dart';
import 'package:whatsapp/feature/model/chat_model.dart';

class ChatService {
  static const String baseUrl = 'http://localhost:3000/api';
  
  // Dio instance مع الإعدادات الافتراضية
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  ));

  // إعداد interceptors للتعامل مع الأخطاء والـ logging
  static void setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print('REQUEST[${options.method}] => PATH: ${options.path}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          print('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
          handler.next(response);
        },
        onError: (error, handler) {
          print('ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}');
          handler.next(error);
        },
      ),
    );
  }

  static Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Connection timeout');
      case DioExceptionType.receiveTimeout:
        return Exception('Receive timeout');
      case DioExceptionType.badResponse:
        switch (error.response?.statusCode) {
          case 400:
            return Exception('Bad request: ${error.response?.data}');
          case 401:
            return Exception('Unauthorized');
          case 403:
            return Exception('Forbidden');
          case 404:
            return Exception('Not found');
          case 500:
            return Exception('Internal server error');
          default:
            return Exception('Server error: ${error.response?.statusCode}');
        }
      case DioExceptionType.cancel:
        return Exception('Request cancelled');
      case DioExceptionType.unknown:
        return Exception('Network error: ${error.message}');
      default:
        return Exception('Unknown error occurred');
    }
  }

  // 1. الحصول على جميع الدردشات
  static Future<ChatResponse> getChats({
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
      };
      
      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      final response = await _dio.get(
        '/chats',
        queryParameters: queryParams,
      );

      return ChatResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error loading chats: $e');
    }
  }

  // 2. الحصول على دردشة معينة
  static Future<ChatModel> getChatById(String chatId) async {
    try {
      final response = await _dio.get('/chats/$chatId');
      return ChatModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('Chat not found');
      }
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error loading chat: $e');
    }
  }

  // 3. الحصول على رسائل دردشة معينة
  static Future<MessageResponse> getChatMessages(
    String chatId, {
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final response = await _dio.get(
        '/chats/$chatId/messages',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );

      return MessageResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error loading messages: $e');
    }
  }

  // 4. إرسال رسالة جديدة
  static Future<MessageModel> sendMessage(
    String chatId,
    String text, {
    String messageType = 'text',
  }) async {
    try {
      final response = await _dio.post(
        '/chats/$chatId/messages',
        data: {
          'text': text,
          'messageType': messageType,
        },
      );

      return MessageModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw Exception('Message text is required');
      }
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error sending message: $e');
    }
  }

  // 5. تحديث حالة القراءة
  static Future<bool> markChatAsRead(String chatId) async {
    try {
      final response = await _dio.put('/chats/$chatId/read');
      return response.statusCode == 200;
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error marking chat as read: $e');
    }
  }

  // 6. تحديث حالة الكتابة
  static Future<bool> updateTypingStatus(String chatId, bool isTyping) async {
    try {
      final response = await _dio.put(
        '/chats/$chatId/typing',
        data: {'isTyping': isTyping},
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error updating typing status: $e');
    }
  }

  // 7. البحث في الرسائل
  static Future<List<SearchResult>> searchMessages(String query) async {
    try {
      final response = await _dio.get(
        '/search/messages',
        queryParameters: {'query': query},
      );

      final List<dynamic> results = response.data['data'];
      return results.map((item) => SearchResult.fromJson(item)).toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw Exception('Search query is required');
      }
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error searching messages: $e');
    }
  }

  // 8. الحصول على إحصائيات
  static Future<ChatStats> getStats() async {
    try {
      final response = await _dio.get('/stats');
      return ChatStats.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error loading stats: $e');
    }
  }

  // 9. إنشاء دردشة جديدة
  static Future<ChatModel> createChat({
    required String name,
    required String phoneNumber,
    String? avatarUrl,
  }) async {
    try {
      final response = await _dio.post(
        '/chats',
        data: {
          'name': name,
          'phoneNumber': phoneNumber,
          'avatarUrl': avatarUrl,
        },
      );

      return ChatModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw Exception('Name and phone number are required');
      }
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error creating chat: $e');
    }
  }

  // 10. حذف دردشة
  static Future<bool> deleteChat(String chatId) async {
    try {
      final response = await _dio.delete('/chats/$chatId');
      return response.statusCode == 200;
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error deleting chat: $e');
    }
  }

  // 11. رفع ملف (إضافة جديدة)
  static Future<String> uploadFile(String filePath) async {
    try {
      String fileName = filePath.split('/').last;
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(filePath, filename: fileName),
      });

      final response = await _dio.post('/upload', data: formData);
      return response.data['fileUrl'];
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Error uploading file: $e');
    }
  }

  // 12. إلغاء الطلب
  // static void cancelRequests() {
  //   _dio.interceptors.requestLock.clear();
  //   _dio.interceptors.responseLock.clear();
  // }

  // 13. تحديث التوكن (للمصادقة)
  static void updateAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  // 14. إزالة التوكن
  static void removeAuthToken() {
    _dio.options.headers.remove('Authorization');
  }
}



// كلاسات للاستجابات
class ChatResponse {
  final bool success;
  final List<ChatModel> data;
  final Pagination pagination;

  ChatResponse({
    required this.success,
    required this.data,
    required this.pagination,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      success: json['success'] ?? true,
      data: (json['data'] as List)
          .map((item) => ChatModel.fromJson(item))
          .toList(),
      pagination: Pagination.fromJson(json['pagination']),
    );
  }
}

class MessageResponse {
  final bool success;
  final List<MessageModel> data;
  final Pagination pagination;

  MessageResponse({
    required this.success,
    required this.data,
    required this.pagination,
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) {
    return MessageResponse(
      success: json['success'] ?? true,
      data: (json['data'] as List)
          .map((item) => MessageModel.fromJson(item))
          .toList(),
      pagination: Pagination.fromJson(json['pagination']),
    );
  }
}

class Pagination {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final bool hasNext;
  final bool hasPrev;

  Pagination({
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.hasNext,
    required this.hasPrev,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['currentPage'] ?? 1,
      totalPages: json['totalPages'] ?? 1,
      totalItems: json['totalChats'] ?? json['totalMessages'] ?? 0,
      hasNext: json['hasNext'] ?? false,
      hasPrev: json['hasPrev'] ?? false,
    );
  }
}

class MessageModel {
  final String id;
  final String chatId;
  final String senderId;
  final String text;
  final DateTime timestamp;
  final bool isRead;
  final String messageType;

  MessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.text,
    required this.timestamp,
    required this.isRead,
    required this.messageType,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] ?? '',
      chatId: json['chatId'] ?? '',
      senderId: json['senderId'] ?? '',
      text: json['text'] ?? '',
      timestamp: DateTime.tryParse(json['timestamp'] ?? '') ?? DateTime.now(),
      isRead: json['isRead'] ?? false,
      messageType: json['messageType'] ?? 'text',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chatId': chatId,
      'senderId': senderId,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'messageType': messageType,
    };
  }
}

class SearchResult {
  final ChatModel chat;
  final List<MessageModel> messages;

  SearchResult({
    required this.chat,
    required this.messages,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    return SearchResult(
      chat: ChatModel.fromJson(json['chat']),
      messages: (json['messages'] as List)
          .map((item) => MessageModel.fromJson(item))
          .toList(),
    );
  }
}

class ChatStats {
  final int totalChats;
  final int totalUnreadMessages;
  final int onlineUsers;
  final int totalMessages;

  ChatStats({
    required this.totalChats,
    required this.totalUnreadMessages,
    required this.onlineUsers,
    required this.totalMessages,
  });

  factory ChatStats.fromJson(Map<String, dynamic> json) {
    return ChatStats(
      totalChats: json['totalChats'] ?? 0,
      totalUnreadMessages: json['totalUnreadMessages'] ?? 0,
      onlineUsers: json['onlineUsers'] ?? 0,
      totalMessages: json['totalMessages'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalChats': totalChats,
      'totalUnreadMessages': totalUnreadMessages,
      'onlineUsers': onlineUsers,
      'totalMessages': totalMessages,
    };
  }
}