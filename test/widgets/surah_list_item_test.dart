import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';
import 'package:quran_app/presentation/widgets/surah_list_item.dart';

void main() {
  const tSurah = SurahEntity(
    number: 1,
    name: 'سُورَةُ ٱلْفَاتِحَةِ',
    englishName: 'Al-Faatiha',
    englishNameTranslation: 'The Opening',
    numberOfAyahs: 7,
    revelationType: 'Meccan',
  );

  testWidgets('renders englishName and other metadata correctly', (
    WidgetTester tester,
  ) async {
    // arrange
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SurahListItem(surah: tSurah, onTap: () {}),
        ),
      ),
    );

    // assert
    expect(find.text('Al-Faatiha'), findsOneWidget);
    expect(find.text('The Opening'), findsOneWidget);
    expect(find.text('7 Ayahs'), findsOneWidget);
    expect(find.text('سُورَةُ ٱلْفَاتِحَةِ'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('triggers onTap callback when tapped', (
    WidgetTester tester,
  ) async {
    // arrange
    bool wasTapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SurahListItem(
            surah: tSurah,
            onTap: () {
              wasTapped = true;
            },
          ),
        ),
      ),
    );

    // act
    await tester.tap(find.byType(SurahListItem));
    await tester.pumpAndSettle();

    // assert
    expect(wasTapped, true);
  });
}
