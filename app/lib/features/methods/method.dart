/// One entry of the in-app method library (`assets/methods/<lang>.json`).
/// Method names stay in their original language; explanations are local.
enum Evidence { strong, moderate, practice }

class Method {
  const Method({
    required this.id,
    required this.name,
    required this.evidence,
    required this.summary,
    required this.what,
    required this.how,
    required this.origin,
    required this.research,
    required this.sources,
  });

  final String id;
  final String name;
  final Evidence evidence;
  final String summary;
  final String what;
  final String how;
  final String origin;
  final String research;
  final List<String> sources;

  factory Method.fromJson(Map<String, dynamic> j) => Method(
    id: j['id'] as String,
    name: j['name'] as String,
    evidence: Evidence.values.byName(j['evidence'] as String),
    summary: j['summary'] as String,
    what: j['what'] as String,
    how: j['how'] as String,
    origin: j['origin'] as String,
    research: j['research'] as String,
    sources: (j['sources'] as List<dynamic>).cast<String>(),
  );
}

class MethodIds {
  static const implementationIntentions = 'implementation-intentions';
  static const goalSetting = 'goal-setting';
  static const selfMonitoring = 'self-monitoring';
  static const notifications = 'notifications';
  static const pomodoro = 'pomodoro';
  static const pareto = 'pareto';
  static const eisenhower = 'eisenhower';
  static const eatTheFrog = 'eat-the-frog';
  static const gtd = 'gtd';
}
