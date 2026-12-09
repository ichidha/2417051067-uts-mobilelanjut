import 'package:flutter_test/flutter_test.dart';
import 'package:uts_mola/main.dart';

void main() {
  testWidgets('Mola Mart navigation renders Dashboard and Profile pages', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Dashboard awal (Home)
    expect(find.text('Mola Mart'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('All Produk'), findsOneWidget);

    // Pindah ke tab Profile
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Profil Saya'), findsOneWidget);
    expect(find.text('nur ramadhani'), findsNWidgets(2));
  });
}
