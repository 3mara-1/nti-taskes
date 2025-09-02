import 'package:flutter/material.dart';
import 'package:whatsapp/feature/model/chat_model.dart';

// تعريف الألوان الأساسية
const Color whatsappPrimary = Color(0xFF075E54);
const Color whatsappDark = Color(0xFF128C7E);
const Color whatsappLightDark = Color(0xFF1F2C34);
const Color whatsappDividers = Color(0xFF2A3942);
const Color whatsappGreen = Color(0xFF25D366);
const Color whatsappTextGrey = Color(0xFF8696A0);
const Color whatsappTimeGrey = Color(0xFF667781);

class ChatsBody extends StatefulWidget {
  const ChatsBody({super.key});

  @override
  State<ChatsBody> createState() => _ChatsBodyState();
}

class _ChatsBodyState extends State<ChatsBody> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  List<ChatModel> allChats = [];
  List<ChatModel> filteredChats = [];

  @override
  void initState() {
    super.initState();
    allChats = ChatModel.getSampleChats();
    filteredChats = allChats;
    _searchController.addListener(_filterChats);
  }

  void _filterChats() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      filteredChats = allChats
          .where((chat) =>
              chat.name.toLowerCase().contains(query) ||
              chat.lastMessage.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterChats);
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildChatTile(ChatModel chat) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 6.0,
      ),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey.shade300,
            foregroundImage: chat.avatarUrl != null
                ? NetworkImage(chat.avatarUrl!)
                : null,
            child: chat.avatarUrl == null
                ? const Icon(
                    Icons.person,
                    color: Colors.white70,
                    size: 30,
                  )
                : null,
          ),
          if (chat.isOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: whatsappGreen,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: whatsappLightDark,
                    width: 2.5,
                  ),
                ),
              ),
            ),
        ],
      ),
      title: Text(
        chat.name,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 17,
        ),
      ),
      subtitle: Text(
        chat.lastMessage,
        style: TextStyle(
          color: whatsappTextGrey,
          fontSize: 14.5,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            chat.getFormattedTime(),
            style: TextStyle(
              color: chat.unreadCount > 0 ? whatsappGreen : whatsappTimeGrey,
              fontSize: 12,
            ),
          ),
          if (chat.unreadCount > 0)
            Container(
              margin: const EdgeInsets.only(top: 6),
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 1,
              ),
              decoration: const BoxDecoration(
                color: whatsappGreen,
                shape: BoxShape.circle,
              ),
              child: Text(
                chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(chat: chat),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (filteredChats.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.forum_outlined,
                size: 100,
                color: whatsappTextGrey,
              ),
              const SizedBox(height: 24),
              Text(
                'No chats yet',
                style: TextStyle(
                  color: whatsappTextGrey,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'When you start a new conversation, it will appear here',
                style: TextStyle(
                  color: whatsappTextGrey,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          allChats = ChatModel.getSampleChats();
          filteredChats = allChats;
        });
      },
      color: whatsappGreen,
      backgroundColor: Colors.white,
      child: ListView.separated(
        controller: _scrollController,
        itemCount: filteredChats.length + 1,
        separatorBuilder: (context, index) {
          if (index == 0) return const SizedBox.shrink();
          return const Divider(
            height: 0,
            thickness: 0.5,
            color: whatsappDividers,
            indent: 72,
            endIndent: 16,
          );
        },
        itemBuilder: (context, index) {
          if (index == 0) {
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF2A3942),
                  hintText: 'Search or start new chat',
                  hintStyle: TextStyle(
                    color: whatsappTextGrey,
                    fontSize: 15,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: whatsappTextGrey,
                    size: 22,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.clear,
                            color: whatsappTextGrey,
                            size: 20,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            FocusScope.of(context).unfocus();
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            );
          }
          return _buildChatTile(filteredChats[index - 1]);
        },
      ),
      
    );
  }
}

// شاشة المحادثة (مثال بسيط)
class ChatScreen extends StatelessWidget {
  final ChatModel chat;

  const ChatScreen({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(chat.name),
        backgroundColor: whatsappLightDark,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        color: Colors.grey.shade100,
        child: const Center(
          child: Text('Chat Screen'),
        ),
      ),
    );
  }
}
