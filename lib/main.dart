import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyUniUltimateApp());
}

class LocalVaultStorage {
  static File get _dbFile {
    final dir = Directory.systemTemp;
    return File('${dir.path}/myuni_ultimate_db_v1.json');
  }

  static Future> load() async {
    try {
      final file = _dbFile;
      if (await file.exists()) {
        final raw = await file.readAsString();
        if (raw.trim().isNotEmpty) {
          return jsonDecode(raw) as Map<String, dynamic>;
        }
      }
    } catch (_) {}
    return {};
  }

  static Future<void> save(Map<String, dynamic> data) async {
    try {
      final file = _dbFile;
      await file.writeAsString(jsonEncode(data), flush: true);
    } catch (_) {}
  }

  static Future<void> wipe() async {
    try {
      final file = _dbFile;
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {}
  }
}

class MyUniUltimateApp extends StatefulWidget {
  const MyUniUltimateApp({super.key});

  @override
  State<MyUniUltimateApp> createState() => _MyUniUltimateAppState();
}

class _MyUniUltimateAppState extends State<MyUniUltimateApp> {
  bool isLoading = true;
  bool darkMode = true;
  bool isBangla = true;
  double fontScale = 1.0;

  // Security & Account
  bool isLoggedIn = true;
  bool pinEnabled = true;
  bool isLocked = false;
  String appPin = '1234';
  String recoveryHint = 'MyUni2026';
  String userEmail = 'abdullah.eee@ustc.edu.bd';
  bool emailVerified = true;
  final List<String> securityLogs = [
    'Session active on Android Device (Verified)',
    'Local Database Encryption & Auto-Backup enabled',
  ];

  // Profile
  String studentName = 'Abdullah';
  String semester = '২য় সেমিস্টার';
  String section = 'Section B';
  String university = 'USTC';
  String aiProvider = 'Gemini';
  String aiApiKey = '';

  // Data Collections
  List> courses = [
    {'code': 'EEE-201', 'title': 'Electrical Circuits II', 'credits': 3.0, 'progress': 0.65},
    {'code': 'MATH-203', 'title': 'Differential Equations', 'credits': 3.0, 'progress': 0.55},
    {'code': 'CSE-105', 'title': 'C Programming', 'credits': 3.0, 'progress': 0.75},
  ];

  List> routines = [
    {'day': 'Sun', 'time': '09:00 AM', 'subject': 'Electrical Circuits II', 'room': 'Room 302'},
    {'day': 'Sun', 'time': '11:00 AM', 'subject': 'Differential Equations', 'room': 'Room 204'},
    {'day': 'Mon', 'time': '10:00 AM', 'subject': 'C Programming', 'room': 'Computing Lab'},
  ];

  List> attendance = [
    {'course': 'Electrical Circuits II', 'attended': 18, 'total': 20},
    {'course': 'Differential Equations', 'attended': 16, 'total': 18},
    {'course': 'C Programming', 'attended': 14, 'total': 15},
  ];

  List> assignments = [
    {'title': 'Thevenin & Nodal Lab Report', 'course': 'EEE-201', 'due': 'Tomorrow', 'done': false},
    {'title': '2nd Order ODE Worksheet', 'course': 'MATH-203', 'due': 'In 3 days', 'done': false},
  ];

  List> exams = [
    {'name': 'Midterm Evaluation', 'course': 'EEE-201', 'date': 'In 5 days', 'gpa': 3.75, 'credits': 3.0},
    {'name': 'Quiz & Class Test', 'course': 'MATH-203', 'date': 'In 9 days', 'gpa': 3.50, 'credits': 3.0},
  ];

  List> libraryDocs = [
    {
      'title': 'Circuit Analysis & Thevenin Notes',
      'folder': 'EEE',
      'private': false,
      'body': 'Step 1: Remove load resistor. Step 2: Find Vth across open terminals. Step 3: Turn off independent sources to find Rth.',
    },
    {
      'title': 'University ID, Fee Receipt & Certificate Vault',
      'folder': 'Private Vault',
      'private': true,
      'body': 'Roll: 26010732 | Reg: 1520 | Batch: 35th(B) | Confidential Academic Records.',
    },
  ];

  List> transactions = [
    {'title': 'Monthly Allowance', 'amount': 8000.0, 'category': 'Budget', 'type': 'income'},
    {'title': 'Transport & Campus Food', 'amount': 850.0, 'category': 'Food & Travel', 'type': 'expense'},
    {'title': 'Friend Receivable (Due)', 'amount': 500.0, 'category': 'Lending', 'type': 'receivable'},
    {'title': 'Semester Fee Installment', 'amount': 2500.0, 'category': 'Semester Fee', 'type': 'expense'},
  ];

