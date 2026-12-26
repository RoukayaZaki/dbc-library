import 'package:design_by_contract/annotation.dart';

part 'probe.g.dart';

@Contract()
class _Probe {
  final List<int> items = [1];
  int reads = 0;
  int calls = 0;

  List<int> get observed {
    reads++;
    return items;
  }

  @Precondition({'allowed': 'rejected'})
  @Postcondition({
    'old(observed).length + 1 == result': 'snapshot length',
    'old(observed).first == 1': 'snapshot contents',
    'old(calls) + 1 == calls': 'call count',
  })
  int append(bool allowed) {
    calls++;
    items[0] = 2;
    items.add(3);
    return items.length;
  }

  @Postcondition({'old(observed).length == result': 'deliberate failure'})
  Future<int> failAfterAwait() async {
    await Future<void>.delayed(Duration.zero);
    return items.length + 1;
  }

  @Postcondition({'result == 7': 'plain return'})
  int plain() => 7;
}
