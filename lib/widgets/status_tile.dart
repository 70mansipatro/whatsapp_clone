import 'package:flutter/material.dart';

class StatusTile extends StatelessWidget {
  final String name;
  final String time;
  final String profileUrl;
  final VoidCallback onTap;

  const StatusTile({
    Key? key,
    required this.name,
    required this.time,
    required this.profileUrl,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundImage: NetworkImage(profileUrl),
        radius: 25,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.green,
              width: 2,
            ),
          ),
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      subtitle: Text(
        time,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}
