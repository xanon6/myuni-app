import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyUniApp());
}

class LocalStore {
  static File get _file =>
      File('${Directory.systemTemp.path}/myuni_app_store.json');

  static Future<Map<String, dynamic>> read() async {
    try {
      if (await _file.exists()) {
        final raw = await _file.readAsString();
        if (raw.trim().isNotEmpty) {
          return jsonDecode(raw) as Map<String, dynamic>;
        }
      }
    } catch (_) {}
    return <String, dynamic>{};
  }

  static Future<void> write(Map<String, dynamic> map) async {
    try {
      await _file.writeAsString(jsonEncode(map), flush: true);
    } catch (_) {}
  }
}

class MyUniApp extends StatefulWidget {
  const MyUniApp({super.key});

  @override
  State<MyUniApp> createState() => _MyUniAppState();
}

class _MyUniAppState extends State<MyUniApp> {
  bool ready = false;
  bool darkMode = true;
  bool pinLock = false;
  bool locked = false;
  String pin = '1234';

  String studentName = 'Abdullah';
  String semester = '2nd Semester';
  String section = 'Section B';
  String university = 'USTC';

  List<Map<String, dynamic>> courses = [
    {'code': 'EEE-201', 'title': 'Electrical Circuits II', 'credits': 3.0},
    {'code': 'MATH-203', 'title': 'Differential Equations', 'credits': 3.0},
  ];

  List<Map<String, dynamic>> routines = [
    {'day': 'Sun', 'time': '09:00 AM', 'subject': 'Electrical Circuits II', 'room': '302'},
    {'day': 'Mon', 'time': '10:30 AM', 'subject': 'Differential Equations', 'room': '204'},
  ];

  List<Map<String, dynamic>> attendance = [
    {'course': 'Electrical Circuits II', 'present': 18, 'total': 20},
    {'course': 'Differential Equations', 'present': 15, 'total': 18},
  ];

  List<Map<String, dynamic>> assignments = [
    {'title': 'Circuit Lab Report', 'course': 'EEE-201', 'due': 'Tomorrow', 'done': false},
  ];

  List<Map<String, dynamic>> exams = [
    {'title': 'Midterm Exam', 'course': 'EEE-201', 'gpa': 3.75, 'credits': 3.0},
  ];

  List<Map<String, dynamic>> notes = [
    {'title': 'Thevenin & Circuit Note', 'private': false, 'body': 'Open load -> find Vth -> find Rth -> IL = Vth / (Rth + RL).'},
    {'title': 'Private Vault Note', 'private': true, 'body': 'Protected personal note.'},
  ];

  List<Map<String, dynamic>> expenses = [
    {'title': 'Monthly Budget', 'amount': 8000.0, 'kind': 'budget'},
    {'title': 'Food & Transport', 'amount': 700.0, 'kind': 'expense'},
  ];

  List<Map<String, dynamic>> tasks = [
    {'title': 'Complete study & lab review', 'done': false},
  ];

  List<Map<String, dynamic>> events = [
    {'title': 'University Seminar & Club Event', 'date': 'This Friday'},
  ];

  List<Map<String, dynamic>> chat = [
    {'from': 'ai', 'text': 'হ্যালো! আমি MyUni AI Tutor। পড়াশোনার যেকোনো প্রশ্ন লিখুন।'},
  ];

  @override
  void initState() {
    super.initState();
    _initStore();
  }

