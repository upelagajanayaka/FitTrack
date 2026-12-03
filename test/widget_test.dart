import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fittrack/main.dart';

void main() {
  testWidgets('FitTrack application loads successfully',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          const ProviderScope(
            child: FitTrackApp(),
          ),
        );

        expect(find.text('FitTrack'), findsOneWidget);
        expect(find.text('Welcome to FitTrack'), findsOneWidget);
        expect(
          find.text('Your adaptive fitness companion'),
          findsOneWidget,
        );
      });
}
