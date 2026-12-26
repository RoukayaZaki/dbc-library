import 'package:old_values_regression/probe.dart';

void require(bool ok, String message) {
  if (!ok) throw StateError(message);
}

Future<void> main(List<String> args) async {
  final enabled = args.single == 'on';
  var active = false;
  assert(active = true);
  require(active == enabled, 'Wrong assertion mode');

  final p = Probe();
  require(p.append(true) == 2 && p.calls == 1, 'Expected one mutation');
  require(p.reads == (enabled ? 1 : 0), 'Repeated old() must read once or never');
  require(p.plain() == 7, 'Wrapper without old()');
  final before = p.reads;
  var failed = false;
  try {
    await p.failAfterAwait();
  } on AssertionError catch (error) {
    require(error.message == 'deliberate failure', 'Unexpected postcondition');
    failed = true;
  }
  require(failed == enabled, 'Async postcondition mode');
  require(p.reads - before == (enabled ? 1 : 0), 'Async snapshot read count');

  final q = Probe();
  var rejected = false;
  try {
    q.append(false);
  } on AssertionError catch (error) {
    require(error.message == 'rejected', 'Unexpected precondition');
    rejected = true;
  }
  require(rejected == enabled && q.reads == 0, 'Precondition before capture');
  require(q.calls == (enabled ? 0 : 1), 'Method execution count');
  print('Mode ${args.single} passed. Snapshot reads across sync and async '
      'calls = ${p.reads}. Rejected input snapshot reads = ${q.reads}.');
}
