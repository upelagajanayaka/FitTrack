import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fittrack/main.dart';

void main() {
  testWidgets('FitTrack navigation loads successfully',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          const ProviderScope(
            child: FitTrackApp(),
          ),
        );

        // Check the dashboard
        expect(find.text('FitTrack'), findsOneWidget);

        // Check bottom navigation destinations
        expect(find.text('Home'), findsOneWidget);
        expect(find.text('Workouts'), findsWidgets);
        expect(find.text('Planner'), findsOneWidget);
        expect(find.text('Records'), findsOneWidget);
        expect(find.text('More'), findsOneWidget);
      });
}
