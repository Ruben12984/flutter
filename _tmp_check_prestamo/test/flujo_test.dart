import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prestamo_biblioteca/acceso_page.dart';
import 'package:prestamo_biblioteca/prestamo_page.dart';

void main() {
  testWidgets('acceso: validacion, intentos y bloqueo', (t) async {
    await t.pumpWidget(const MaterialApp(home: AccesoPage()));
    await t.tap(find.text('Entrar')); await t.pump();
    expect(find.text('Introduce el código'), findsOneWidget);
    await t.enterText(find.byType(TextFormField), '12345');
    await t.tap(find.text('Entrar')); await t.pump();
    expect(find.text('El código debe tener 6 dígitos'), findsOneWidget);
    for (var i = 2; i >= 1; i--) {
      await t.enterText(find.byType(TextFormField), '111111');
      await t.tap(find.text('Entrar')); await t.pump();
      expect(find.text('Código incorrecto. Intentos restantes: $i'), findsOneWidget);
    }
    await t.enterText(find.byType(TextFormField), '111111');
    await t.tap(find.text('Entrar')); await t.pump();
    expect(find.text('Acceso bloqueado. Contacta con la biblioteca.'), findsOneWidget);
    expect(t.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNull);
  });

  testWidgets('acceso correcto navega', (t) async {
    await t.pumpWidget(const MaterialApp(home: AccesoPage()));
    await t.enterText(find.byType(TextFormField), '202612');
    await t.tap(find.text('Entrar')); await t.pumpAndSettle();
    expect(find.byType(PrestamoPage), findsOneWidget);
  });

  testWidgets('prestamo: busqueda, contador y dialogos', (t) async {
    t.view.physicalSize = const Size(800, 2400); t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const MaterialApp(home: PrestamoPage()));
    expect(find.byType(Card), findsNWidgets(8));
    expect(find.text('0 / 3'), findsOneWidget);
    await t.enterText(find.byType(TextField), 'machado'); await t.pump();
    expect(find.text('Campos de Castilla'), findsOneWidget);
    expect(find.byType(Card), findsOneWidget);
    await t.enterText(find.byType(TextField), 'xyz'); await t.pump();
    expect(find.text('No se han encontrado libros'), findsOneWidget);
    await t.tap(find.byType(PopupMenuButton<String>)); await t.pumpAndSettle();
    await t.tap(find.text('Seleccionar todos')); await t.pumpAndSettle();
    expect(find.text('8 / 3'), findsOneWidget);
    await t.tap(find.text('Solicitar préstamo')); await t.pumpAndSettle();
    expect(find.text('Solo puedes llevarte 3 libros como máximo.'), findsOneWidget);
    await t.tap(find.text('Aceptar')); await t.pumpAndSettle();
    await t.tap(find.byType(PopupMenuButton<String>)); await t.pumpAndSettle();
    await t.tap(find.text('Limpiar selección')); await t.pumpAndSettle();
    await t.tap(find.text('Solicitar préstamo')); await t.pumpAndSettle();
    expect(find.text('Debes seleccionar al menos un libro.'), findsOneWidget);
    await t.tap(find.text('Aceptar')); await t.pumpAndSettle();
    await t.enterText(find.byType(TextField), ''); await t.pump();
    await t.tap(find.byType(Checkbox).at(0)); await t.tap(find.byType(Checkbox).at(4)); await t.pump();
    expect(find.text('2 / 3'), findsOneWidget);
    await t.tap(find.text('Solicitar préstamo')); await t.pumpAndSettle();
    expect(find.textContaining('• Campos de Castilla'), findsOneWidget);
    await t.tap(find.text('Cancelar')); await t.pumpAndSettle();
    expect(find.text('2 / 3'), findsOneWidget);
    await t.tap(find.text('Solicitar préstamo')); await t.pumpAndSettle();
    await t.tap(find.text('Confirmar')); await t.pumpAndSettle();
    expect(find.text('0 / 3'), findsOneWidget);
  });
}
