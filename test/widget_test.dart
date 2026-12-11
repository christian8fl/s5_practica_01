import 'package:flutter_test/flutter_test.dart';
import 'package:s5_practica_01/main.dart';

void main() {
  testWidgets('Tarjeta de Perfil carga correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const ProfileCardApp());

    expect(find.text('Tarjeta de Perfil'), findsOneWidget);
  });
}