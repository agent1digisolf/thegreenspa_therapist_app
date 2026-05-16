import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:thegreenspa_therapist_app/app.dart';

void main() {
  testWidgets('app boots and renders splash', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: TherapistApp()),
    );
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
