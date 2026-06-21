import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notesmanagersapp/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: NotesManagerApp()));

    // Verify that the app builds without crashing.
    expect(find.byType(NotesManagerApp), findsOneWidget);
  });
}
