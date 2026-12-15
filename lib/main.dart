import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyUniApp());
}

class MyUniApp extends StatefulWidget {
  const MyUniApp({super.key});

  @override
  State<MyUniApp> createState() => _MyUniAppState();
}

class _MyUniAppState extends State<MyUniApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _isBangla = true;

  void _toggleLanguage() => setState(() => _isBangla = !_isBangla);
  void _toggleTheme() => setState(() {
        _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
      });

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF3978D4);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyUni',
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
        cardTheme: CardThemeData(elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF0B1220),
        cardTheme: CardThemeData(elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
      ),
      home: WelcomeGate(
        isBangla: _isBangla,
        onLanguageChanged: _toggleLanguage,
        child: MainShell(
        isBangla: _isBangla,
        onLanguageChanged: _toggleLanguage,
        onThemeChanged: _toggleTheme,
        isDark: _themeMode == ThemeMode.dark,
      )),
    );
  }
}

class WelcomeGate extends StatefulWidget {
  const WelcomeGate({super.key, required this.isBangla, required this.onLanguageChanged, required this.child});
  final bool isBangla;
  final VoidCallback onLanguageChanged;
  final Widget child;
  @override
  State<WelcomeGate> createState() => _WelcomeGateState();
}

class _WelcomeGateState extends State<WelcomeGate> {
  bool _entered = false;
  @override
  Widget build(BuildContext context) {
    if (_entered) return widget.child;
    final b = widget.isBangla;
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF101C32), Color(0xFF244B76), Color(0xFF513B83)])),
        child: SafeArea(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: 100, height: 100, decoration: BoxDecoration(color: Colors.white.withValues(alpha: .13), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white24)), child: const Icon(Icons.school_rounded, color: Colors.white, size: 58)),
          const SizedBox(height: 22), const Text('MyUni', style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w900, letterSpacing: 1)),
          const SizedBox(height: 8), Text(b ? 'আসসালামু আলাইকুম' : 'Assalamu Alaikum', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12), Text(b ? 'তোমার বিশ্ববিদ্যালয় জীবনের প্রতিটি স্বপ্ন, শেখা, চেষ্টা ও অর্জনকে এক জায়গায় গুছিয়ে রাখার ছোট্ট উদ্যোগ।' : 'A little initiative to bring your university dreams, learning, efforts and achievements together in one place.', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, height: 1.6)),
          const SizedBox(height: 28), Text(b ? 'প্রতিষ্ঠাতা ও নির্মাতা' : 'Founder & Maker', style: const TextStyle(color: Colors.white60)),
          const SizedBox(height: 5), const Text('Abdullah Mohammad Taher', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30), SizedBox(width: double.infinity, child: FilledButton(onPressed: () => setState(() => _entered = true), style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF244B76), padding: const EdgeInsets.symmetric(vertical: 16)), child: Text(b ? 'শুরু করি' : 'Enter MyUni', style: const TextStyle(fontWeight: FontWeight.bold)))),
          TextButton(onPressed: widget.onLanguageChanged, child: Text(b ? 'Switch to English' : 'বাংলায় পরিবর্তন', style: const TextStyle(color: Colors.white70))),
        ]))),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.isBangla, required this.onLanguageChanged, required this.onThemeChanged, required this.isDark});
  final bool isBangla;
  final VoidCallback onLanguageChanged;
  final VoidCallback onThemeChanged;
  final bool isDark;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final b = widget.isBangla;
    final pages = <Widget>[
      HomePage(isBangla: b, onOpenTab: (i) => setState(() => _index = i)),
      AcademicPage(isBangla: b),
      AiPage(isBangla: b),
      ToolsPage(isBangla: b),
      ProfilePage(isBangla: b, onLanguageChanged: widget.onLanguageChanged, onThemeChanged: widget.onThemeChanged, isDark: widget.isDark),
    ];
    final labels = b ? ['হোম', 'পড়াশোনা', 'AI Tutor', 'টুলস', 'প্রোফাইল'] : ['Home', 'Academic', 'AI Tutor', 'Tools', 'Profile'];
    final icons = [Icons.home_rounded, Icons.school_rounded, Icons.smart_toy_rounded, Icons.grid_view_rounded, Icons.person_rounded];

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final leave = await showDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(
          title: Text(b ? 'MyUni থেকে বের হবে?' : 'Leave MyUni?'),
          content: Text(b ? 'সময় দেওয়ার জন্য ধন্যবাদ। আবার দেখা হবে, ইনশাআল্লাহ। আসসালামু আলাইকুম।' : 'Thank you for spending time with MyUni. See you again. Assalamu Alaikum.'),
          actions: [TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(b ? 'থাকব' : 'Stay')), FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(b ? 'বের হব' : 'Exit'))],
        ));
        if (leave == true && context.mounted) Navigator.of(context).maybePop();
      },
      child: Scaffold(
      body: SafeArea(child: IndexedStack(index: _index, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: List.generate(labels.length, (i) => NavigationDestination(icon: Icon(icons[i]), label: labels[i])),
      ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.isBangla, required this.onOpenTab});
  final bool isBangla;
  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    final b = isBangla;
    return ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [
      Row(children: [
        Container(width: 48, height: 48, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF3978D4), Color(0xFF7655D9)]), borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.school_rounded, color: Colors.white, size: 29)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('MyUni', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)), Text(b ? 'তোমার বিশ্ববিদ্যালয়, এক জায়গায়' : 'Your university life, in one place', style: Theme.of(context).textTheme.bodySmall)])),
        IconButton(onPressed: () => onOpenTab(4), icon: const Icon(Icons.account_circle_outlined, size: 28)),
      ]),
      const SizedBox(height: 24),
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF1D4E89), Color(0xFF583C9B)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(24)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(b ? 'স্বাগতম, Abdullah!' : 'Welcome, Abdullah!', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6), Text(b ? 'আজকের লক্ষ্য ঠিক করো, এগিয়ে যাও।' : 'Set your goals for today and keep moving.', style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 18), Wrap(spacing: 8, runSpacing: 8, children: [
          _HeroChip(label: b ? '২য় সেমিস্টার' : '2nd Semester'),
          const _HeroChip(label: 'Section B'),
          const _HeroChip(label: 'USTC'),
        ]),
      ])),
      const SizedBox(height: 22),
      _SectionTitle(title: b ? 'দ্রুত এক্সেস' : 'Quick access', subtitle: b ? 'প্রয়োজনীয় জায়গায় এক ট্যাপে যাও' : 'Jump to what you need'),
      const SizedBox(height: 12),
      GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.55, children: [
        _QuickTile(icon: Icons.assignment_rounded, title: b ? 'অ্যাসাইনমেন্ট' : 'Assignments', color: const Color(0xFF3978D4), onTap: () => onOpenTab(1)),
        _QuickTile(icon: Icons.calendar_month_rounded, title: b ? 'রুটিন ও পরীক্ষা' : 'Routine & Exams', color: const Color(0xFF8B5CC7), onTap: () => onOpenTab(1)),
        _QuickTile(icon: Icons.smart_toy_rounded, title: b ? 'AI Tutor' : 'AI Tutor', color: const Color(0xFF168D83), onTap: () => onOpenTab(2)),
        _QuickTile(icon: Icons.calculate_rounded, title: b ? 'স্মার্ট ক্যালকুলেটর' : 'Smart Calculator', color: const Color(0xFFCA8740), onTap: () => onOpenTab(3)),
      ]),
      const SizedBox(height: 22),
      _SectionTitle(title: b ? 'আজকের পরিকল্পনা' : "Today's plan", subtitle: b ? 'তোমার দৈনিক কাজগুলো এখানে রাখো' : 'Keep your daily tasks here'),
      const SizedBox(height: 10),
      _EmptyCard(icon: Icons.checklist_rounded, title: b ? 'এখনো কোনো কাজ যোগ করা হয়নি' : 'No tasks added yet', detail: b ? 'Daily Planner থেকে আজকের কাজ যোগ করতে পারবে।' : 'Add your tasks from Daily Planner.'),
      const SizedBox(height: 18),
      _SectionTitle(title: b ? 'তোমার MyUni' : 'Your MyUni', subtitle: b ? 'এক অ্যাপে বিশ্ববিদ্যালয় জীবনের সবকিছু' : 'Everything for university life in one app'),
      const SizedBox(height: 10),
      _EmptyCard(icon: Icons.auto_awesome_rounded, title: b ? 'ধাপে ধাপে তৈরি হচ্ছে' : 'Building step by step', detail: b ? 'এটি MyUni-এর প্রথম ভিত্তি। পরবর্তী ধাপে ডেটা সংরক্ষণ ও বাস্তব ফিচার যোগ হবে।' : 'This is the first foundation. Real features and data storage come next.'),
    ]);
  }
}

