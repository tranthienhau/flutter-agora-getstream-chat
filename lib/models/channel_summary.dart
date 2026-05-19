enum ChannelKind { direct, group, club, broadcast }

class ChannelSummary {
  final String id;
  final String name;
  final ChannelKind kind;
  final String lastMessage;
  final int unread;

  const ChannelSummary({
    required this.id,
    required this.name,
    required this.kind,
    required this.lastMessage,
    required this.unread,
  });
}
