import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyUniAllInOneApp());
}

class AppVaultStore {
  static File get _file => File('${Directory.systemTemp.path}/myuni_all_in_one_v1.json');

  static Future> load() async {
    try {
      if (await _file.exists()) {
        final raw = await _file.readAsString();
        if (raw.trim().isNotEmpty) {
          return jsonDecode(raw) as Map<String, dynamic>;
        }
      }
    } catch (_) {}
    return {};
  }

  static Future<void> save(Map<String, dynamic> map) async {
    try {
      await _file.writeAsString(jsonEncode(map), flush: true);
    } catch (_) {}
  }

  static Future<void> reset() async {
    try {
      if (await _file.exists()) {
        await _file.delete();
      }
    } catch (_) {}
  }
}

class MyUniAllInOneApp extends StatefulWidget {
  const MyUniAllInOneApp({super.key});

  @override
  State<MyUniAllInOneApp> createState() => _MyUniAllInOneAppState();
}

class _MyUniAllInOneAppState extends State<MyUniAllInOneApp> {
  bool loading = true;
  bool darkMode = true;
  double fontScale = 1.0;

  // Security & Session
  bool isLoggedIn = true;
  bool pinEnabled = true;
  bool isLocked = false;
  String pin = '1234';
  String recoveryHint = 'USTC2026';
  String email = 'abdullah.eee@ustc.edu.bd';
  List<String> logs = [
    'Session verified on device',
    'Offline-first local storage active',
  ];

  // Profile & AI Settings
  String studentName = 'Abdullah';
  String semester = '২য় সেমিস্টার';
  String section = 'Section B';
  String university = 'USTC';
  String aiProvider = 'Gemini';
  String apiKey = '';

  // Academic & Study
  List> courses = [
    {'code': 'EEE-201', 'name': 'Electrical Circuits II', 'credits': 3.0, 'progress': 0.72},
    {'code': 'MATH-203', 'name': 'Differential Equations', 'credits': 3.0, 'progress': 0.60},
    {'code': 'CSE-105', 'name': 'C Programming', 'credits': 3.0, 'progress': 0.80},
  ];

  List> routines = [
    {'day': 'Sun', 'time': '09:00 AM', 'subject': 'Electrical Circuits II', 'room': 'Room 302'},
    {'day': 'Sun', 'time': '11:00 AM', 'subject': 'Differential Equations', 'room': 'Room 204'},
    {'day': 'Mon', 'time': '10:00 AM', 'subject': 'C Programming', 'room': 'Lab 02'},
  ];

  List> attendance = [
    {'course': 'Electrical Circuits II', 'present': 18, 'total': 20},
    {'course': 'Differential Equations', 'present': 16, 'total': 18},
    {'course': 'C Programming', 'present': 14, 'total': 15},
  ];

  List> assignments = [
    {'title': 'Thevenin & Norton Lab Report', 'course': 'EEE-201', 'due': 'Tomorrow', 'done': false},
    {'title': 'ODE Problem Set & Graph', 'course': 'MATH-203', 'due': 'In 3 days', 'done': false},
  ];

  List> exams = [
    {'title': 'Midterm Exam', 'course': 'EEE-201', 'countdown': '4 days left', 'gpa': 3.75, 'credits': 3.0},
    {'title': 'Class Test 2', 'course': 'MATH-203', 'countdown': '8 days left', 'gpa': 3.50, 'credits': 3.0},
  ];

  List> docs = [
    {
      'title': 'Circuit Theorems & Step-by-Step Guide',
      'folder': 'EEE Library',
      'private': false,
      'note': 'Thevenin: Open load terminals -> find Vth -> turn off independent sources -> find Rth -> solve IL = Vth / (Rth + RL).',
    },
    {
      'title': 'Private Academic & Fee Vault',
      'folder': 'Private Vault',
      'private': true,
      'note': 'Confidential ID details, fee receipts & private documents.',
    },
  ];

  // Finance, Events, Planner & Group
  List> finance = [
    {'title': 'Monthly Budget', 'amount': 10000.0, 'category': 'Budget', 'kind': 'income'},
    {'title': 'Food & Transport', 'amount': 1250.0, 'category': 'Daily & Travel', 'kind': 'expense'},
    {'title': 'Semester Fee Paid', 'amount': 3500.0, 'category': 'Semester Fee', 'kind': 'expense'},
    {'title': 'Friend Receivable', 'amount': 600.0, 'category': 'Lending', 'kind': 'due'},
  ];

