import 'package:flutter_test/flutter_test.dart';
import 'package:stuguard/main.dart';

void main() {
  testWidgets('shows STU-GUARD home screen', (tester) async {
    await tester.pumpWidget(const StuGuardApp());
    expect(find.text('STU-GUARD'), findsOneWidget);
    expect(find.text('Student Safety Companion'), findsOneWidget);
  });
}
