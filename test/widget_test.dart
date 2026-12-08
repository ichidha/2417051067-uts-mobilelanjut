import 'package:flutter_test/flutter_test.dart';
import 'package:uts_mola/main.dart';

void main() {
  testWidgets('Profile page renders expected sections and user details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Profil Saya'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('nur ramadhani'), findsNWidgets(2));
    expect(find.text('dhan2@mail.com'), findsOneWidget);
    expect(find.text('Customer'), findsOneWidget);

    expect(find.text('AKUN'), findsOneWidget);
    expect(find.text('DATA PRIBADI'), findsOneWidget);
    expect(find.text('ALAMAT'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);
  });
}
