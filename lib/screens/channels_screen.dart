import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/channel_summary.dart';

final channelsProvider = Provider<List<ChannelSummary>>((ref) => const [
      ChannelSummary(
        id: 'dm:alice',
        name: 'Alice',
        kind: ChannelKind.direct,
        lastMessage: 'See you at 7?',
        unread: 2,
      ),
      ChannelSummary(
        id: 'club:vintage',
        name: 'Vintage Watches Club',
        kind: ChannelKind.club,
        lastMessage: 'New listing posted',
        unread: 5,
      ),
      ChannelSummary(
        id: 'group:trip',
        name: 'Lisbon Trip',
        kind: ChannelKind.group,
        lastMessage: 'Booked the hotel',
        unread: 0,
      ),
      ChannelSummary(
        id: 'bcast:market',
        name: 'Market Updates',
        kind: ChannelKind.broadcast,
        lastMessage: 'Daily digest live',
        unread: 1,
      ),
    ]);

class ChannelsScreen extends ConsumerWidget {
  const ChannelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channels = ref.watch(channelsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Channels')),
      body: ListView.separated(
        itemCount: channels.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final c = channels[i];
          return ListTile(
            leading: CircleAvatar(child: Icon(_iconFor(c.kind))),
            title: Text(c.name),
            subtitle: Text(c.lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: c.unread > 0
                ? Badge(label: Text('${c.unread}'))
                : null,
            onTap: () {
              if (c.kind == ChannelKind.broadcast) {
                context.push('/broadcast/${c.id}');
              } else {
                context.push('/chat/${c.id}');
              }
            },
          );
        },
      ),
    );
  }

  IconData _iconFor(ChannelKind k) {
    switch (k) {
      case ChannelKind.direct:
        return Icons.person;
      case ChannelKind.group:
        return Icons.groups;
      case ChannelKind.club:
        return Icons.local_fire_department;
      case ChannelKind.broadcast:
        return Icons.campaign;
    }
  }
}
