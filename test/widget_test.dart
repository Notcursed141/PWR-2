import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zametki/main.dart';

void main() {
  testWidgets('заметку можно сохранить, изменить и удалить', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Заметок пока нет'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Купить хлеб');
    await tester.tap(find.text('Сохранить'));
    await tester.pump();

    expect(find.text('Купить хлеб'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.edit));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Купить молоко');
    await tester.tap(find.text('Сохранить'));
    await tester.pump();

    expect(find.text('Купить молоко'), findsOneWidget);
    expect(find.text('Купить хлеб'), findsNothing);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    expect(find.text('Заметок пока нет'), findsOneWidget);
  });
}
