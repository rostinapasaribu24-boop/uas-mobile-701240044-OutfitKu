import 'package:flutter_test/flutter_test.dart';
import 'package:outfitku/main.dart';

void main() {
  testWidgets('OutfitKu menampilkan halaman utama', (tester) async {
    await tester.pumpWidget(const OutfitKu());

    expect(find.text('OutfitKu'), findsOneWidget);
    expect(find.text('Selamat Datang di OutfitKu!'), findsOneWidget);
    expect(find.text('Koleksi Pakaian'), findsOneWidget);
    expect(find.text('Outfit Planner'), findsOneWidget);
  });
}