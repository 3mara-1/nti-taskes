import 'package:flutter/material.dart';
import 'package:whatsapp/feature/model/status_model.dart';
import 'package:whatsapp/feature/view/widgets/status_tile.dart';

class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final statuses = StatusModel.getSampleStatuses();
    return Scaffold(
      backgroundColor: const Color(0xFF111B21),
      body: Column(
        children: [
          ListTile(
            leading: Stack(
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=1'),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: const Color(0xFF25D366),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF111B21),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 15,
                    ),
                  ),
                ),
              ],
            ),
            title: const Text(
              'My Status',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
              ),
            ),
            subtitle: const Text(
              'Tap to add status update',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),
          const Divider(
            color: Color(0xFF2A3942),
            indent: 72,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Recent updates',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: statuses.length,
              itemBuilder: (context, index) {
                return StatusTile(status: statuses[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
