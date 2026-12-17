import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:proyecto01/main.dart';

void main() {
  testWidgets('La ficha de producto muestra sus elementos', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const App5());

    expect(find.text('Producto'), findsOneWidget);
    expect(find.text('Descripción del producto'), findsOneWidget);
    expect(find.text('Precio: \$99.99'), findsOneWidget);
    expect(find.text('Agregar al carrito'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
  });
}
