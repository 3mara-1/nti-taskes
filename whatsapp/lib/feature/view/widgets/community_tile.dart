import 'package:flutter/material.dart';
import 'package:whatsapp/feature/model/community_model.dart';

class CommunityTile extends StatelessWidget {
  final CommunityModel community;

  const CommunityTile({super.key, required this.community});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: Colors.grey.shade300,
        foregroundImage: community.avatarUrl != null
            ? NetworkImage(community.avatarUrl!)
            : null,
        child: community.avatarUrl == null
            ? const Icon(
                Icons.group,
                color: Colors.white70,
                size: 30,
              )
            : null,
      ),
      title: Text(
        community.name,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 17,
        ),
      ),
      subtitle: Text(
        community.lastMessage,
        style: TextStyle(
          color: Colors.grey.shade400,
          fontSize: 14.5,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        community.getFormattedTime(),
        style: TextStyle(
          color: Colors.grey.shade400,
          fontSize: 12,
        ),
      ),
      onTap: () {
        // Navigate to community screen
      },
    );
  }
}
