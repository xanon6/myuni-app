import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyUniFreshApp());
}

class SimpleStorage {
  static File get _file => File('${Directory.systemTemp.path}/myuni_fresh_data.json');

  static Future> load() async {
    try {
      if (await _file.exists()) {
        final text = await _file.readAsString();
        if (text.trim().isNotEmpty) {
          return jsonDecode(text) as Map<String, dynamic>;
        }
      }
    } catch (_) {}
    return {};
  }

  static Future<void> save(Map<String, dynamic> data) async {
    try {
      await _file.writeAsString(jsonEncode(data), flush: true);
    } catch (_) {}
  }
}

class MyUniFreshApp extends StatefulWidget {
  const MyUniFreshApp({super.key});

  @override
  State<MyUniFreshApp> createState() => _MyUniFreshAppState();
}

class _MyUniFreshAppState extends State<MyUniFreshApp> {
  bool isReady = false;
  bool darkTheme = true;
  bool pinLockOn = false;
  bool lockedNow = false;
  String pin = '1234';

  String name = 'Abdullah';
  String semester = '২য় সেমিস্টার';
  String section = 'Section B';
  String university = 'USTC';
  String apiKey = '';

  List> courses = [
    {'code': 'EEE-201', 'title': 'Electrical Circuits II', 'credits': 3.0, 'progress': 0.65},
    {'code': 'MATH-203', 'title': 'Differential Equations', 'credits': 3.0, 'progress': 0.50},
  ];

  List> routines = [
    {'day': 'Sun', 'time': '09:00 AM', 'subject': 'Electrical Circuits II', 'room': 'Room 302'},
    {'day': 'Mon', 'time': '10:30 AM', 'subject': 'Differential Equations', 'room': 'Room 204'},
  ];

  List> attendance = [
    {'course': 'Electrical Circuits II', 'present': 18, 'total': 20},
    {'course': 'Differential Equations', 'present': 15, 'total': 18},
  ];

  List> assignments = [
    {'title': 'Circuit Lab Report', 'course': 'EEE-201', 'due': 'Tomorrow', 'done': false},
    {'title': 'Differential Equation Sheet', 'course': 'MATH-203', 'due': 'In 3 days', 'done': false},
  ];

  List> exams = [
    {'title': 'Midterm Exam', 'course': 'EEE-201', 'date': 'In 5 days', 'gpa': 3.75, 'credits': 3.0},
  ];

  List> libraryDocs = [
    {
      'title': 'Circuit & Math Study Note',
      'folder': 'Study Notes',
      'private': false,
      'content': 'KCL, KVL, Thevenin theorem, and differential equation step checklist.',
    },
    {
      'title': 'Private Document Note',
      'folder': 'Private Vault',
      'private': true,
      'content': 'Confidential personal note or document reference.',
    },
  ];

  List> expenses = [
    {'title': 'Monthly Budget', 'amount': 8000.0, 'type': 'budget'},
    {'title': 'Food & Transport', 'amount': 750.0, 'type': 'expense'},
  ];

  List> plannerTasks = [
    {'task': 'Complete 1 study topic & review notes', 'done': false},
  ];

  List> events = [
    {'title': 'University Seminar & Club Meetup', 'date': 'This Friday'},
    {'title': 'Birthday Reminder', 'date': 'July 15'},
  ];