  List> events = [
    {'title': 'EEE Seminar & Tech Talk', 'date': 'Thursday 3:30 PM', 'tag': 'Seminar'},
    {'title': 'Cultural Program & Friends Hangout', 'date': 'Next Friday', 'tag': 'Cultural'},
    {'title': 'Special Birthday Reminder', 'date': 'July 15', 'tag': 'Birthday'},
  ];

  List> planner = [
    {'task': 'Practice Thevenin & ODE problems (1.5 hr)', 'tag': 'Study', 'done': false},
    {'task': 'Check daily expense & assignment deadline', 'tag': 'Routine', 'done': false},
  ];

  List> groupTasks = [
    {'group': 'EEE Study Group', 'task': 'Finalize lab circuit diagram & notes', 'done': false},
  ];

  List> chat = [
    {
      'from': 'ai',
      'text': 'আমি MyUni AI শিক্ষক। যেমন: "Thevenin Theorem বুঝি না" লিখলে বাংলায় ব্যাখ্যা, সার্কিট উদাহরণ ও ধাপে ধাপে সমাধান দেব।',
    },
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await AppVaultStore.load();
    if (data.isNotEmpty) {
      setState(() {
        darkMode = data['darkMode'] ?? darkMode;
        fontScale = (data['fontScale'] ?? 1.0).toDouble();
        pinEnabled = data['pinEnabled'] ?? pinEnabled;
        pin = data['pin'] ?? pin;
        isLocked = pinEnabled;
        studentName = data['studentName'] ?? studentName;
        semester = data['semester'] ?? semester;
        section = data['section'] ?? section;
        university = data['university'] ?? university;
        aiProvider = data['aiProvider'] ?? aiProvider;
        apiKey = data['apiKey'] ?? apiKey;
        courses = List>.from(data['courses'] ?? courses);
        routines = List>.from(data['routines'] ?? routines);
        attendance = List>.from(data['attendance'] ?? attendance);
        assignments = List>.from(data['assignments'] ?? assignments);
        exams = List>.from(data['exams'] ?? exams);
        docs = List>.from(data['docs'] ?? docs);
        finance = List>.from(data['finance'] ?? finance);
        events = List>.from(data['events'] ?? events);
        planner = List>.from(data['planner'] ?? planner);
        groupTasks = List>.from(data['groupTasks'] ?? groupTasks);
      });
    }
    setState(() => loading = false);
  }

  Map<String, dynamic> _map() => {
        'darkMode': darkMode,
        'fontScale': fontScale,
        'pinEnabled': pinEnabled,
        'pin': pin,
        'studentName': studentName,
        'semester': semester,
        'section': section,
        'university': university,
        'aiProvider': aiProvider,
        'apiKey': apiKey,
        'courses': courses,
        'routines': routines,
        'attendance': attendance,
        'assignments': assignments,
        'exams': exams,
        'docs': docs,
        'finance': finance,
        'events': events,
        'planner': planner,
        'groupTasks': groupTasks,
      };

  Future<void> _persist() async {
    await AppVaultStore.save(_map());
  }

  Future<void> _restoreJson(String raw) async {
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    setState(() {
      studentName = decoded['studentName'] ?? studentName;
      semester = decoded['semester'] ?? semester;
      section = decoded['section'] ?? section;
      university = decoded['university'] ?? university;
      if (decoded['courses'] is List) courses = List>.from(decoded['courses']);
      if (decoded['assignments'] is List) assignments = List>.from(decoded['assignments']);
      if (decoded['finance'] is List) finance = List>.from(decoded['finance']);
      if (decoded['events'] is List) events = List>.from(decoded['events']);
      if (decoded['planner'] is List) planner = List>.from(decoded['planner']);
    });
    await _persist();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(body: Center(child: CircularProgressIndicator())));
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyUni University Ecosystem',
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
          ? LoginScreen(
              email: email,
              onLogin: () {
                setState(() {
                  isLoggedIn = true;
                  logs.insert(0, 'Login successful at ${DateTime.now().hour}:${DateTime.now().minute}');
                });
              },
            )
          : isLocked
              ? PinScreen(
                  pin: pin,
                  hint: recoveryHint,
                  onUnlock: () => setState(() => isLocked = false),
                )
              : MyUniHub(app: this),
    );
  }
}

class LoginScreen extends StatefulWidget {
  final String email;
  final VoidCallback onLogin;

