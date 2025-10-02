import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.people_alt_outlined)),
            title: const Text("Chatea con la IA"),
            subtitle: const Text("Usando su modo Flash!"),
            onTap: () => context.push("/basic-prompt"),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.chat)),
            title: const Text("Chat conversacional"),
            subtitle: const Text("Manten conversaciones!"),
            onTap: () => context.push("/history-chat"),
          ),
        ],
      ),
    );
  }
}
