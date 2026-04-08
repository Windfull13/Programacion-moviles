import 'package:flutter_test/flutter_test.dart';

import 'package:examen/main.dart';

void main() {
  testWidgets('Renderiza la pantalla principal', (WidgetTester tester) async {
    await tester.pumpWidget(const StoreApp());

    expect(find.text('Tienda - Fake Store API'), findsOneWidget);
    expect(find.text('Crear producto'), findsOneWidget);
  });
}
