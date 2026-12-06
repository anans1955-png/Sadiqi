import 'package:flutter/material.dart';

void main() => runApp(const SadiqiApp());

const brandGreen = Color(0xFF168C63);
const paleGreen = Color(0xFFE7F5EF);

class SadiqiApp extends StatelessWidget {
  const SadiqiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'صديقي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        scaffoldBackgroundColor: const Color(0xFFF8FAF9),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class Chat {
  final String name;
  final String message;
  final String time;
  final String initials;
  final int unread;
  final bool online;

  const Chat(this.name, this.message, this.time, this.initials,
      {this.unread = 0, this.online = false});
}

const chats = <Chat>[
  Chat('أحمد', 'وينك يا صديقي؟', 'الآن', 'أح', unread: 2, online: true),
  Chat('محمد', 'تمام، بشوفك بكرا', '10:42 ص', 'مح', online: true),
  Chat('ليان', 'وصلت الصور 👍', 'أمس', 'لي'),
  Chat('مجموعة الشباب', 'خالد: يعطيكم العافية', 'أمس', 'مج', unread: 4),
  Chat('عمر', 'شكراً يا غالي ❤️', 'الأحد', 'عم'),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;
  String query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = chats.where((c) => c.name.contains(query)).toList();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: const Text('صديقي',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800,
                  color: brandGreen)),
          actions: [
            IconButton(
              tooltip: 'بحث',
              onPressed: () => showSearch(
                context: context,
                delegate: ChatSearchDelegate(),
              ),
              icon: const Icon(Icons.search),
            ),
            IconButton(
              tooltip: 'المزيد',
              onPressed: () => _showInfo(context),
              icon: const Icon(Icons.more_vert),
            ),
          ],
        ),
        body: IndexedStack(
          index: selectedTab,
          children: [
            Column(
              children: [
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                  child: TextField(
                    onChanged: (v) => setState(() => query = v),
                    decoration: InputDecoration(
                      hintText: 'ابحث في المحادثات',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: const Color(0xFFF1F5F3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, indent: 82),
                    itemBuilder: (context, index) {
                      final chat = filtered[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 7),
                        leading: Stack(
                          children: [
                            CircleAvatar(
                              radius: 27,
                              backgroundColor: paleGreen,
                              child: Text(chat.initials,
                                  style: const TextStyle(
                                      color: brandGreen,
                                      fontWeight: FontWeight.bold)),
                            ),
                            if (chat.online)
                              Positioned(
                                bottom: 0,
                                left: 0,
                                child: Container(
                                  width: 13,
                                  height: 13,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: Colors.white, width: 2),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        title: Text(chat.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text(chat.message,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.black54)),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(chat.time,
                                style: TextStyle(
                                    fontSize: 11,
                                    color: chat.unread > 0
                                        ? brandGreen
                                        : Colors.black45)),
                            const SizedBox(height: 6),
                            if (chat.unread > 0)
                              CircleAvatar(
                                radius: 10,
                                backgroundColor: brandGreen,
                                child: Text('${chat.unread}',
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 11)),
                              ),
                          ],
                        ),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ConversationScreen(chat: chat),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const PeopleScreen(),
            const ProfileScreen(),
          ],
        ),
        floatingActionButton: selectedTab == 0
            ? FloatingActionButton(
                backgroundColor: brandGreen,
                foregroundColor: Colors.white,
                onPressed: () => setState(() => selectedTab = 1),
                child: const Icon(Icons.chat),
              )
            : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (i) => setState(() => selectedTab = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.chat_bubble_outline),
                selectedIcon: Icon(Icons.chat_bubble),
                label: 'الدردشات'),
            NavigationDestination(
                icon: Icon(Icons.people_outline),
                selectedIcon: Icon(Icons.people),
                label: 'الأشخاص'),
            NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}

class ConversationScreen extends StatefulWidget {
  final Chat chat;
  const ConversationScreen({super.key, required this.chat});

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  final controller = TextEditingController();
  final messages = <String>['أهلاً! نورت تطبيق صديقي 👋', 'كيفك اليوم؟'];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add(value);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          title: Row(children: [
            CircleAvatar(
              backgroundColor: paleGreen,
              child: Text(widget.chat.initials,
                  style: const TextStyle(color: brandGreen)),
            ),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.chat.name,
                  style: const TextStyle(fontSize: 16)),
              Text(widget.chat.online ? 'متصل الآن' : 'آخر ظهور مؤخراً',
                  style: const TextStyle(fontSize: 11, color: Colors.green)),
            ]),
          ]),
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (_, i) => Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    constraints: const BoxConstraints(maxWidth: 280),
                    decoration: BoxDecoration(
                      color: paleGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(messages[i]),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
                child: Row(children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      minLines: 1,
                      maxLines: 4,
                      onSubmitted: (_) => send(),
                      decoration: InputDecoration(
                        hintText: 'اكتب رسالة...',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: brandGreen,
                    child: IconButton(
                      onPressed: send,
                      icon: const Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PeopleScreen extends StatelessWidget {
  const PeopleScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('اكتشف أشخاصاً',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('ابحث عن أصدقائك وابدأ محادثة جديدة.',
              style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 18),
          TextField(
            decoration: InputDecoration(
              hintText: 'ابحث بالاسم أو البريد الإلكتروني',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text('ستظهر اقتراحات الأشخاص هنا بعد ربط قاعدة البيانات.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black45)),
          ),
        ],
      );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 42,
              backgroundColor: paleGreen,
              child: Icon(Icons.person, size: 45, color: brandGreen),
            ),
            SizedBox(height: 12),
            Text('مرحباً بك في صديقي',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('ملفك الشخصي وإعدادات الحساب',
                style: TextStyle(color: Colors.black54)),
          ],
        ),
      );
}

class ChatSearchDelegate extends SearchDelegate<String> {
  @override
  String get searchFieldLabel => 'ابحث عن محادثة';

  @override
  List<Widget>? buildActions(BuildContext context) => [
        IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))
      ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
        onPressed: () => close(context, ''),
        icon: const Icon(Icons.arrow_back),
      );

  @override
  Widget buildResults(BuildContext context) => _results();

  @override
  Widget buildSuggestions(BuildContext context) => _results();

  Widget _results() {
    final results = chats.where((c) => c.name.contains(query)).toList();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        children: results
            .map((c) => ListTile(
                  leading: CircleAvatar(
                    backgroundColor: paleGreen,
                    child: Text(c.initials,
                        style: const TextStyle(color: brandGreen)),
                  ),
                  title: Text(c.name),
                  subtitle: Text(c.message),
                ))
            .toList(),
      ),
    );
  }
}

void _showInfo(BuildContext context) {
  showAboutDialog(
    context: context,
    applicationName: 'صديقي',
    applicationVersion: 'نسخة أولية 0.1',
    applicationLegalese: 'تطبيق دردشة تجريبي قيد التطوير',
  );
}