class AcademicPage extends StatelessWidget {
  const AcademicPage({super.key, required this.isBangla});
  final bool isBangla;
  @override
  Widget build(BuildContext context) {
    final b = isBangla;
    final items = [
      (Icons.menu_book_rounded, b ? 'আমার কোর্স' : 'My Courses', b ? 'সেমিস্টার ও বিষয় পরিচালনা' : 'Manage semesters and subjects'),
      (Icons.calendar_month_rounded, b ? 'ক্লাস রুটিন' : 'Class Routine', b ? 'ক্লাসের সময়সূচি' : 'Your class timetable'),
      (Icons.fact_check_rounded, b ? 'উপস্থিতি' : 'Attendance', b ? 'প্রতিটি কোর্সের উপস্থিতি' : 'Attendance for each course'),
      (Icons.assignment_rounded, b ? 'অ্যাসাইনমেন্ট' : 'Assignments', b ? 'কাজ ও জমা দেওয়ার শেষ তারিখ' : 'Tasks and deadlines'),
      (Icons.edit_calendar_rounded, b ? 'পরীক্ষা ও ফলাফল' : 'Exams & Results', b ? 'পরীক্ষার রুটিন, নম্বর ও GPA' : 'Exam schedule, marks and GPA'),
      (Icons.library_books_rounded, b ? 'ডিজিটাল লাইব্রেরি' : 'Digital Library', b ? 'সব PDF বই, ক্লাস নোট ও প্রশ্নব্যাংক বিষয়ভিত্তিকভাবে রাখো' : 'Keep all PDF books, class notes and question banks by subject'),
      (Icons.folder_copy_rounded, b ? 'আমার PDF ও ডকুমেন্ট' : 'My PDFs & Documents', b ? 'বই, স্লাইড, সার্টিফিকেট, রসিদ ও অন্যান্য ফাইল' : 'Books, slides, certificates, receipts and other files'),
    ];
    return _SubPage(title: b ? 'পড়াশোনা' : 'Academic', subtitle: b ? 'তোমার সম্পূর্ণ একাডেমিক জীবন' : 'Your complete academic life', children: [for (final item in items) _FeatureRow(icon: item.$1, title: item.$2, detail: item.$3)]);
  }
}

