import 'package:flutter/material.dart';

class BroadcastScreen extends StatelessWidget {
  final String channelId;
  const BroadcastScreen({super.key, required this.channelId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Broadcast - $channelId')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Post(author: 'Host', body: 'Market open. Welcome.'),
          _Post(author: 'Host', body: 'Daily digest: 5 new featured listings.'),
          _Post(author: 'Host', body: 'Tonight: live AMA at 9pm.'),
        ],
      ),
      bottomNavigationBar: const SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Text('Read-only broadcast channel',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54)),
        ),
      ),
    );
  }
}

class _Post extends StatelessWidget {
  final String author;
  final String body;
  const _Post({required this.author, required this.body});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(author, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(body),
          ],
        ),
      ),
    );
  }
}
