class Message {
  const Message({
    required this.name,
    required this.text,
    required this.time,
    this.unread = false,
  });

  final String name;
  final String text;
  final String time;
  final bool unread;
}

const messages = [
  Message(
    name: 'Sita Gupta',
    text: 'Is the iPhone 13 still available?',
    time: '10:24',
    unread: true,
  ),
  Message(
    name: 'Ramesh Sah',
    text: 'Can we meet near Ghantaghar tomorrow?',
    time: '09:10',
    unread: true,
  ),
  Message(
    name: 'Anil Shrestha',
    text: 'Okay, Rs 24,000 is fine.',
    time: 'Yesterday',
  ),
  Message(
    name: 'Pooja Thapa',
    text: 'Thank you, the laptop works well!',
    time: 'Sunday',
  ),
];