class AiPage extends StatelessWidget {
  const AiPage({super.key, required this.isBangla});
  final bool isBangla;
  @override
  Widget build(BuildContext context) {
    final b = isBangla;
    return _SubPage(title: b ? 'MyUni AI Academy' : 'MyUni AI Academy', subtitle: b ? 'তোমার ব্যক্তিগত AI পড়াশোনার সহকারী' : 'Your personal AI study companion', children: [
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(20)), child: Row(children: [Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.onPrimaryContainer, size: 34), const SizedBox(width: 12), Expanded(child: Text(b ? 'যেকোনো বিষয় সহজ বাংলায় বুঝে নাও।' : 'Understand any topic in simple language.', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)))])),
      const SizedBox(height: 12),
      _FeatureRow(icon: Icons.chat_rounded, title: b ? 'AI Tutor Chat' : 'AI Tutor Chat', detail: b ? 'প্রশ্ন লিখে ব্যাখ্যা পাও' : 'Ask questions and get explanations'),
      _FeatureRow(icon: Icons.picture_as_pdf_rounded, title: b ? 'PDF ও ছবি বুঝিয়ে দাও' : 'Explain PDF & Images', detail: b ? 'নোট বা বই থেকে প্রশ্ন করো' : 'Ask about notes and books'),
      _FeatureRow(icon: Icons.functions_rounded, title: b ? 'Math ও Circuit Solver' : 'Math & Circuit Solver', detail: b ? 'ধাপে ধাপে সমাধান' : 'Step-by-step solutions'),
      _FeatureRow(icon: Icons.quiz_rounded, title: b ? 'MCQ ও মডেল টেস্ট' : 'MCQ & Model Tests', detail: b ? 'নিজের প্রস্তুতি যাচাই করো' : 'Test your preparation'),
      _FeatureRow(icon: Icons.video_library_rounded, title: b ? 'YouTube Learning Hub' : 'YouTube Learning Hub', detail: b ? 'বিষয়ভিত্তিক শিক্ষামূলক ভিডিও' : 'Topic-based learning videos'),
      const SizedBox(height: 8),
      _EmptyCard(icon: Icons.construction_rounded, title: b ? 'AI সংযোগ পরের ধাপে' : 'AI integration comes next', detail: b ? 'এখনো কোনো API Key যুক্ত করা হয়নি। নিরাপদ Backend তৈরি করে AI চালু করা হবে।' : 'No API key is connected yet. AI will be enabled through a secure backend.'),
    ]);
  }
}

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key, required this.isBangla});
  final bool isBangla;
  @override
  Widget build(BuildContext context) {
    final b = isBangla;
    return _SubPage(title: b ? 'স্মার্ট টুলস' : 'Smart Tools', subtitle: b ? 'দৈনন্দিন হিসাব ও পরিকল্পনা' : 'Everyday calculations and planning', children: [
      _FeatureRow(icon: Icons.calculate_rounded, title: b ? 'CGPA / GPA Calculator' : 'CGPA / GPA Calculator', detail: b ? 'গ্রেড ও ফলাফলের হিসাব' : 'Calculate grades and results'),
      _FeatureRow(icon: Icons.percent_rounded, title: b ? 'Attendance Calculator' : 'Attendance Calculator', detail: b ? 'উপস্থিতির শতাংশ হিসাব' : 'Calculate attendance percentage'),
      _FeatureRow(icon: Icons.account_balance_wallet_rounded, title: b ? 'খরচ ও বাজেট' : 'Expenses & Budget', detail: b ? 'দৈনিক ও মাসিক খরচ' : 'Daily and monthly expenses'),
      _FeatureRow(icon: Icons.task_alt_rounded, title: b ? 'Daily Planner' : 'Daily Planner', detail: b ? 'কাজ, লক্ষ্য ও অভ্যাস' : 'Tasks, goals and habits'),
      _FeatureRow(icon: Icons.event_rounded, title: b ? 'ইভেন্ট ও রিমাইন্ডার' : 'Events & Reminders', detail: b ? 'জন্মদিন, অনুষ্ঠান ও ডেডলাইন' : 'Birthdays, events and deadlines'),
      _FeatureRow(icon: Icons.cloud_sync_rounded, title: b ? 'Backup & Restore' : 'Backup & Restore', detail: b ? 'তথ্য সংরক্ষণ ও ফিরিয়ে আনা' : 'Protect and restore your data'),
    ]);
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.isBangla, required this.onLanguageChanged, required this.onThemeChanged, required this.isDark});
  final bool isBangla;
  final VoidCallback onLanguageChanged;
  final VoidCallback onThemeChanged;
  final bool isDark;
  @override
  Widget build(BuildContext context) {
    final b = isBangla;
    return _SubPage(title: b ? 'আমার প্রোফাইল' : 'My Profile', subtitle: b ? 'তোমার ব্যক্তিগত MyUni' : 'Your personal MyUni', children: [
      Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [const CircleAvatar(radius: 34, child: Icon(Icons.person, size: 38)), const SizedBox(height: 10), Text('Abdullah Mohammad Taher', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold), textAlign: TextAlign.center), const SizedBox(height: 4), Text(b ? 'প্রতিষ্ঠাতা ও ডেভেলপার' : 'Founder & Developer'), const SizedBox(height: 8), Text('USTC • 2nd Semester • Section B', style: Theme.of(context).textTheme.bodySmall)]))),
      _FeatureRow(icon: Icons.email_outlined, title: 'mdrakib888812@gmail.com', detail: b ? 'ইমেইল' : 'Email'),
      _FeatureRow(icon: Icons.phone_outlined, title: '01887927935', detail: b ? 'মোবাইল নম্বর' : 'Mobile number'),
      const SizedBox(height: 8),
      Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(b ? 'MyUni তৈরির গল্প' : 'The story behind MyUni', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Text(b ? 'বিশ্ববিদ্যালয় জীবন শুধু ক্লাস আর পরীক্ষার নাম নয়। এর সঙ্গে জড়িয়ে থাকে স্বপ্ন, নতুন শেখা, বন্ধুত্ব, দায়িত্ব, ছোট ছোট সাফল্য এবং কখনো কঠিন সময়। এসবকিছু সামলাতে গিয়ে অনেক সময় নোট, PDF বই, রুটিন, অ্যাসাইনমেন্ট, খরচ ও গুরুত্বপূর্ণ তথ্য ছড়িয়ে-ছিটিয়ে যায়।\n\nসেই প্রয়োজন থেকেই MyUni-এর ভাবনা—একটি ব্যক্তিগত ডিজিটাল সঙ্গী, যেখানে একজন শিক্ষার্থী তার পড়াশোনা, পরিকল্পনা, প্রয়োজনীয় ডকুমেন্ট এবং শেখার অভিজ্ঞতা গুছিয়ে রাখতে পারবে। প্রযুক্তিকে সহজ করে নিজের কাজে লাগানো, সময় বাঁচানো এবং শেখার পথে একটু বেশি আত্মবিশ্বাসী হওয়াই এই উদ্যোগের উদ্দেশ্য।\n\nMyUni কোনো বিশ্ববিদ্যালয়ের অফিসিয়াল অ্যাপ নয়; এটি Abdullah Mohammad Taher-এর ব্যক্তিগত উদ্যোগ, নিজের বিশ্ববিদ্যালয় জীবনকে আরও সুন্দর, গোছানো ও ফলপ্রসূ করার জন্য।' : 'University life is more than classes and examinations. It is made of dreams, learning, friendships, responsibilities, small achievements and challenging days. Notes, PDF books, schedules, assignments, expenses and important documents can easily become scattered.\n\nMyUni grew from a simple idea: create a personal digital companion where a student can organize academic work, plans, documents and learning experiences in one place. The purpose is to make technology useful, save time and bring more confidence to the learning journey.\n\nMyUni is not an official university app. It is a personal initiative by Abdullah Mohammad Taher to make his university life more organized, meaningful and productive.', style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.55)),
      ]))),
      Card(child: Column(children: [ListTile(leading: const Icon(Icons.translate_rounded), title: Text(b ? 'ভাষা' : 'Language'), subtitle: Text(b ? 'বাংলা' : 'English'), trailing: const Icon(Icons.swap_horiz), onTap: onLanguageChanged), const Divider(height: 1), ListTile(leading: const Icon(Icons.dark_mode_outlined), title: Text(b ? 'থিম' : 'Theme'), subtitle: Text(isDark ? (b ? 'ডার্ক মোড' : 'Dark mode') : (b ? 'লাইট মোড' : 'Light mode')), trailing: const Icon(Icons.chevron_right), onTap: onThemeChanged)])),
      const SizedBox(height: 8),
      _EmptyCard(icon: Icons.verified_user_outlined, title: b ? 'Privacy & Security' : 'Privacy & Security', detail: b ? 'পরবর্তী ধাপে PIN, Biometric ও Backup সেটিংস যুক্ত হবে।' : 'PIN, biometric and backup settings will be added in a later phase.'),
      Center(child: Padding(padding: const EdgeInsets.all(12), child: Text('MyUni v0.1.0 • Made for personal use', style: Theme.of(context).textTheme.bodySmall))),
    ]);
  }
}

class _SubPage extends StatelessWidget {
  const _SubPage({required this.title, required this.subtitle, required this.children});
  final String title;
  final String subtitle;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 22, 20, 28), children: [Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: 5), Text(subtitle, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)), const SizedBox(height: 20), ...children]);
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)), const SizedBox(height: 3), Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant))]);
}

class _HeroChip extends StatelessWidget {
  const _HeroChip({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7), decoration: BoxDecoration(color: Colors.white.withValues(alpha: .15), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white24)), child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)));
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.icon, required this.title, required this.color, required this.onTap});
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(color: Theme.of(context).colorScheme.surfaceContainer, borderRadius: BorderRadius.circular(18), child: InkWell(borderRadius: BorderRadius.circular(18), onTap: onTap, child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 27), Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold))]))));
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.icon, required this.title, required this.detail});
  final IconData icon;
  final String title;
  final String detail;
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 10), child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5), leading: Container(width: 43, height: 43, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: Theme.of(context).colorScheme.primary)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text(detail), trailing: const Icon(Icons.chevron_right_rounded)));
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.icon, required this.title, required this.detail});
  final IconData icon;
  final String title;
  final String detail;
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(18), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, size: 27, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(detail, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant))]))])));
}
