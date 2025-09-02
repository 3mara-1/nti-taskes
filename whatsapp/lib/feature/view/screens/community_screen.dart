import 'package:flutter/material.dart';
import 'package:whatsapp/feature/model/community_model.dart';
import 'package:whatsapp/feature/view/widgets/community_tile.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final communities = CommunityModel.getSampleCommunities();
    return Scaffold(
      backgroundColor: const Color(0xFF111B21),
      body: ListView.builder(
        itemCount: communities.length,
        itemBuilder: (context, index) {
          return CommunityTile(community: communities[index]);
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF25D366),
        onPressed: () {},
        child: const Icon(Icons.group_add, color: Colors.white),
      ),
    );
  }
}