  List> chatMessages = [
    {
      'from': 'ai',
      'text': 'হ্যালো! আমি MyUni AI Tutor। পড়াশোনার যেকোনো টপিক বা সূত্র নিয়ে প্রশ্ন করুন।',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final saved = await SimpleStorage.load();
    if (saved.isNotEmpty) {
      setState(() {
        darkTheme = saved['darkTheme'] ?? darkTheme;
        pinLockOn = saved['pinLockOn'] ?? pinLockOn;
        pin = saved['pin'] ?? pin;
        lockedNow = pinLockOn;
        name = saved['name'] ?? name;
        semester = saved['semester'] ?? semester;
        section = saved['section'] ?? section;
        university = saved['university'] ?? university;
        apiKey = saved['apiKey'] ?? apiKey;
        courses = List>.from(saved['courses'] ?? courses);
        routines = List>.from(saved['routines'] ?? routines);
        attendance = List>.from(saved['attendance'] ?? attendance);
        assignments = List>.from(saved['assignments'] ?? assignments);
        exams = List>.from(saved['exams'] ?? exams);
        libraryDocs = List>.from(saved['libraryDocs'] ?? libraryDocs);
        expenses = List>.from(saved['expenses'] ?? expenses);
        plannerTasks = List>.from(saved['plannerTasks'] ?? plannerTasks);
        events = List>.from(saved['events'] ?? events);
      });
    }
    setState(() => isReady = true);
  }

  Map<String, dynamic> _toJsonMap() => {
        'darkTheme': darkTheme,
        'pinLockOn': pinLockOn,
        'pin': pin,
        'name': name,
        'semester': semester,
        'section': section,
        'university': university,
        'apiKey': apiKey,
        'courses': courses,
        'routines': routines,
        'attendance': attendance,
        'assignments': assignments,
        'exams': exams,
        'libraryDocs': libraryDocs,
        'expenses': expenses,
        'plannerTasks': plannerTasks,
        'events': events,
      };

  Future<void> _saveNow() async {
    await SimpleStorage.save(_toJsonMap());
  }

  @override
  Widget build(BuildContext context) {
    if (!isReady) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyUni',
      themeMode: darkTheme ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3A6FF7),
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF4F7CFF),
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF070B19),
      ),
      home: lockedNow
          ? UnlockScreen(
              expectedPin: pin,
              onUnlock: () => setState(() => lockedNow = false),
            )
          : MyUniHomeScreen(app: this),
    );
  }
}

class UnlockScreen extends StatefulWidget {
  final String expectedPin;
  final VoidCallback onUnlock;

  const UnlockScreen({super.key, required this.expectedPin, required this.onUnlock});

