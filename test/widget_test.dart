import 'package:flutter_test/flutter_test.dart';

import 'package:buoi4/main.dart';

void main() {
  testWidgets('Profile screen hiển thị đủ nội dung chính', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Alex Rivers'), findsOneWidget);
    expect(find.text('148'), findsOneWidget);
    expect(find.text('About Me'), findsOneWidget);
  });
}
