
import 'package:flutter/material.dart';

void main() {
  runApp(const XyncApp());
}

class XyncApp extends StatelessWidget {
  const XyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XYNC AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090914),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8657FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const XyncHome(),
    );
  }
}

class XyncHome extends StatefulWidget {
  const XyncHome({super.key});

  @override
  State<XyncHome> createState() => _XyncHomeState();
}

class _XyncHomeState extends State<XyncHome> {
  final controller = TextEditingController();
  final messages = <Map<String, String>>[];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({'role': 'user', 'text': text});
      messages.add({
        'role': 'assistant',
        'text': 'Pesan diterima. Koneksi backend AI sedang disiapkan.'
      });
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'XYNC AI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() => messages.clear());
            },
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome, size: 42),
                  SizedBox(height: 12),
                  Text('XYNC AI',
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('AI Assistant'),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text('New Chat'),
              onTap: () {
                setState(() => messages.clear());
                Navigator.pop(context);
              },
            ),
            const ListTile(
              leading: Icon(Icons.history),
              title: Text('Riwayat Chat'),
            ),
            const ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Profil'),
            ),
            const ListTile(
              leading: Icon(Icons.settings_outlined),
              title: Text('Pengaturan'),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_awesome,
                            size: 65, color: Color(0xFF9B76FF)),
                        SizedBox(height: 16),
                        Text('Halo, selamat datang di XYNC AI',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Text('Ada yang bisa saya bantu?',
                            style: TextStyle(color: Colors.white54)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final item = messages[index];
                      final isUser = item['role'] == 'user';

                      return Align(
                        alignment: isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 300),
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isUser
                                ? const Color(0xFF7546D8)
                                : const Color(0xFF202033),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(item['text']!),
                        ),
                      );
                    },
                  ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onSubmitted: (_) => sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Tanyakan sesuatu...',
                        filled: true,
                        fillColor: const Color(0xFF202033),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: sendMessage,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
