import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_app/presentation/widgets/player_controls.dart';

void main() {
  testWidgets('shows pause icon when isPlaying is true', (
    WidgetTester tester,
  ) async {
    // arrange
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PlayerControls(
            isPlaying: true,
            onPlay: () {},
            onPause: () {},
            onStop: () {},
          ),
        ),
      ),
    );

    // assert
    expect(find.byIcon(Icons.pause_rounded), findsOneWidget);
    expect(find.byIcon(Icons.play_arrow_rounded), findsNothing);
  });

  testWidgets('shows play icon when isPlaying is false', (
    WidgetTester tester,
  ) async {
    // arrange
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PlayerControls(
            isPlaying: false,
            onPlay: () {},
            onPause: () {},
            onStop: () {},
          ),
        ),
      ),
    );

    // assert
    expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
    expect(find.byIcon(Icons.pause_rounded), findsNothing);
  });

  testWidgets('triggers onPause when pause is tapped', (
    WidgetTester tester,
  ) async {
    // arrange
    bool pauseTapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PlayerControls(
            isPlaying: true,
            onPlay: () {},
            onPause: () {
              pauseTapped = true;
            },
            onStop: () {},
          ),
        ),
      ),
    );

    // act
    await tester.tap(find.byIcon(Icons.pause_rounded));
    await tester.pumpAndSettle();

    // assert
    expect(pauseTapped, true);
  });

  testWidgets('triggers onPlay when play is tapped', (
    WidgetTester tester,
  ) async {
    // arrange
    bool playTapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PlayerControls(
            isPlaying: false,
            onPlay: () {
              playTapped = true;
            },
            onPause: () {},
            onStop: () {},
          ),
        ),
      ),
    );

    // act
    await tester.tap(find.byIcon(Icons.play_arrow_rounded));
    await tester.pumpAndSettle();

    // assert
    expect(playTapped, true);
  });
}