  Future<void> _initStore() async {
    final data = await LocalStore.read();
    if (data.isNotEmpty) {
      setState(() {
        darkMode = data['darkMode'] ?? darkMode;
        pinLock = data['pinLock'] ?? pinLock;
        pin = data['pin'] ?? pin;
        locked = pinLock;
        studentName = data['studentName'] ?? studentName;
        semester = data['semester'] ?? semester;
        section = data['section'] ?? section;
        university = data['university'] ?? university;
        if (data['courses'] is List) {
          courses = (data['courses'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['routines'] is List) {
          routines = (data['routines'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['attendance'] is List) {
          attendance = (data['attendance'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['assignments'] is List) {
          assignments = (data['assignments'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['exams'] is List) {
          exams = (data['exams'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['notes'] is List) {
          notes = (data['notes'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['expenses'] is List) {
          expenses = (data['expenses'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['tasks'] is List) {
          tasks = (data['tasks'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
        if (data['events'] is List) {
          events = (data['events'] as List)
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();
        }
      });
    }
    setState(() => ready = true);
  }

  Map<String, dynamic> _asMap() => {
        'darkMode': darkMode,
        'pinLock': pinLock,
        'pin': pin,
        'studentName': studentName,
        'semester': semester,
        'section': section,
        'university': university,
        'courses': courses,
        'routines': routines,
        'attendance': attendance,
        'assignments': assignments,
        'exams': exams,
        'notes': notes,
        'expenses': expenses,
        'tasks': tasks,
        'events': events,
      };

  Future<void> _save() async {
    await LocalStore.write(_asMap());
  }

  @override
  Widget build(BuildContext context) {
    if (!ready) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyUni',
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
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
      home: locked
          ? PinLockView(
              correctPin: pin,
              onUnlock: () => setState(() => locked = false),
            )
          : HomeShell(state: this),
    );
  }
}

class PinLockView extends StatefulWidget {
  final String correctPin;
  final VoidCallback onUnlock;

  const PinLockView({super.key, required this.correctPin, required this.onUnlock});

  @override
  State<PinLockView> createState() => _PinLockViewState();
}

class _PinLockViewState extends State<PinLockView> {
  final TextEditingController pinCtrl = TextEditingController();
  String errText = '';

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
                controller: pinCtrl,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter PIN',
                  errorText: errText.isEmpty ? null : errText,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: () {
                    if (pinCtrl.text.trim() == widget.correctPin) {
                      widget.onUnlock();
                    } else {
                      setState(() => errText = 'ভুল PIN');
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

class HomeShell extends StatefulWidget {
  final _MyUniAppState state;

  const HomeShell({super.key, required this.state});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;
  final TextEditingController chatCtrl = TextEditingController();

  _MyUniAppState get s => widget.state;

  void _refresh() {
    s._save();
    setState(() {});
    s.setState(() {});
  }

  void _sheet(String title, Widget content) {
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
              content,
            ],
          ),
        ),
      ),
    );
  }

  void _openCourses() {
    final code = TextEditingController();
    final title = TextEditingController();
    final cr = TextEditingController(text: '3.0');
    _sheet(
      'কোর্সসমূহ',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...s.courses.map((c) => ListTile(
                  title: Text('${c['code']} • ${c['title']}'),
                  subtitle: Text('${c['credits']} Credits'),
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
                  s.courses.add({
                    'code': code.text.trim().isEmpty ? 'SUB-101' : code.text.trim(),
                    'title': title.text.trim(),
                    'credits': double.tryParse(cr.text) ?? 3.0,
                  });
                  _refresh();
                  code.clear();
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

  void _openRoutine() {
    final day = TextEditingController(text: 'Tue');
    final time = TextEditingController(text: '10:00 AM');
    final sub = TextEditingController();
    final room = TextEditingController(text: '301');
    _sheet(
      'ক্লাস রুটিন',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...s.routines.map((r) => ListTile(
                  title: Text('${r['day']} • ${r['time']} — ${r['subject']}'),
                  subtitle: Text('Room ${r['room']}'),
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
                  s.routines.add({
                    'day': day.text.trim(),
                    'time': time.text.trim(),
                    'subject': sub.text.trim(),
                    'room': room.text.trim(),
                  });
                  _refresh();
                  sub.clear();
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

  void _openAttendance() {
    _sheet(
      'উপস্থিতি',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: s.attendance.map((a) {
            final p = a['present'] as int;
            final t = a['total'] as int;
            final pct = t == 0 ? 100.0 : (p / t) * 100.0;
            return ListTile(
              title: Text(a['course'].toString()),
              subtitle: Text('$p / $t (${pct.toStringAsFixed(1)}%)'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.check_circle, color: Colors.green),
                    onPressed: () {
                      a['present'] = p + 1;
                      a['total'] = t + 1;
                      _refresh();
                      setM(() {});
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.cancel, color: Colors.redAccent),
                    onPressed: () {
                      a['total'] = t + 1;
                      _refresh();
                      setM(() {});
                    },
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  void _openAssignments() {
    final t = TextEditingController();
    final c = TextEditingController(text: 'EEE-201');
    final d = TextEditingController(text: 'Tomorrow');
    _sheet(
      'অ্যাসাইনমেন্ট',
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
            TextField(controller: t, decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: c, decoration: const InputDecoration(labelText: 'Course', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: d, decoration: const InputDecoration(labelText: 'Due Date', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (t.text.trim().isEmpty) return;
                  s.assignments.add({
                    'title': t.text.trim(),
                    'course': c.text.trim(),
                    'due': d.text.trim(),
                    'done': false,
                  });
                  _refresh();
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

  void _openExamsCgpa() {
    final title = TextEditingController();
    final gpa = TextEditingController(text: '3.75');
    final cr = TextEditingController(text: '3.0');

    double calc() {
      double pts = 0, tot = 0;
      for (final e in s.exams) {
        final g = (e['gpa'] as num).toDouble();
        final c = (e['credits'] as num).toDouble();
        pts += g * c;
        tot += c;
      }
      return tot == 0 ? 0.0 : pts / tot;
    }

    _sheet(
      'পরীক্ষা ও CGPA',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              child: ListTile(
                title: const Text('CGPA'),
                trailing: Text(calc().toStringAsFixed(2), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
            ...s.exams.map((e) => ListTile(
                  title: Text(e['title'].toString()),
                  subtitle: Text('GPA: ${e['gpa']} • Credits: ${e['credits']}'),
                )),
            const Divider(),
            TextField(controller: title, decoration: const InputDecoration(labelText: 'Exam Title', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: gpa, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'GPA', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: cr, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Credits', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (title.text.trim().isEmpty) return;
                  s.exams.add({
                    'title': title.text.trim(),
                    'course': 'EEE',
                    'gpa': double.tryParse(gpa.text) ?? 3.5,
                    'credits': double.tryParse(cr.text) ?? 3.0,
                  });
                  _refresh();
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

  void _openNotes({required bool priv}) {
    final t = TextEditingController();
    final b = TextEditingController();
    _sheet(
      priv ? 'Private Notes' : 'ডিজিটাল লাইব্রেরি',
      StatefulBuilder(
        builder: (ctx, setM) {
          final list = s.notes.where((n) => (n['private'] == true) == priv).toList();
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...list.map((n) => Card(
                    child: ListTile(
                      title: Text(n['title'].toString()),
                      subtitle: Text(n['body'].toString()),
                    ),
                  )),
              const Divider(),
              TextField(controller: t, decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: b, decoration: const InputDecoration(labelText: 'Note', border: OutlineInputBorder())),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (t.text.trim().isEmpty) return;
                    s.notes.add({
                      'title': t.text.trim(),
                      'private': priv,
                      'body': b.text.trim().isEmpty ? 'Saved.' : b.text.trim(),
                    });
                    _refresh();
                    t.clear();
                    b.clear();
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

  void _openExpense() {
    final t = TextEditingController();
    final a = TextEditingController();
    String kind = 'expense';

    double bal() {
      double b = 0;
      for (final x in s.expenses) {
        final v = (x['amount'] as num).toDouble();
        b += x['kind'] == 'budget' ? v : -v;
      }
      return b;
    }

    _sheet(
      'খরচ ও বাজেট',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              child: ListTile(
                title: const Text('Balance'),
                trailing: Text(bal().toStringAsFixed(0), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            ...s.expenses.map((x) => ListTile(
                  title: Text(x['title'].toString()),
                  subtitle: Text(x['kind'].toString()),
                  trailing: Text('${x['amount']}'),
                )),
            const Divider(),
            TextField(controller: t, decoration: const InputDecoration(labelText: 'বিবরণ', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: a, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: kind,
              items: const [
                DropdownMenuItem(value: 'expense', child: Text('Expense')),
                DropdownMenuItem(value: 'budget', child: Text('Budget')),
              ],
              onChanged: (v) => setM(() => kind = v ?? 'expense'),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final val = double.tryParse(a.text) ?? 0;
                  if (t.text.trim().isEmpty || val <= 0) return;
                  s.expenses.add({'title': t.text.trim(), 'amount': val, 'kind': kind});
                  _refresh();
                  t.clear();
                  a.clear();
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

  void _openPlanner() {
    final t = TextEditingController();
    _sheet(
      'Daily Planner',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...s.tasks.map((p) => CheckboxListTile(
                  value: p['done'] == true,
                  title: Text(p['title'].toString()),
                  onChanged: (v) {
                    p['done'] = v ?? false;
                    _refresh();
                    setM(() {});
                  },
                )),
            Row(
              children: [
                Expanded(child: TextField(controller: t, decoration: const InputDecoration(labelText: 'নতুন কাজ', border: OutlineInputBorder()))),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    if (t.text.trim().isEmpty) return;
                    s.tasks.add({'title': t.text.trim(), 'done': false});
                    _refresh();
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

  void _openEvents() {
    final t = TextEditingController();
    final d = TextEditingController(text: 'Upcoming');
    _sheet(
      'ইভেন্ট ও রিমাইন্ডার',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...s.events.map((e) => ListTile(
                  title: Text(e['title'].toString()),
                  subtitle: Text(e['date'].toString()),
                )),
            const Divider(),
            TextField(controller: t, decoration: const InputDecoration(labelText: 'Event', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: d, decoration: const InputDecoration(labelText: 'Date', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (t.text.trim().isEmpty) return;
                  s.events.add({'title': t.text.trim(), 'date': d.text.trim()});
                  _refresh();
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

  void _openSettings() {
    final nameCtrl = TextEditingController(text: s.studentName);
    final pinCtrl = TextEditingController(text: s.pin);
    final backup = const JsonEncoder.withIndent('  ').convert(s._asMap());

    _sheet(
      'প্রোফাইল, PIN ও Backup',
      StatefulBuilder(
        builder: (ctx, setM) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            SwitchListTile(
              title: const Text('Enable PIN Lock'),
              value: s.pinLock,
              onChanged: (v) {
                s.pinLock = v;
                _refresh();
                setM(() {});
              },
            ),
            TextField(controller: pinCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'PIN Code', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (nameCtrl.text.trim().isNotEmpty) s.studentName = nameCtrl.text.trim();
                  if (pinCtrl.text.trim().length >= 4) s.pin = pinCtrl.text.trim();
                  _refresh();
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
                  Clipboard.setData(ClipboardData(text: backup));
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

  Widget _home() {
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
              icon: Icon(s.darkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                s.darkMode = !s.darkMode;
                _refresh();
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
              Text('স্বাগতম, ${s.studentName}!', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text('${s.semester} • ${s.section} • ${s.university}', style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _tile(Icons.assignment, 'অ্যাসাইনমেন্ট', 'কাজ ও জমা দেওয়ার তারিখ', _openAssignments),
        _tile(Icons.schedule, 'ক্লাস রুটিন', 'ক্লাসের সময়সূচি', _openRoutine),
        _tile(Icons.fact_check, 'উপস্থিতি', 'কোর্স অনুযায়ী উপস্থিতি', _openAttendance),
        _tile(Icons.calculate, 'CGPA Calculator', 'GPA ও CGPA হিসাব', _openExamsCgpa),
        _tile(Icons.account_balance_wallet, 'খরচ ও বাজেট', 'দৈনিক খরচ ও বাজেট', _openExpense),
        _tile(Icons.check_circle_outline, 'Daily Planner', 'কাজ ও রিমাইন্ডার', _openPlanner),
      ],
    );
  }

  Widget _study() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('পড়াশোনা', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _tile(Icons.menu_book, 'কোর্সসমূহ', 'বিষয় ও ক্রেডিট', _openCourses),
        _tile(Icons.schedule, 'ক্লাস রুটিন', 'দিন ও সময়', _openRoutine),
        _tile(Icons.fact_check, 'উপস্থিতি', 'উপস্থিতি হিসাব', _openAttendance),
        _tile(Icons.assignment, 'অ্যাসাইনমেন্ট', 'কাজ পরিচালনা', _openAssignments),
        _tile(Icons.grade, 'পরীক্ষা ও CGPA', 'ফলাফল ও গ্রেড', _openExamsCgpa),
        _tile(Icons.library_books, 'ডিজিটাল লাইব্রেরি', 'নোটস ও গাইড', () => _openNotes(priv: false)),
        _tile(Icons.lock, 'Private Notes', 'ব্যক্তিগত নোটস', () => _openNotes(priv: true)),
      ],
    );
  }

  Widget _ai() {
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
            itemCount: s.chat.length,
            itemBuilder: (ctx, i) {
              final m = s.chat[i];
              final isUser = m['from'] == 'user';
              return Align(
                alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  constraints: const BoxConstraints(maxWidth: 310),
                  decoration: BoxDecoration(
                    color: isUser ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(m['text']!, style: TextStyle(color: isUser ? Theme.of(context).colorScheme.onPrimary : null)),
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
                    s.chat.add({'from': 'user', 'text': q});
                    s.chat.add({'from': 'ai', 'text': '"$q" টপিকটি সহজভাবে বুঝতে মূল সূত্র ও উদাহরণ অনুশীলন করুন।'});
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

  Widget _tools() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('টুলস ও প্রোফাইল', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _tile(Icons.calculate, 'CGPA Calculator', 'GPA ও CGPA হিসাব', _openExamsCgpa),
        _tile(Icons.account_balance_wallet, 'খরচ ও বাজেট', 'দৈনিক খরচ ও বাজেট', _openExpense),
        _tile(Icons.check_circle_outline, 'Daily Planner', 'কাজ ও লক্ষ্য', _openPlanner),
        _tile(Icons.event, 'ইভেন্ট ও রিমাইন্ডার', 'অনুষ্ঠান ও ডেডলাইন', _openEvents),
        _tile(Icons.person, 'প্রোফাইল, PIN ও Backup', 'তথ্য এডিট ও ব্যাকআপ', _openSettings),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_home(), _study(), _ai(), _tools()];
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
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
