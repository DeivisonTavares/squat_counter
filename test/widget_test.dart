import 'package:flutter_test/flutter_test.dart';
import 'package:squat_counter/main.dart';

void main() {
  testWidgets('App inicia na tela de configuração', (WidgetTester tester) async {
    await tester.pumpWidget(const SquatCounterApp());
    expect(find.text('Squat Counter'), findsOneWidget);
  });
}
