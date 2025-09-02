import 'package:flutter/material.dart';
import 'package:whatsapp/feature/model/status_model.dart';

class StatusTile extends StatelessWidget {
  final StatusModel status;

  const StatusTile({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: Colors.grey.shade300,
        foregroundImage: status.avatarUrl != null
            ? NetworkImage(status.avatarUrl!)
            : null,
        child: status.avatarUrl == null
            ? const Icon(
                Icons.person,
                color: Colors.white70,
                size: 30,
              )
            : null,
      ),
      title: Text(
        status.name,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 17,
        ),
      ),
      subtitle: Text(
        status.getFormattedTime(),
        style: TextStyle(
          color: Colors.grey.shade400,
          fontSize: 14.5,
        ),
      ),
      onTap: () {
        // Navigate to status screen
      },
    );
  }
}


