import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toggle_switch_ce/toggle_switch.dart';

void main() {
  testWidgets('reducing the number of labels does not throw (#95)',
      (tester) async {
    var labels = ['A', 'B', 'C'];
    late StateSetter update;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: StatefulBuilder(builder: (context, setState) {
          update = setState;
          return ToggleSwitch(
            totalSwitches: labels.length,
            labels: labels,
            onToggle: (_) {},
          );
        }),
      ),
    ));
    update(() => labels = ['A', 'B']);
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('C'), findsNothing);

    update(() => labels = ['A', 'B', 'C', 'D']);
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('D'), findsOneWidget);
  });
}
