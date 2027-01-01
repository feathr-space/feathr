import 'package:flutter_test/flutter_test.dart';

import 'package:material_ui/material_ui.dart';
import 'package:feathr/widgets/buttons.dart';

void main() {
  testWidgets('Action button renders properly', (WidgetTester tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: FeathrActionButton(onPressed: () {}, buttonText: "Click me!"),
      ),
    );
    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.text('Click me!'), findsOneWidget);
  });
}
