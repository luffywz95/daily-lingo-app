import 'package:daily_lingo_app/app.dart';
import 'package:daily_lingo_app/data/db/app_database.dart';
import 'package:daily_lingo_app/state/providers.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('DailyLingoApp renders 4 tabs and seeded starter pack',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final testDb = AppDatabase(NativeDatabase.memory());
    addTearDown(testDb.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(testDb),
        ],
        child: const DailyLingoApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('今日學習'), findsWidgets);
    expect(find.text('複習'), findsOneWidget);
    expect(find.text('歷史紀錄'), findsOneWidget);
    expect(find.text('設定'), findsOneWidget);
    expect(find.textContaining("Let's hit the road."), findsOneWidget);
  });
}