  const LoginScreen({super.key, required this.email, required this.onLogin});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController mail = TextEditingController(text: widget.email);
  final TextEditingController pass = TextEditingController(text: '••••••••');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_user, size: 60),
              const SizedBox(height: 12),
              const Text('MyUni Secure Login', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(controller: mail, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              const SizedBox(height: 10),
              TextField(controller: pass, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(onPressed: widget.onLogin, child: const Text('Login')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PinScreen extends StatefulWidget {
  final String pin;
  final String hint;
  final VoidCallback onUnlock;

  const PinScreen({super.key, required this.pin, required this.hint, required this.onUnlock});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final TextEditingController ctrl = TextEditingController();
  String err = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock, size: 58),
              const SizedBox(height: 12),
              const Text('MyUni Security Lock', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Text('Default PIN: 1234'),
              const SizedBox(height: 14),
              TextField(
                controller: ctrl,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: '4-Digit PIN', errorText: err.isEmpty ? null : err, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: () {
                    if (ctrl.text.trim() == widget.pin) {
                      widget.onUnlock();
                    } else {
                      setState(() => err = 'Wrong PIN • Hint: ${widget.hint}');
                    }
                  },
                  child: const Text('Unlock'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyUniHub extends StatefulWidget {
  final _MyUniAllInOneAppState app;

  const MyUniHub({super.key, required this.app});

  @override
  State<MyUniHub> createState() => _MyUniHubState();
}

class _MyUniHubState extends State<MyUniHub> {
  int tab = 0;
  final TextEditingController chatCtrl = TextEditingController();

  _MyUniAllInOneAppState get a => widget.app;

  void _sync() {
    a._persist();
    setState(() {});
    a.setState(() {});
  }

  void _sheet(String title, Widget body) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(left: 16, right: 16, top: 6, bottom: MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              body,
            ],
          ),
        ),
      ),
    );
  }

  // ---------- ACADEMIC & STUDY ----------
  void _openCourses() {
    final code = TextEditingController();
    final name = TextEditingController();
    final cr = TextEditingController(text: '3.0');
    _sheet(
      'কোর্স ও সেমিস্টার প্রোগ্রেস',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...a.courses.map((c) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${c['code']} • ${c['name']} (${c['credits']} Cr)', style: const TextStyle(fontWeight: FontWeight.bold)),
                        Slider(
                          value: (c['progress'] as num).toDouble(),
                          onChanged: (v) {
                            c['progress'] = v;
                            _sync();
                            setM(() {});
                          },
                        ),
                        Text('Syllabus Progress: ${(((c['progress'] as num).toDouble()) * 100).toStringAsFixed(0)}%'),
                      ],
                    ),
                  ),
                )),
            const Divider(),
            TextField(controller: code, decoration: const InputDecoration(labelText: 'Course Code', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: name, decoration: const InputDecoration(labelText: 'Course Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: cr, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Credits', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (name.text.trim().isEmpty) return;
                  a.courses.add({
                    'code': code.text.trim().isEmpty ? 'CRS-101' : code.text.trim(),
                    'name': name.text.trim(),
                    'credits': double.tryParse(cr.text) ?? 3.0,
                    'progress': 0.25,
                  });
                  _sync();
                  code.clear();
                  name.clear();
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

  void _openRoutine() {
    final day = TextEditingController(text: 'Tue');
    final time = TextEditingController(text: '10:30 AM');
    final sub = TextEditingController();
    final room = TextEditingController(text: 'Room 305');
    _sheet(
      'ক্লাস রুটিন',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...a.routines.map((r) => ListTile(
                  leading: const Icon(Icons.schedule),
                  title: Text('${r['day']} • ${r['time']} — ${r['subject']}'),
                  subtitle: Text(r['room'].toString()),
                )),
            const Divider(),
            Row(
              children: [
                Expanded(child: TextField(controller: day, decoration: const InputDecoration(labelText: 'Day', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: time, decoration: const InputDecoration(labelText: 'Time', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 8),
            TextField(controller: sub, decoration: const InputDecoration(labelText: 'Subject', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: room, decoration: const InputDecoration(labelText: 'Room', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (sub.text.trim().isEmpty) return;
                  a.routines.add({'day': day.text.trim(), 'time': time.text.trim(), 'subject': sub.text.trim(), 'room': room.text.trim()});
                  _sync();
                  sub.clear();
                  setM(() {});
                },
                child: const Text('রুটিন যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openAttendanceCalc() {
    final att = TextEditingController(text: '18');
    final tot = TextEditingController(text: '20');
    final tgt = TextEditingController(text: '75');
    String info = '';

    _sheet(
      'ক্লাস উপস্থিতি ও টার্গেট ক্যালকুলেটর',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...a.attendance.map((item) {
              final p = item['present'] as int;
              final t = item['total'] as int;
              final pct = t == 0 ? 100.0 : (p / t) * 100.0;
              return Card(
                child: ListTile(
                  title: Text(item['course'].toString()),
                  subtitle: Text('$p / $t (${pct.toStringAsFixed(1)}%)'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check_circle, color: Colors.green),
                        onPressed: () {
                          item['present'] = p + 1;
                          item['total'] = t + 1;
                          _sync();
                          setM(() {});
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.redAccent),
                        onPressed: () {
                          item['total'] = t + 1;
                          _sync();
                          setM(() {});
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),
            const Divider(),
            Row(
              children: [
                Expanded(child: TextField(controller: att, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Present', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: tot, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Total', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: tgt, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Target %', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final p = int.tryParse(att.text) ?? 0;
                  final t = int.tryParse(tot.text) ?? 1;
                  final target = (double.tryParse(tgt.text) ?? 75) / 100.0;
                  final cur = t == 0 ? 0.0 : (p / t) * 100.0;
                  int safeSkip = 0;
                  while (t + safeSkip + 1 > 0 && (p / (t + safeSkip + 1)) >= target) {
                    safeSkip++;
                  }
                  setM(() => info = 'Current: ${cur.toStringAsFixed(1)}% • Safe classes to skip: $safeSkip');
                },
                child: const Text('টার্গেট হিসাব করুন'),
              ),
            ),
            if (info.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(info, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ],
        ),
      ),
    );
  }

  void _openAssignments() {
    final t = TextEditingController();
    final c = TextEditingController(text: 'EEE-201');
    final d = TextEditingController(text: 'Tomorrow');
    _sheet(
      'Assignment Manager',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...a.assignments.map((item) => CheckboxListTile(
                  value: item['done'] == true,
                  title: Text(item['title'].toString()),
                  subtitle: Text('${item['course']} • Due: ${item['due']}'),
                  onChanged: (v) {
                    item['done'] = v ?? false;
                    _sync();
                    setM(() {});
                  },
                )),
            const Divider(),
            TextField(controller: t, decoration: const InputDecoration(labelText: 'Assignment Title', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: c, decoration: const InputDecoration(labelText: 'Course', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: d, decoration: const InputDecoration(labelText: 'Due Date', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (t.text.trim().isEmpty) return;
                  a.assignments.add({'title': t.text.trim(), 'course': c.text.trim(), 'due': d.text.trim(), 'done': false});
                  _sync();
                  t.clear();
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

  void _openExamsCgpa() {
    final title = TextEditingController();
    final course = TextEditingController(text: 'EEE-201');
    final count = TextEditingController(text: '4 days left');
    final gpa = TextEditingController(text: '3.75');
    final cr = TextEditingController(text: '3.0');

    double calcCgpa() {
      double pts = 0, totalCr = 0;
      for (final e in a.exams) {
        final g = (e['gpa'] as num).toDouble();
        final c = (e['credits'] as num).toDouble();
        pts += g * c;
        totalCr += c;
      }
      return totalCr == 0 ? 0.0 : pts / totalCr;
    }

    _sheet(
      'Exam Center & CGPA Calculator',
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
            ...a.exams.map((e) => ListTile(
                  title: Text('${e['title']} • ${e['course']}'),
                  subtitle: Text('${e['countdown']} | GPA: ${e['gpa']} (${e['credits']} Cr)'),
                )),
            const Divider(),
            TextField(controller: title, decoration: const InputDecoration(labelText: 'Exam Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: course, decoration: const InputDecoration(labelText: 'Course', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: count, decoration: const InputDecoration(labelText: 'Countdown', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: gpa, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'GPA', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: cr, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Credits', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (title.text.trim().isEmpty) return;
                  a.exams.add({
                    'title': title.text.trim(),
                    'course': course.text.trim(),
                    'countdown': count.text.trim(),
                    'gpa': double.tryParse(gpa.text) ?? 3.5,
                    'credits': double.tryParse(cr.text) ?? 3.0,
                  });
                  _sync();
                  title.clear();
                  setM(() {});
                },
                child: const Text('পরীক্ষা ও GPA যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openLibraryVault({required bool priv}) {
    final t = TextEditingController();
    final f = TextEditingController(text: priv ? 'Private Vault' : 'Subject Notes');
    final n = TextEditingController();
    bool ok = !priv;
    final pinIn = TextEditingController();

    _sheet(
      priv ? 'Document Vault (Private)' : 'Digital Library & Notes',
      StatefulBuilder(
        builder: (ctx, setM) {
          if (!ok) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Private Vault খুলতে PIN দিন (Default: 1234)'),
                const SizedBox(height: 8),
                TextField(controller: pinIn, obscureText: true, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'PIN', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: () {
                    if (pinIn.text.trim() == a.pin) setM(() => ok = true);
                  },
                  child: const Text('Unlock Vault'),
                ),
              ],
            );
          }

          final list = a.docs.where((d) => (d['private'] == true) == priv).toList();
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...list.map((d) => Card(
                    child: ListTile(
                      leading: Icon(priv ? Icons.lock_person : Icons.picture_as_pdf),
                      title: Text(d['title'].toString()),
                      subtitle: Text('Folder: ${d['folder']}'),
                      onTap: () {
                        Navigator.pop(context);
                        _sheet(d['title'].toString(), Text(d['note'].toString(), style: const TextStyle(height: 1.5)));
                      },
                    ),
                  )),
              const Divider(),
              TextField(controller: t, decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: f, decoration: const InputDecoration(labelText: 'Folder', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: n, maxLines: 2, decoration: const InputDecoration(labelText: 'Note / Summary / Details', border: OutlineInputBorder())),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (t.text.trim().isEmpty) return;
                    a.docs.add({'title': t.text.trim(), 'folder': f.text.trim(), 'private': priv, 'note': n.text.trim().isEmpty ? 'Saved note.' : n.text.trim()});
                    _sync();
                    t.clear();
                    n.clear();
                    setM(() {});
                  },
                  child: const Text('সেভ করুন'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ---------- AI TOOLS: CIRCUIT, MCQ & YOUTUBE HUB ----------
  void _openCircuitSolver() {
    final v = TextEditingController(text: '12');
    final r1 = TextEditingController(text: '4');
    final r2 = TextEditingController(text: '6');
    String out = '';

    _sheet(
      'Math & Circuit Solver (Series / Parallel / Power)',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(child: TextField(controller: v, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Voltage (V)', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: r1, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'R1 (Ω)', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: r2, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'R2 (Ω)', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final volt = double.tryParse(v.text) ?? 0;
                  final a1 = double.tryParse(r1.text) ?? 0;
                  final a2 = double.tryParse(r2.text) ?? 0;
                  final seriesR = a1 + a2;
                  final parallelR = (a1 > 0 && a2 > 0) ? (a1 * a2) / (a1 + a2) : 0.0;
                  final iSeries = seriesR > 0 ? volt / seriesR : 0.0;
                  setM(() {
                    out = 'Series Req = ${seriesR.toStringAsFixed(2)} Ω | Current I = ${iSeries.toStringAsFixed(2)} A\n'
                        'Parallel Req = ${parallelR.toStringAsFixed(2)} Ω';
                  });
                },
                child: const Text('ধাপে ধাপে হিসাব করুন'),
              ),
            ),
            if (out.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(out, style: const TextStyle(fontWeight: FontWeight.bold, height: 1.5)),
            ],
          ],
        ),
      ),
    );
  }

  void _openMcqPractice() {
    int chosen = -1;
    String msg = '';
    _sheet(
      'MCQ Practice & Model Test',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Thevenin Equivalent সার্কিটে লোড কারেন্টের সঠিক সূত্র কোনটি?', style: TextStyle(fontWeight: FontWeight.bold)),
            ...[
              'IL = Vth / (Rth + RL)',
              'IL = (Rth + RL) / Vth',
              'IL = Vth × RL',
            ].asMap().entries.map(
              (e) => RadioListTile<int>(
                value: e.key,
                groupValue: chosen,
                title: Text(e.value),
                onChanged: (val) {
                  setM(() {
                    chosen = val ?? -1;
                    msg = chosen == 0 ? 'সঠিক উত্তর! IL = Vth / (Rth + RL)' : 'আবার চেষ্টা করুন—সঠিক উত্তর হলো: IL = Vth / (Rth + RL)';
                  });
                },
              ),
            ),
            if (msg.isNotEmpty) Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  void _openYoutubeHub() {
    final topic = TextEditingController(text: 'Thevenin Theorem Bangla & English');
    String plan = '';
    _sheet(
      'YouTube Learning Hub & AI Video Helper',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: topic, decoration: const InputDecoration(labelText: 'টপিক লিখুন', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final t = topic.text.trim();
                  if (t.isEmpty) return;
                  setM(() {
                    plan = '• Bangla search: "$t bangla lecture"\n'
                        '• English search: "$t explained step by step"\n'
                        '• Ask AI tip: ভিডিওর যে অংশে সমস্যা, সেই টপিক বা সময় লিখে AI Tutor-এ প্রশ্ন করুন।';
                  });
                },
                child: const Text('স্টাডি সার্চ গাইড তৈরি করুন'),
              ),
            ),
            if (plan.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(plan, style: const TextStyle(height: 1.5)),
            ],
          ],
        ),
      ),
    );
  }

  // ---------- FINANCE, EVENTS, ANALYTICS & SECURITY ----------
  void _openFinance() {
    final t = TextEditingController();
    final amt = TextEditingController();
    String kind = 'expense';
    String cat = 'Daily & Travel';

    double sumOf(String k) => a.finance.where((x) => x['kind'] == k).fold(0.0, (p, x) => p + (x['amount'] as num).toDouble());

    _sheet(
      'Personal Finance, Budget & Semester Fee',
      StatefulBuilder(
        builder: (ctx, setM) {
          final inc = sumOf('income');
          final exp = sumOf('expense');
          final due = sumOf('due');
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(children: [const Text('Balance'), Text((inc - exp).toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))]),
                      Column(children: [const Text('Spent'), Text(exp.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))]),
                      Column(children: [const Text('বন্ধুর পাওনা'), Text(due.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))]),
                    ],
                  ),
                ),
              ),
              ...a.finance.map((x) => ListTile(
                    title: Text(x['title'].toString()),
                    subtitle: Text('${x['category']} • ${x['kind']}'),
                    trailing: Text('${x['amount']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  )),
              const Divider(),
              TextField(controller: t, decoration: const InputDecoration(labelText: 'বিবরণ', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: TextField(controller: amt, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount', border: OutlineInputBorder()))),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: kind,
                    items: const [
                      DropdownMenuItem(value: 'expense', child: Text('Expense')),
                      DropdownMenuItem(value: 'income', child: Text('Budget')),
                      DropdownMenuItem(value: 'due', child: Text('পাওনা')),
                    ],
                    onChanged: (v) => setM(() => kind = v ?? 'expense'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: cat,
                decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                items: const [
                  DropdownMenuItem(value: 'Daily & Travel', child: Text('খাবার ও যাতায়াত')),
                  DropdownMenuItem(value: 'Semester Fee', child: Text('Semester Fee')),
                  DropdownMenuItem(value: 'Lending', child: Text('বন্ধুর পাওনা')),
                  DropdownMenuItem(value: 'Budget', child: Text('মাসিক বাজেট')),
                ],
                onChanged: (v) => setM(() => cat = v ?? 'Daily & Travel'),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    final v = double.tryParse(amt.text) ?? 0;
                    if (t.text.trim().isEmpty || v <= 0) return;
                    a.finance.add({'title': t.text.trim(), 'amount': v, 'category': cat, 'kind': kind});
                    _sync();
                    t.clear();
                    amt.clear();
                    setM(() {});
                  },
                  child: const Text('যোগ করুন'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openEventsGroupsAnalytics() {
    final evT = TextEditingController();
    final evD = TextEditingController(text: 'Upcoming');
    final grpT = TextEditingController();
    final avgProg = a.courses.isEmpty ? 0.0 : a.courses.fold(0.0, (p, c) => p + (c['progress'] as num).toDouble()) / a.courses.length;

    _sheet(
      'Events, Group Tasks & Analytics',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                title: const Text('Semester Progress Analytics'),
                subtitle: LinearProgressIndicator(value: avgProg),
                trailing: Text('${(avgProg * 100).toStringAsFixed(0)}%'),
              ),
            ),
            const SizedBox(height: 8),
            const Text('University Events, Seminars & Birthdays', style: TextStyle(fontWeight: FontWeight.bold)),
            ...a.events.map((e) => ListTile(
                  leading: const Icon(Icons.celebration),
                  title: Text(e['title'].toString()),
                  subtitle: Text('${e['tag']} • ${e['date']}'),
                )),
            Row(
              children: [
                Expanded(child: TextField(controller: evT, decoration: const InputDecoration(labelText: 'New Event / Birthday', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: evD, decoration: const InputDecoration(labelText: 'Date', border: OutlineInputBorder()))),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (evT.text.trim().isEmpty) return;
                    a.events.add({'title': evT.text.trim(), 'date': evD.text.trim(), 'tag': 'Event'});
                    _sync();
                    evT.clear();
                    setM(() {});
                  },
                ),
              ],
            ),
            const Divider(),
            const Text('Friends & Study Group Tasks', style: TextStyle(fontWeight: FontWeight.bold)),
            ...a.groupTasks.map((g) => CheckboxListTile(
                  value: g['done'] == true,
                  title: Text(g['task'].toString()),
                  subtitle: Text(g['group'].toString()),
                  onChanged: (v) {
                    g['done'] = v ?? false;
                    _sync();
                    setM(() {});
                  },
                )),
            Row(
              children: [
                Expanded(child: TextField(controller: grpT, decoration: const InputDecoration(labelText: 'Add Group Task...', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (grpT.text.trim().isEmpty) return;
                    a.groupTasks.add({'group': 'Study Group', 'task': grpT.text.trim(), 'done': false});
                    _sync();
                    grpT.clear();
                    setM(() {});
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openSecurityBackup() {
    final pinIn = TextEditingController(text: a.pin);
    final keyIn = TextEditingController(text: a.apiKey);
    final backup = const JsonEncoder.withIndent('  ').convert(a._map());
    final restoreIn = TextEditingController(text: backup);

    _sheet(
      'Security, Backup, Restore & Settings',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              title: const Text('PIN Lock Enabled'),
              value: a.pinEnabled,
              onChanged: (v) {
                a.pinEnabled = v;
                _sync();
                setM(() {});
              },
            ),
            Row(
              children: [
                Expanded(child: TextField(controller: pinIn, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: '4-Digit PIN', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    if (pinIn.text.trim().length >= 4) {
                      a.pin = pinIn.text.trim();
                      a.logs.insert(0, 'PIN updated');
                      _sync();
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('PIN সেভ হয়েছে')));
                    }
                  },
                  child: const Text('Save PIN'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text('Font Size: '),
                Expanded(
                  child: Slider(
                    min: 0.85,
                    max: 1.25,
                    value: a.fontScale,
                    onChanged: (v) {
                      a.fontScale = v;
                      _sync();
                      setM(() {});
                    },
                  ),
                ),
              ],
            ),
            TextField(controller: keyIn, decoration: const InputDecoration(labelText: 'AI API Key (Gemini / ChatGPT)', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  a.apiKey = keyIn.text.trim();
                  _sync();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('API Key সংরক্ষিত হয়েছে')));
                },
                child: const Text('Save API Key'),
              ),
            ),
            const Divider(),
            const Text('Backup & Restore JSON', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextField(controller: restoreIn, maxLines: 3, decoration: const InputDecoration(border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy Backup'),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: restoreIn.text));
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Backup JSON কপি হয়েছে')));
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.restore),
                    label: const Text('Restore'),
                    onPressed: () async {
                      try {
                        await a._restoreJson(restoreIn.text);
                        _sync();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Restore সম্পন্ন হয়েছে')));
                        }
                      } catch (_) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('সঠিক JSON দিন')));
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      a.setState(() => a.isLoggedIn = false);
                    },
                    child: const Text('Logout'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      await AppVaultStore.reset();
                      a.logs.insert(0, 'Local storage reset');
                      _sync();
                    },
                    child: const Text('Wipe Local DB'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _reply(String q) {
    final l = q.toLowerCase();
    if (l.contains('thevenin')) {
      return '📘 **Thevenin Theorem (বাংলায়):**\n'
          'যেকোনো লিনিয়ার সার্কিটকে একটি ভোল্টেজ সোর্স (Vth) ও সিরিজ রেজিস্টর (Rth)-এ প্রকাশ করা যায়।\n'
          '১. Load খুলে Vth বের করুন।\n'
          '২. Independent sources বন্ধ করে Rth বের করুন।\n'
          '৩. IL = Vth / (Rth + RL) দিয়ে লোড কারেন্ট বের করুন।';
    }
    return '📚 **AI Study Guide ("$q"):**\n'
        '১. মূল সংজ্ঞা ও সূত্র আলাদা করুন।\n'
        '২. অন্তত ২টি উদাহরণ ধাপে ধাপে সমাধান করুন।\n'
        '৩. MCQ বা YouTube Learning Hub দিয়ে অনুশীলন করুন।';
  }

  Widget _homeTab() {
    final pending = a.assignments.where((x) => x['done'] != true).length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Icon(Icons.school, size: 28),
            const SizedBox(width: 8),
            const Text('MyUni', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Spacer(),
            IconButton(icon: const Icon(Icons.lock), onPressed: () => a.setState(() => a.isLocked = true)),
            IconButton(
              icon: Icon(a.darkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                a.darkMode = !a.darkMode;
                _sync();
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(colors: [Color(0xFF4776E6), Color(0xFF8E54E9)]),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('স্বাগতম, ${a.studentName}!', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text('${a.semester} • ${a.section} • ${a.university}', style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Text('Pending Assignments: $pending • Courses: ${a.courses.length}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.45,
          children: [
            _btn(Icons.menu_book, 'কোর্স ও রুটিন', _openCourses),
            _btn(Icons.fact_check, 'উপস্থিতি ও টার্গেট', _openAttendanceCalc),
            _btn(Icons.assignment, 'অ্যাসাইনমেন্ট ($pending)', _openAssignments),
            _btn(Icons.grade, 'Exam & CGPA', _openExamsCgpa),
            _btn(Icons.account_balance_wallet, 'Finance & Fee', _openFinance),
            _btn(Icons.lock_person, 'Private Vault', () => _openLibraryVault(priv: true)),
          ],
        ),
        const SizedBox(height: 16),
        const Text('আজকের পরিকল্পনা', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ...a.planner.map((p) => Card(
              child: CheckboxListTile(
                value: p['done'] == true,
                title: Text(p['task'].toString()),
                subtitle: Text(p['tag'].toString()),
                onChanged: (v) {
                  p['done'] = v ?? false;
                  _sync();
                },
              ),
            )),
      ],
    );
  }

  Widget _btn(IconData icon, String label, VoidCallback onTap) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 6),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _academicTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Academic & Library Hub', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _tile(Icons.menu_book, 'আমার কোর্স ও সিলেবাস প্রোগ্রেস', 'কোর্স ও অগ্রগতি', _openCourses),
        _tile(Icons.schedule, 'ক্লাস রুটিন', 'দিন ও সময়সূচি', _openRoutine),
        _tile(Icons.fact_check, 'ক্লাস উপস্থিতি ও টার্গেট', 'উপস্থিতি ও Safe Skip হিসাব', _openAttendanceCalc),
        _tile(Icons.assignment, 'Assignment Manager', 'ডেডলাইন ও সম্পন্ন অবস্থা', _openAssignments),
        _tile(Icons.grade, 'Exam Center & CGPA', 'কাউন্টডাউন ও CGPA হিসাব', _openExamsCgpa),
        _tile(Icons.library_books, 'Digital Library', 'নোটস, বই ও প্রশ্নব্যাংক', () => _openLibraryVault(priv: false)),
        _tile(Icons.lock_person, 'Private Document Vault', 'PIN সুরক্ষিত ব্যক্তিগত নথি', () => _openLibraryVault(priv: true)),
      ],
    );
  }

  Widget _aiTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
          child: Row(
            children: [
              const Expanded(child: Text('AI Tutor, Circuit & Learning Hub', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold))),
              ActionChip(
                label: const Text('Thevenin'),
                onPressed: () {
                  setState(() {
                    a.chat.add({'from': 'user', 'text': 'Thevenin Theorem বুঝি না'});
                    a.chat.add({'from': 'ai', 'text': _reply('thevenin')});
                  });
                },
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              ActionChip(label: const Text('Circuit Solver'), onPressed: _openCircuitSolver),
              const SizedBox(width: 8),
              ActionChip(label: const Text('MCQ Test'), onPressed: _openMcqPractice),
              const SizedBox(width: 8),
              ActionChip(label: const Text('YouTube Hub'), onPressed: _openYoutubeHub),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: a.chat.length,
            itemBuilder: (ctx, i) {
              final m = a.chat[i];
              final user = m['from'] == 'user';
              return Align(
                alignment: user ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  constraints: const BoxConstraints(maxWidth: 320),
                  decoration: BoxDecoration(
                    color: user ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(m['text']!, style: TextStyle(color: user ? Theme.of(context).colorScheme.onPrimary : null, height: 1.45)),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(child: TextField(controller: chatCtrl, decoration: const InputDecoration(hintText: 'প্রশ্ন লিখুন...', border: OutlineInputBorder()))),
              const SizedBox(width: 8),
              IconButton.filled(
                icon: const Icon(Icons.send),
                onPressed: () {
                  final q = chatCtrl.text.trim();
                  if (q.isEmpty) return;
                  setState(() {
                    a.chat.add({'from': 'user', 'text': q});
                    a.chat.add({'from': 'ai', 'text': _reply(q)});
                  });
                  chatCtrl.clear();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _toolsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Finance, Events & Security', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _tile(Icons.account_balance_wallet, 'Personal Finance & Semester Fee', 'খরচ, বাজেট ও বন্ধুর পাওনা', _openFinance),
        _tile(Icons.celebration, 'Events, Group Tasks & Analytics', 'সেমিনার, জন্মদিন ও প্রোগ্রেস', _openEventsGroupsAnalytics),
        _tile(Icons.security, 'Security, PIN, Backup & Restore', 'PIN লক, JSON ব্যাকআপ ও রিস্টোর', _openSecurityBackup),
      ],
    );
  }

  Widget _tile(IconData icon, String title, String sub, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_homeTab(), _academicTab(), _aiTab(), _toolsTab()];
    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: 'একাডেমিক'),
          NavigationDestination(icon: Icon(Icons.smart_toy_outlined), selectedIcon: Icon(Icons.smart_toy), label: 'AI শিক্ষক'),
          NavigationDestination(icon: Icon(Icons.shield_outlined), selectedIcon: Icon(Icons.shield), label: 'টুলস ও সিকিউরিটি'),
        ],
      ),
    );
  }
}