  @override
  State<UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends State<UnlockScreen> {
  final TextEditingController ctrl = TextEditingController();
  String msg = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock, size: 56),
              const SizedBox(height: 12),
              const Text('PIN Lock', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextField(
                controller: ctrl,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter PIN',
                  errorText: msg.isEmpty ? null : msg,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: () {
                    if (ctrl.text.trim() == widget.expectedPin) {
                      widget.onUnlock();
                    } else {
                      setState(() => msg = 'PIN ভুল হয়েছে');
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

class MyUniHomeScreen extends StatefulWidget {
  final _MyUniFreshAppState app;

  const MyUniHomeScreen({super.key, required this.app});

  @override
  State<MyUniHomeScreen> createState() => _MyUniHomeScreenState();
}

class _MyUniHomeScreenState extends State<MyUniHomeScreen> {
  int currentTab = 0;
  final TextEditingController chatInput = TextEditingController();

  _MyUniFreshAppState get a => widget.app;

  void _updateState() {
    a._saveNow();
    setState(() {});
    a.setState(() {});
  }

  void _openBottomSheet(String title, Widget child) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 6,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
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

  void _showCoursesSheet() {
    final code = TextEditingController();
    final title = TextEditingController();
    final cr = TextEditingController(text: '3.0');
    _openBottomSheet(
      'আমার কোর্স',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...a.courses.map((c) => Card(
                  child: ListTile(
                    title: Text('${c['code']} • ${c['title']}'),
                    subtitle: Text('${c['credits']} Credits • Progress: ${(((c['progress'] as num).toDouble()) * 100).toStringAsFixed(0)}%'),
                  ),
                )),
            const Divider(),
            TextField(controller: code, decoration: const InputDecoration(labelText: 'Course Code', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: title, decoration: const InputDecoration(labelText: 'Course Title', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: cr, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Credits', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (title.text.trim().isEmpty) return;
                  a.courses.add({
                    'code': code.text.trim().isEmpty ? 'SUB-101' : code.text.trim(),
                    'title': title.text.trim(),
                    'credits': double.tryParse(cr.text) ?? 3.0,
                    'progress': 0.2,
                  });
                  _updateState();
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

  void _showRoutineSheet() {
    final day = TextEditingController(text: 'Tue');
    final time = TextEditingController(text: '10:00 AM');
    final sub = TextEditingController();
    final room = TextEditingController(text: 'Room 301');
    _openBottomSheet(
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
            TextField(controller: day, decoration: const InputDecoration(labelText: 'Day', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: time, decoration: const InputDecoration(labelText: 'Time', border: OutlineInputBorder())),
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
                  _updateState();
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

  void _showAttendanceSheet() {
    _openBottomSheet(
      'উপস্থিতি',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: a.attendance.map((item) {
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
                        _updateState();
                        setM(() {});
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.cancel, color: Colors.redAccent),
                      onPressed: () {
                        item['total'] = t + 1;
                        _updateState();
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

  void _showAssignmentsSheet() {
    final t = TextEditingController();
    final c = TextEditingController(text: 'EEE-201');
    final d = TextEditingController(text: 'Tomorrow');
    _openBottomSheet(
      'অ্যাসাইনমেন্ট',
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
                    _updateState();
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
                  _updateState();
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

  void _showExamsCgpaSheet() {
    final title = TextEditingController();
    final course = TextEditingController(text: 'EEE-201');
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

    _openBottomSheet(
      'পরীক্ষা ও CGPA ক্যালকুলেটর',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              child: ListTile(
                title: const Text('Calculated CGPA'),
                trailing: Text(calcCgpa().toStringAsFixed(2), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
            ...a.exams.map((e) => ListTile(
                  title: Text('${e['title']} • ${e['course']}'),
                  subtitle: Text('${e['date']} • GPA: ${e['gpa']} (${e['credits']} Cr)'),
                )),
            const Divider(),
            TextField(controller: title, decoration: const InputDecoration(labelText: 'Exam Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: course, decoration: const InputDecoration(labelText: 'Course', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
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
                    'date': 'Upcoming',
                    'gpa': double.tryParse(gpa.text) ?? 3.5,
                    'credits': double.tryParse(cr.text) ?? 3.0,
                  });
                  _updateState();
                  title.clear();
                  setM(() {});
                },
                child: const Text('যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLibrarySheet({required bool isPrivate}) {
    final t = TextEditingController();
    final n = TextEditingController();
    _openBottomSheet(
      isPrivate ? 'Private Notes & Docs' : 'ডিজিটাল লাইব্রেরি',
      StatefulBuilder(
        builder: (ctx, setM) {
          final list = a.libraryDocs.where((d) => (d['private'] == true) == isPrivate).toList();
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...list.map((d) => Card(
                    child: ListTile(
                      leading: Icon(isPrivate ? Icons.lock : Icons.menu_book),
                      title: Text(d['title'].toString()),
                      subtitle: Text(d['content'].toString()),
                    ),
                  )),
              const Divider(),
              TextField(controller: t, decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: n, decoration: const InputDecoration(labelText: 'Note / Details', border: OutlineInputBorder())),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (t.text.trim().isEmpty) return;
                    a.libraryDocs.add({
                      'title': t.text.trim(),
                      'folder': isPrivate ? 'Private' : 'Library',
                      'private': isPrivate,
                      'content': n.text.trim().isEmpty ? 'Saved note.' : n.text.trim(),
                    });
                    _updateState();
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

  void _showExpenseSheet() {
    final t = TextEditingController();
    final amt = TextEditingController();
    String type = 'expense';

    double bal() {
      double b = 0;
      for (final x in a.expenses) {
        final v = (x['amount'] as num).toDouble();
        b += x['type'] == 'budget' ? v : -v;
      }
      return b;
    }

    _openBottomSheet(
      'খরচ ও বাজেট',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              child: ListTile(
                title: const Text('Remaining Balance'),
                trailing: Text(bal().toStringAsFixed(0), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            ...a.expenses.map((x) => ListTile(
                  title: Text(x['title'].toString()),
                  subtitle: Text(x['type'].toString()),
                  trailing: Text('${x['amount']}'),
                )),
            const Divider(),
            TextField(controller: t, decoration: const InputDecoration(labelText: 'বিবরণ', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: amt, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: type,
                  items: const [
                    DropdownMenuItem(value: 'expense', child: Text('Expense')),
                    DropdownMenuItem(value: 'budget', child: Text('Budget')),
                  ],
                  onChanged: (v) => setM(() => type = v ?? 'expense'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final v = double.tryParse(amt.text) ?? 0;
                  if (t.text.trim().isEmpty || v <= 0) return;
                  a.expenses.add({'title': t.text.trim(), 'amount': v, 'type': type});
                  _updateState();
                  t.clear();
                  amt.clear();
                  setM(() {});
                },
                child: const Text('যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPlannerSheet() {
    final t = TextEditingController();
    _openBottomSheet(
      'Daily Planner',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...a.plannerTasks.map((p) => CheckboxListTile(
                  value: p['done'] == true,
                  title: Text(p['task'].toString()),
                  onChanged: (v) {
                    p['done'] = v ?? false;
                    _updateState();
                    setM(() {});
                  },
                )),
            Row(
              children: [
                Expanded(child: TextField(controller: t, decoration: const InputDecoration(labelText: 'নতুন কাজ...', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    if (t.text.trim().isEmpty) return;
                    a.plannerTasks.add({'task': t.text.trim(), 'done': false});
                    _updateState();
                    t.clear();
                    setM(() {});
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showEventsSheet() {
    final t = TextEditingController();
    final d = TextEditingController(text: 'Upcoming');
    _openBottomSheet(
      'ইভেন্ট ও রিমাইন্ডার',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...a.events.map((e) => ListTile(
                  leading: const Icon(Icons.event),
                  title: Text(e['title'].toString()),
                  subtitle: Text(e['date'].toString()),
                )),
            const Divider(),
            TextField(controller: t, decoration: const InputDecoration(labelText: 'Event / Reminder', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: d, decoration: const InputDecoration(labelText: 'Date', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (t.text.trim().isEmpty) return;
                  a.events.add({'title': t.text.trim(), 'date': d.text.trim()});
                  _updateState();
                  t.clear();
                  setM(() {});
                },
                child: const Text('যোগ করুন'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBackupProfileSheet() {
    final nameIn = TextEditingController(text: a.name);
    final semIn = TextEditingController(text: a.semester);
    final secIn = TextEditingController(text: a.section);
    final uniIn = TextEditingController(text: a.university);
    final pinIn = TextEditingController(text: a.pin);
    final jsonDump = const JsonEncoder.withIndent('  ').convert(a._toJsonMap());

    _openBottomSheet(
      'প্রোফাইল, PIN ও Backup',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameIn, decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextField(controller: semIn, decoration: const InputDecoration(labelText: 'Semester', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: secIn, decoration: const InputDecoration(labelText: 'Section', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                Expanded(child: TextField(controller: uniIn, decoration: const InputDecoration(labelText: 'University', border: OutlineInputBorder()))),
              ],
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              title: const Text('Enable PIN Lock'),
              value: a.pinLockOn,
              onChanged: (v) {
                a.pinLockOn = v;
                _updateState();
                setM(() {});
              },
            ),
            TextField(controller: pinIn, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'PIN Code', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  a.name = nameIn.text.trim().isEmpty ? 'Abdullah' : nameIn.text.trim();
                  a.semester = semIn.text.trim().isEmpty ? '২য় সেমিস্টার' : semIn.text.trim();
                  a.section = secIn.text.trim().isEmpty ? 'Section B' : secIn.text.trim();
                  a.university = uniIn.text.trim().isEmpty ? 'USTC' : uniIn.text.trim();
                  if (pinIn.text.trim().length >= 4) a.pin = pinIn.text.trim();
                  _updateState();
                  Navigator.pop(context);
                },
                child: const Text('সেভ করুন'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.copy),
                label: const Text('Copy Backup JSON'),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: jsonDump));
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Backup JSON কপি হয়েছে')));
                },
              ),
            ),
          ],
        ),
      ),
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

  Widget _homeTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Icon(Icons.school, size: 28),
            const SizedBox(width: 8),
            const Text('MyUni', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Spacer(),
            IconButton(
              icon: Icon(a.darkTheme ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                a.darkTheme = !a.darkTheme;
                _updateState();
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
              Text('স্বাগতম, ${a.name}!', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text('${a.semester} • ${a.section} • ${a.university}', style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _tile(Icons.assignment, 'অ্যাসাইনমেন্ট', 'কাজ ও জমা দেওয়ার শেষ তারিখ', _showAssignmentsSheet),
        _tile(Icons.schedule, 'ক্লাস রুটিন', 'ক্লাসের সময়সূচি', _showRoutineSheet),
        _tile(Icons.fact_check, 'উপস্থিতি', 'প্রতিটি কোর্সের উপস্থিতি', _showAttendanceSheet),
        _tile(Icons.calculate, 'CGPA / GPA Calculator', 'গ্রেড ও ফলাফলের হিসাব', _showExamsCgpaSheet),
        _tile(Icons.account_balance_wallet, 'খরচ ও বাজেট', 'দৈনিক ও মাসিক খরচ', _showExpenseSheet),
        _tile(Icons.check_circle_outline, 'Daily Planner', 'কাজ ও লক্ষ্য', _showPlannerSheet),
      ],
    );
  }

  Widget _studyTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('পড়াশোনা', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _tile(Icons.menu_book, 'আমার কোর্স', 'সেমিস্টার ও বিষয় পরিচালনা', _showCoursesSheet),
        _tile(Icons.schedule, 'ক্লাস রুটিন', 'ক্লাসের সময়সূচি', _showRoutineSheet),
        _tile(Icons.fact_check, 'উপস্থিতি', 'প্রতিটি কোর্সের উপস্থিতি', _showAttendanceSheet),
        _tile(Icons.assignment, 'অ্যাসাইনমেন্ট', 'কাজ ও জমা দেওয়ার শেষ তারিখ', _showAssignmentsSheet),
        _tile(Icons.grade, 'পরীক্ষা ও ফলাফল', 'পরীক্ষার রুটিন ও GPA', _showExamsCgpaSheet),
        _tile(Icons.library_books, 'ডিজিটাল লাইব্রেরি', 'নোট ও স্টাডি রিসোর্স', () => _showLibrarySheet(isPrivate: false)),
        _tile(Icons.lock, 'Private Notes', 'ব্যক্তিগত নোটস', () => _showLibrarySheet(isPrivate: true)),
      ],
    );
  }

  Widget _aiTab() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 14, 16, 6),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('AI Tutor', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: a.chatMessages.length,
            itemBuilder: (ctx, i) {
              final m = a.chatMessages[i];
              final user = m['from'] == 'user';
              return Align(
                alignment: user ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  constraints: const BoxConstraints(maxWidth: 310),
                  decoration: BoxDecoration(
                    color: user ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(m['text']!, style: TextStyle(color: user ? Theme.of(context).colorScheme.onPrimary : null)),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(child: TextField(controller: chatInput, decoration: const InputDecoration(hintText: 'প্রশ্ন লিখুন...', border: OutlineInputBorder()))),
              const SizedBox(width: 8),
              IconButton.filled(
                icon: const Icon(Icons.send),
                onPressed: () {
                  final q = chatInput.text.trim();
                  if (q.isEmpty) return;
                  setState(() {
                    a.chatMessages.add({'from': 'user', 'text': q});
                    a.chatMessages.add({
                      'from': 'ai',
                      'text': '"$q" বিষয়টি বুঝতে মূল সূত্র ও উদাহরণ আলাদা করে অনুশীলন করুন।',
                    });
                  });
                  chatInput.clear();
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
        const Text('টুলস ও প্রোফাইল', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _tile(Icons.calculate, 'CGPA / GPA Calculator', 'গ্রেড ও ফলাফলের হিসাব', _showExamsCgpaSheet),
        _tile(Icons.account_balance_wallet, 'খরচ ও বাজেট', 'দৈনিক ও মাসিক খরচ', _showExpenseSheet),
        _tile(Icons.check_circle_outline, 'Daily Planner', 'কাজ ও লক্ষ্য', _showPlannerSheet),
        _tile(Icons.event, 'ইভেন্ট ও রিমাইন্ডার', 'অনুষ্ঠান ও ডেডলাইন', _showEventsSheet),
        _tile(Icons.person, 'প্রোফাইল, PIN ও Backup', 'তথ্য এডিট ও ব্যাকআপ', _showBackupProfileSheet),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_homeTab(), _studyTab(), _aiTab(), _toolsTab()];
    return Scaffold(
      body: SafeArea(child: pages[currentTab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentTab,
        onDestinationSelected: (i) => setState(() => currentTab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: 'পড়াশোনা'),
          NavigationDestination(icon: Icon(Icons.smart_toy_outlined), selectedIcon: Icon(Icons.smart_toy), label: 'AI Tutor'),
          NavigationDestination(icon: Icon(Icons.grid_view), selectedIcon: Icon(Icons.grid_view_rounded), label: 'টুলস'),
        ],
      ),
    );
  }
}