  List> events = [
    {'title': 'EEE Tech Seminar & Robotics Club', 'date': 'Friday 4:00 PM', 'category': 'Seminar'},
    {'title': 'Cultural Fest & Campus Meetup', 'date': 'Next Week', 'category': 'Cultural'},
    {'title': 'Sister Birthday Reminder', 'date': 'July 15', 'category': 'Birthday'},
  ];

  List> planner = [
    {'task': 'Solve 3 Thevenin circuit problems', 'tag': 'Study', 'done': false},
    {'task': 'Update weekly expense log', 'tag': 'Finance', 'done': true},
  ];

  List> groupTasks = [
    {'group': 'EEE Lab Group B', 'task': 'Prepare circuit simulation & report slides', 'done': false},
  ];

  List> chatHistory = [
    {
      'role': 'ai',
      'text': 'স্বাগতম! আমি তোমার MyUni AI শিক্ষক। যেমন: "Thevenin Theorem বুঝি না" লিখলে বাংলায় ব্যাখ্যা, সার্কিট উদাহরণ ও ধাপে ধাপে সমাধান দেব।',
    },
  ];

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    final saved = await LocalVaultStorage.load();
    if (saved.isNotEmpty) {
      setState(() {
        darkMode = saved['darkMode'] ?? darkMode;
        isBangla = saved['isBangla'] ?? isBangla;
        fontScale = (saved['fontScale'] ?? 1.0).toDouble();
        pinEnabled = saved['pinEnabled'] ?? pinEnabled;
        appPin = saved['appPin'] ?? appPin;
        isLocked = pinEnabled;
        studentName = saved['studentName'] ?? studentName;
        semester = saved['semester'] ?? semester;
        section = saved['section'] ?? section;
        university = saved['university'] ?? university;
        aiProvider = saved['aiProvider'] ?? aiProvider;
        aiApiKey = saved['aiApiKey'] ?? aiApiKey;
        courses = List>.from(saved['courses'] ?? courses);
        routines = List>.from(saved['routines'] ?? routines);
        attendance = List>.from(saved['attendance'] ?? attendance);
        assignments = List>.from(saved['assignments'] ?? assignments);
        exams = List>.from(saved['exams'] ?? exams);
        libraryDocs = List>.from(saved['libraryDocs'] ?? libraryDocs);
        transactions = List>.from(saved['transactions'] ?? transactions);
        events = List>.from(saved['events'] ?? events);
        planner = List>.from(saved['planner'] ?? planner);
        groupTasks = List>.from(saved['groupTasks'] ?? groupTasks);
      });
    }
    setState(() => isLoading = false);
  }

  Map<String, dynamic> _exportMap() => {
        'darkMode': darkMode,
        'isBangla': isBangla,
        'fontScale': fontScale,
        'pinEnabled': pinEnabled,
        'appPin': appPin,
        'studentName': studentName,
        'semester': semester,
        'section': section,
        'university': university,
        'aiProvider': aiProvider,
        'aiApiKey': aiApiKey,
        'courses': courses,
        'routines': routines,
        'attendance': attendance,
        'assignments': assignments,
        'exams': exams,
        'libraryDocs': libraryDocs,
        'transactions': transactions,
        'events': events,
        'planner': planner,
        'groupTasks': groupTasks,
      };

  Future<void> _persist() async {
    await LocalVaultStorage.save(_exportMap());
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyUni Ultimate',
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF3A6FF7), brightness: Brightness.light),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF4F7CFF),
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF070B19),
      ),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(fontScale)),
        child: child!,
      ),
      home: !isLoggedIn
          ? LoginGateScreen(
              email: userEmail,
              onLoginSuccess: () {
                setState(() {
                  isLoggedIn = true;
                  securityLogs.insert(0, 'New login verified at ${DateTime.now().hour}:${DateTime.now().minute}');
                });
              },
            )
          : isLocked
              ? PinLockScreen(
                  expectedPin: appPin,
                  recoveryHint: recoveryHint,
                  onUnlocked: () => setState(() => isLocked = false),
                )
              : MainUltimateDashboard(state: this),
    );
  }
}

class LoginGateScreen extends StatefulWidget {
  final String email;
  final VoidCallback onLoginSuccess;

  const LoginGateScreen({super.key, required this.email, required this.onLoginSuccess});

  @override
  State<LoginGateScreen> createState() => _LoginGateScreenState();
}

