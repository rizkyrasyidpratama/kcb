import 'package:flutter/material.dart';

class OfficialTile extends StatelessWidget {
  const OfficialTile({required this.name, required this.role, super.key});

  final String name;
  final String role;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(name),
        subtitle: Text(role),
        trailing: const Icon(Icons.phone_outlined),
      ),
    );
  }
}