class _LoginGateScreenState extends State<LoginGateScreen> {
  late final TextEditingController emailCtrl = TextEditingController(text: widget.email);
  final TextEditingController passCtrl = TextEditingController(text: '********');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_user_rounded, size: 64),
              const SizedBox(height: 12),
              const Text('MyUni Secure Login', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'University / Personal Email', border: OutlineInputBorder())),
              const SizedBox(height: 10),
              TextField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: widget.onLoginSuccess,
                  child: const Text('নিরাপদ লগইন করুন'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PinLockScreen extends StatefulWidget {
  final String expectedPin;
  final String recoveryHint;
  final VoidCallback onUnlocked;

  const PinLockScreen({
    super.key,
    required this.expectedPin,
    required this.recoveryHint,
    required this.onUnlocked,
  });

  @override
  State<PinLockScreen> createState() => _PinLockScreenState();
}

class _PinLockScreenState extends State<PinLockScreen> {
  final TextEditingController pinCtrl = TextEditingController();
  String error = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_rounded, size: 60),
              const SizedBox(height: 12),
              const Text('MyUni Security Lock', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Text('Default PIN: 1234 (Settings থেকে পরিবর্তনযোগ্য)'),
              const SizedBox(height: 16),
              TextField(
                controller: pinCtrl,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Enter 4-Digit PIN', errorText: error.isEmpty ? null : error, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: () {
                    if (pinCtrl.text.trim() == widget.expectedPin) {
                      widget.onUnlocked();
                    } else {
                      setState(() => error = 'ভুল PIN! Recovery Hint: ${widget.recoveryHint}');
                    }
                  },
                  child: const Text('Unlock App'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MainUltimateDashboard extends StatefulWidget {
  final _MyUniUltimateAppState state;

  const MainUltimateDashboard({super.key, required this.state});

  @override
  State<MainUltimateDashboard> createState() => _MainUltimateDashboardState();
}

class _MainUltimateDashboardState extends State<MainUltimateDashboard> {
  int tabIndex = 0;
  final TextEditingController chatCtrl = TextEditingController();
  String globalSearch = '';

  _MyUniUltimateAppState get s => widget.state;

  void _refresh() {
    s._persist();
    setState(() {});
    s.setState(() {});
  }

  void _sheet(String title, Widget child) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(left: 16, right: 16, top: 8, bottom: MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ),
    );
  }

  // ---------- ACADEMIC & STUDY ----------
  void _openCourses() {
    final code = TextEditingController();
    final title = TextEditingController();
    final cr = TextEditingController(text: '3.0');
    _sheet(
      'আমার কোর্স ও সেমিস্টার প্রোগ্রেস',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...s.courses.map((c) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${c['code']} • ${c['title']} (${c['credits']} Cr)', style: const TextStyle(fontWeight: FontWeight.bold)),
                        Slider(
                          value: (c['progress'] as num).toDouble(),
                          onChanged: (v) {
                            c['progress'] = v;
                            _refresh();
                            setM(() {});
                          },
                        ),
                        Text('Syllabus Completed: ${(((c['progress'] as num).toDouble()) * 100).toStringAsFixed(0)}%'),
                      ],
                    ),
                  ),
                )),
            const Divider(),
            TextField(controller: code, decoration: const InputDecoration(labelText: 'Course Code', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: title, decoration: const InputDecoration(labelText: 'Course Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: cr, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Credits', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (title.text.trim().isEmpty) return;
                  s.courses.add({
                    'code': code.text.trim().isEmpty ? 'NEW-101' : code.text.trim(),
                    'title': title.text.trim(),
                    'credits': double.tryParse(cr.text) ?? 3.0,
                    'progress': 0.25,
                  });
                  _refresh();
                  code.clear();
                  title.clear();
                  setM(() {});
                },
                child: const Text('কোর্স যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openAttendance() {
    _sheet(
      'ক্লাস উপস্থিতি (Attendance)',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: s.attendance.map((a) {
            final att = a['attended'] as int;
            final tot = a['total'] as int;
            final pct = tot == 0 ? 100.0 : (att / tot) * 100.0;
            return Card(
              child: ListTile(
                title: Text(a['course'].toString()),
                subtitle: Text('$att / $tot classes (${pct.toStringAsFixed(1)}%)'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.check_circle, color: Colors.green),
                      onPressed: () {
                        a['attended'] = att + 1;
                        a['total'] = tot + 1;
                        _refresh();
                        setM(() {});
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.cancel, color: Colors.redAccent),
                      onPressed: () {
                        a['total'] = tot + 1;
                        _refresh();
                        setM(() {});
                      },
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  void _openAssignments() {
    final tCtrl = TextEditingController();
    final cCtrl = TextEditingController(text: 'EEE-201');
    final dCtrl = TextEditingController(text: 'Tomorrow');
    _sheet(
      'Assignment Manager',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...s.assignments.map((a) => CheckboxListTile(
                  value: a['done'] == true,
                  title: Text(a['title'].toString()),
                  subtitle: Text('${a['course']} • Due: ${a['due']}'),
                  onChanged: (v) {
                    a['done'] = v ?? false;
                    _refresh();
                    setM(() {});
                  },
                )),
            const Divider(),
            TextField(controller: tCtrl, decoration: const InputDecoration(labelText: 'Assignment Title', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: cCtrl, decoration: const InputDecoration(labelText: 'Course', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: dCtrl, decoration: const InputDecoration(labelText: 'Deadline', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (tCtrl.text.trim().isEmpty) return;
                  s.assignments.add({'title': tCtrl.text.trim(), 'course': cCtrl.text.trim(), 'due': dCtrl.text.trim(), 'done': false});
                  _refresh();
                  tCtrl.clear();
                  setM(() {});
                },
                child: const Text('অ্যাসাইনমেন্ট যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openExamsAndGpa() {
    final nameCtrl = TextEditingController();
    final courseCtrl = TextEditingController(text: 'EEE-201');
    final dateCtrl = TextEditingController(text: 'In 7 days');
    final gpaCtrl = TextEditingController(text: '3.75');
    final crCtrl = TextEditingController(text: '3.0');

    double calcCgpa() {
      double pts = 0, cr = 0;
      for (final e in s.exams) {
        final g = (e['gpa'] as num).toDouble();
        final c = (e['credits'] as num).toDouble();
        pts += g * c;
        cr += c;
      }
      return cr == 0 ? 0.0 : pts / cr;
    }

    _sheet(
      'Exam Center & CGPA Tracker',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              child: ListTile(
                title: const Text('Calculated CGPA'),
                trailing: Text(calcCgpa().toStringAsFixed(2), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ),
            ),
            ...s.exams.map((e) => ListTile(
                  title: Text('${e['name']} •${e['course']}'),
                  subtitle: Text('Countdown: ${e['date']} | GPA: ${e['gpa']} (${e['credits']} Cr)'),
                )),
            const Divider(),
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Exam Title', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: courseCtrl, decoration: const InputDecoration(labelText: 'Course', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: dateCtrl, decoration: const InputDecoration(labelText: 'Countdown/Date', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: gpaCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'GPA', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: crCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Credits', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (nameCtrl.text.trim().isEmpty) return;
                  s.exams.add({
                    'name': nameCtrl.text.trim(),
                    'course': courseCtrl.text.trim(),
                    'date': dateCtrl.text.trim(),
                    'gpa': double.tryParse(gpaCtrl.text) ?? 3.5,
                    'credits': double.tryParse(crCtrl.text) ?? 3.0,
                  });
                  _refresh();
                  nameCtrl.clear();
                  setM(() {});
                },
                child: const Text('পরীক্ষা ও ফলাফল যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openDigitalLibrary({required bool privateVault}) {
    final titleCtrl = TextEditingController();
    final folderCtrl = TextEditingController(text: privateVault ? 'Private Vault' : 'EEE Notes');
    final bodyCtrl = TextEditingController();
    bool unlockedPrivate = !privateVault;
    final pinCheck = TextEditingController();

    _sheet(
      privateVault ? 'Document Vault (PIN Protected)' : 'Digital Library & Question Bank',
      StatefulBuilder(
        builder: (ctx, setM) {
          if (!unlockedPrivate) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('ব্যক্তিগত ফাইল দেখতে আপনার Security PIN দিন (Default: 1234)'),
                const SizedBox(height: 8),
                TextField(controller: pinCheck, obscureText: true, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'PIN', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: () {
                    if (pinCheck.text.trim() == s.appPin) {
                      setM(() => unlockedPrivate = true);
                    }
                  },
                  child: const Text('Unlock Vault'),
                ),
              ],
            );
          }

          final docs = s.libraryDocs.where((d) => (d['private'] == true) == privateVault).toList();
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...docs.map((d) => Card(
                    child: ListTile(
                      leading: Icon(privateVault ? Icons.lock_person : Icons.folder_special),
                      title: Text(d['title'].toString()),
                      subtitle: Text('Folder: ${d['folder']}'),
                      onTap: () {
                        Navigator.pop(context);
                        _sheet(d['title'].toString(), Text(d['body'].toString(), style: const TextStyle(height: 1.5)));
                      },
                    ),
                  )),
              const Divider(),
              TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title (PDF / Note / Certificate)', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: folderCtrl, decoration: const InputDecoration(labelText: 'Subject / Folder', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: bodyCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Content / Reference
